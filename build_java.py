'''Build Rift Events from its compact, editable model sources.'''
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
import json
import re
import os
import sys
import shutil
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent
PACK = ROOT / 'resources'
SOURCES = PACK / 'model_sources'
ASSET_PREFIX = 'assets/rift_events/'
FUNCTIONS = PACK / 'data/rift_events/function'
manifest = json.loads((PACK / 'fabric.mod.json').read_text(encoding='utf-8'))
OUT = ROOT / f"RiftEvents-{manifest['version']}-java-fabric-26.2.jar"
TEMP = OUT.with_suffix('.jar.tmp')

def json_bytes(value):
    return (json.dumps(value, indent=2, ensure_ascii=False) + '\n').encode('utf-8')

def generate_models():
    # One character source becomes the body part and item JSONs Minecraft understands.
    generated = {}
    for file in sorted(SOURCES.glob('*/*.json')):
        if file.stem.endswith('_bow_frames'):
            continue
        enemy = json.loads(file.read_text(encoding='utf-8'))
        key = file.parent.name + '/' + enemy['name']
        metadata = enemy['metadata']

        def add_model(name, elements):
            model = {**metadata, 'elements': elements}
            path = 'rig/' + key + '/' + name
            generated[ASSET_PREFIX + 'models/item/' + path + '.json'] = json_bytes(model)
            generated[ASSET_PREFIX + 'items/' + path + '.json'] = json_bytes({
                'model': {'type': 'minecraft:model', 'model': 'rift_events:item/' + path}
            })

        for name, elements in enemy['parts'].items():
            add_model(name, elements)

        bow_file = file.with_name(file.stem + '_bow_frames.json')
        if bow_file.is_file():
            bow = json.loads(bow_file.read_text(encoding='utf-8'))
            assert bow['enemy'] == enemy['name'] and len(bow['frames']) == bow['frame_count']
            for i, elements in enumerate(bow['frames'], start=1):
                add_model(f'bow/frame_{i}', elements)
    return generated


def find_javac():
    candidates = []
    if os.environ.get('JAVA_HOME'):
        candidates.append(Path(os.environ['JAVA_HOME']) / 'bin/javac.exe')
    tools = Path(os.environ.get('RIFT_JDK_TOOLS', str(ROOT.parent / 'Tools')))
    candidates += list(tools.glob('**/bin/javac.exe'))
    if shutil.which('javac'):
        candidates.append(Path(shutil.which('javac')))
    for javac in candidates:
        if javac.is_file():
            result = subprocess.run([str(javac), '-version'], capture_output=True, text=True)
            if result.returncode == 0 and re.search(r'javac 25(?:\.|\s|$)', result.stdout + result.stderr):
                return javac
    # The official portable JDK ZIP can be dropped here; extract only into Tools.
    for archive in tools.glob('*jdk*25*.zip'):
        try:
            with ZipFile(archive) as z:
                if not any(n.endswith('/bin/javac.exe') for n in z.namelist()):
                    continue
                dest = tools / 'jdk25_extracted'
                dest.mkdir(exist_ok=True)
                for info in z.infolist():
                    target = (dest / info.filename).resolve()
                    if not target.is_relative_to(dest.resolve()):
                        raise ValueError('Unsafe path in JDK ZIP')
                z.extractall(dest)
            for javac in dest.glob('**/bin/javac.exe'):
                return javac
        except (OSError, ValueError):
            continue
    raise SystemExit('JDK 25 required. Download the official Windows x64 JDK ZIP to a Tools folder next to the unpacked project (https://aka.ms/download-jdk/microsoft-jdk-25-windows-x64.zip).')

def resolve_libraries():
    app = Path(os.environ['APPDATA'])
    meta = Path(os.environ.get('RIFT_MODRINTH_META', str(app / 'ModrinthApp/meta')))
    explicit = os.environ.get('RIFT_GAME_JSON')
    if explicit:
        game_json = Path(explicit)
    else:
        preferred = meta / 'versions/26.2-0.20.1/26.2-0.20.1.json'
        candidates = sorted((meta / 'versions').glob('26.2-*/*.json'))
        game_json = preferred if preferred.is_file() else None
        if game_json is None:
            for candidate in candidates:
                try:
                    data = json.loads(candidate.read_text(encoding='utf-8'))
                except (OSError, ValueError):
                    continue
                if any('fabric-loader' in item.get('name', '') for item in data.get('libraries', [])) and candidate.with_suffix('.jar').is_file():
                    game_json = candidate
                    break
    if game_json is None or not game_json.is_file() or not game_json.with_suffix('.jar').is_file():
        raise SystemExit('Install and launch Minecraft 26.2 with Fabric in Modrinth first (or set RIFT_GAME_JSON).')
    version = json.loads(game_json.read_text(encoding='utf-8'))
    classpath = [game_json.with_suffix('.jar')]
    for library in version['libraries']:
        path = library.get('downloads', {}).get('artifact', {}).get('path')
        if not path:
            g, a, v, *classifier = library['name'].split(':')
            path = f"{g.replace('.', '/')}/{a}/{v}/{a}-{v}" + (f"-{classifier[0]}" if classifier else '') + '.jar'
        for base in (meta / 'libraries', app / '.minecraft/libraries'):
            candidate = base / path
            if candidate.is_file():
                classpath.append(candidate)
                break
    api_setting = os.environ.get('RIFT_FABRIC_API')
    api = Path(api_setting) if api_setting else next((meta.parent / 'profiles').glob('*/mods/fabric-api*+26.2.jar'), None)
    if api is None or not api.is_file():
        raise SystemExit('Fabric API for Minecraft 26.2 is required (or set RIFT_FABRIC_API).')
    return classpath, api

def extract_api(api, dest):
    nested_jars = []
    with ZipFile(api) as z:
        for info in z.infolist():
            if info.filename.endswith('.jar'):
                nested = dest / Path(info.filename).name
                nested.write_bytes(z.read(info))
                nested_jars.append(nested)
    return nested_jars

def setup_vscode():
    javac = find_javac()
    classpath, api = resolve_libraries()
    vscode = ROOT / '.vscode'
    deps = vscode / 'dependencies'
    deps.mkdir(parents=True, exist_ok=True)
    extract_api(api, deps)
    runtime = javac.parent.parent.as_posix()
    target = vscode / 'settings.json'
    settings = json.loads(target.read_text(encoding='utf-8')) if target.exists() else {}
    settings.update({
        'java.project.sourcePaths': ['src/main/java'],
        'java.project.outputPath': '.vscode/java-bin',
        'java.project.referencedLibraries': {'include': [p.as_posix() for p in classpath + [api]] + ['.vscode/dependencies/*.jar']},
        'java.configuration.runtimes': [{'name': 'JavaSE-25', 'path': runtime, 'default': True}],
        'java.jdt.ls.java.home': runtime,
        'java.configuration.updateBuildConfiguration': 'automatic',
        'files.exclude': {'**/.vscode/dependencies': True, '**/.vscode/java-bin': True},
        'search.exclude': {'**/.vscode/dependencies': True, '**/.vscode/java-bin': True},
    })
    target.write_text(json.dumps(settings, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    print('VS Code configuration created for this computer.')

def compile_java():
    javac = find_javac()
    classpath, api = resolve_libraries()
    with tempfile.TemporaryDirectory(prefix='rift_java_') as directory:
        tmp = Path(directory)
        classes = tmp / 'classes'; classes.mkdir()
        # Fabric API distributes its modules as nested JARs.
        classpath.extend(extract_api(api, tmp))
        classpath.append(api)
        sources = sorted((ROOT / 'src/main/java').rglob('*.java'))
        if not sources:
            raise SystemExit('No Java source files found.')
        def quote(path):
            return '"' + str(path).replace('\\', '/') + '"'
        args = tmp / 'javac.args'
        args.write_text('\n'.join([
            '-encoding', 'UTF-8', '--release', '25', '-d', quote(classes),
            '-classpath', '"' + ';'.join(str(p).replace('\\', '/') for p in classpath) + '"',
            *[quote(p) for p in sources],
        ]), encoding='utf-8')
        result = subprocess.run([str(javac), '@' + str(args)])
        if result.returncode:
            raise SystemExit(f'Java compilation failed: {result.returncode}')
        return {p.relative_to(classes).as_posix(): p.read_bytes() for p in classes.rglob('*.class')}

def build():
    # Source model collections are developer files, not Minecraft resources.
    generated = generate_models()
    files = {p.relative_to(PACK).as_posix(): p.read_bytes()
             for p in PACK.rglob('*') if p.is_file() and not p.is_relative_to(SOURCES)}
    assert not (files.keys() & generated.keys()), 'Duplicate generated resources'
    files.update(generated)
    classes = compile_java()
    assert 'ua/riftevents/RiftEventsMod.class' in classes
    files.update(classes)
    for path, content in files.items():
        if path.endswith(('.json', '.mcmeta')):
            json.loads(content)
        if path.endswith('.mcfunction'):
            code = content.decode('utf-8')
            for name in re.findall(r'function rift_events:([a-z0-9_/-]+)', code):
                assert 'data/rift_events/function/' + name + '.mcfunction' in files, f'Missing function {name}'
            for name in re.findall(r'"(rift_events:rig/[a-z0-9_/-]+)"', code):
                assert ASSET_PREFIX + 'items/' + name.split(':', 1)[1] + '.json' in files, f'Missing item {name}'
        if path.startswith(ASSET_PREFIX + 'items/') and path.endswith('.json'):
            for name in re.findall(r'"model"\s*:\s*"rift_events:([a-z0-9_/-]+)"', content.decode('utf-8')):
                assert ASSET_PREFIX + 'models/' + name + '.json' in files, f'Missing model {name}'
    try:
        with ZipFile(TEMP, 'w', ZIP_DEFLATED, compresslevel=9) as archive:
            for name, content in sorted(files.items()):
                archive.writestr(name, content)
        with ZipFile(TEMP) as archive:
            assert archive.testzip() is None
        TEMP.replace(OUT)
    finally:
        if TEMP.exists():
            TEMP.unlink()
    print(f'Built {OUT.name}: {len(classes)} Java classes; {len(generated)} generated model resources.')

if __name__ == '__main__':
    if '--setup-vscode' in sys.argv:
        setup_vscode()
    else:
        build()
