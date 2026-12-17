package ua.riftevents;

import net.minecraft.commands.CommandSourceStack;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.Identifier;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.bossevents.CustomBossEvent;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.phys.Vec3;
import net.minecraft.world.scores.ScoreHolder;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ThreadLocalRandom;

/**
 * Native Java event controller: starts events, counts down, selects waves,
 * tracks enemies and health bars, distributes rewards and ends the event.
 * Existing resource functions are used only for entity construction, rig
 * rendering, visual effects and item prototypes.
 */
final class RiftController {
    private static final int DURATION = 20 * 60 * 6;
    private static final int WAVE_DELAY = 60;
    private static final int MAX_WAVES = 3;
    private static final String ANCHOR = "rift.anchor";
    private static final String MOB = "rift.mob";
    private static final String MODEL = "rift.model";
    private static final Identifier EVENT_BAR = Identifier.parse("rift_events:event");
    private static final Identifier BOSS_BAR = Identifier.parse("rift_events:boss_health");
    private static final double[][] OFFSETS = {{0,0},{.35,0},{-.35,0},{0,.35},{0,-.35}};

    private final MinecraftServer server;
    private final ServerLevel world;
    private final RiftState state;

    RiftController(MinecraftServer server) {
        this.server = server;
        world = server.overworld();
        state = new RiftState(server);
    }

    void tick() {
        // The load function creates resource-backed score objectives and animation keys.
        if (world == null || !state.ready()) return;

        int clock = state.add("#clock", 1);
        if (clock >= 10) resource("half_second", origin());

        if (state.get("#active") == 0) tickIdle();
        else tickActive();

        // Java owns event rules. The resource layer only renders existing rigs.
        resource("world_tick", origin());
        updateBossBar();
    }

    private void tickIdle() {
        Entity pending = firstTagged("rift.new");
        if (pending != null) {
            begin(pending);
            return;
        }

        // Remove abandoned render entities, without touching ordinary Minecraft mobs.
        for (Entity entity : eventEntities()) entity.discard();
        List<ServerPlayer> eligible = world.players().stream()
                .filter(p -> !p.isCreative() && !p.isSpectator()).toList();
        if (eligible.isEmpty()) return;

        if (state.get("#cooldown") > 0) state.add("#cooldown", -1);
        if (state.get("#cooldown") <= 0) {
            ServerPlayer player = eligible.get(ThreadLocalRandom.current().nextInt(eligible.size()));
            // Placement leverages the vanilla spreadplayers terrain-safe command.
            resource("spawn_near", at(player));
            Entity marker = firstTagged("rift.new");
            if (marker != null) begin(marker);
        }
    }

    private void begin(Entity marker) {
        int eventId = state.add("#id", 1);
        state.set(ScoreHolder.forNameOnly(marker.getScoreboardName()), "rift.id", eventId);
        marker.removeTag("rift.new");
        RiftType type = RiftType.random();
        state.set("#active", 1);
        state.set("#time", DURATION);
        state.set("#wave", 0);
        state.set("#delay", WAVE_DELAY);
        state.set("#type", type.id);
        state.set("#x", (int)Math.floor(marker.getX()));
        state.set("#z", (int)Math.floor(marker.getZ()));
        state.set("#vfx", 0);
        CustomBossEvent bar = bar(EVENT_BAR);
        if (bar != null) {
            bar.setColor(type.color);
            bar.setName(Component.literal("Unstable Rift - Approach!"));
            bar.setMax(100);
            bar.setValue(100);
            bar.setVisible(true);
        }
        announce("[Rift Events] A rift has opened! X: " + state.get("#x") + " Z: " + state.get("#z"));
        command(at(marker), "playsound minecraft:block.portal.trigger master @a[distance=..64] ~ ~ ~ 0.7 1.2");
        resource("visual/burst", at(marker));
    }

    private void tickActive() {
        int time = state.add("#time", -1);
        Entity anchor = currentAnchor();
        if (time <= 0) {
            announce("The rift has collapsed. Rewards lost.");
            finish();
            return;
        }
        if (anchor == null) {
            // The chunk may be unloaded; wait for it until the event timer ends.
            CustomBossEvent bar = bar(EVENT_BAR);
            if (bar != null) bar.removeAllPlayers();
            return;
        }

        CustomBossEvent eventBar = bar(EVENT_BAR);
        if (eventBar != null) eventBar.setPlayers(near(anchor, 64));
        if (state.add("#vfx", 1) >= 4) resource("visual", at(anchor));

        int delay = state.get("#delay");
        if (delay > 0 && !near(anchor, 28).isEmpty()) delay = state.add("#delay", -1);
        if (delay > 0) return;

        int wave = state.get("#wave");
        if (wave == 0) {
            spawnWave(anchor, 1);
            return;
        }
        int remaining = remainingEnemies();
        state.set("#remaining", remaining);
        if (eventBar != null) eventBar.setValue(remaining);
        if (remaining != 0 || near(anchor, 48).isEmpty()) return;

        if (wave == MAX_WAVES) win(anchor);
        else spawnWave(anchor, wave + 1);
    }

    private void spawnWave(Entity anchor, int wave) {
        RiftType type = RiftType.fromId(state.get("#type"));
        state.set("#wave", wave);
        state.set("#delay", WAVE_DELAY);
        CustomBossEvent eventBar = bar(EVENT_BAR);
        if (eventBar != null)
            eventBar.setName(Component.literal(wave == MAX_WAVES ? "Rift | Guardian" : "Rift | Wave " + wave + "/3"));

        List<RiftType.Enemy> enemies = type.wave(wave);
        CommandSourceStack source = at(anchor);
        for (int i = 0; i < enemies.size(); i++) {
            RiftType.Enemy enemy = enemies.get(i);
            double[] offset = OFFSETS[i];
            Vec3 position = new Vec3(anchor.getX() + offset[0], anchor.getY(), anchor.getZ() + offset[1]);
            // Use the retained per-enemy rig and attributes to construct its appearance.
            command(source.withPosition(position), "execute summon minecraft:" + enemy.baseEntity()
                    + " run function rift_events:mob/" + enemy.modelFunction());
        }
        int count = remainingEnemies();
        state.set("#remaining", count);
        if (eventBar != null) {
            eventBar.setMax(Math.max(1, count));
            eventBar.setValue(count);
        }
        command(source, "playsound minecraft:entity.ender_dragon.growl master @a[distance=..48] ~ ~ ~ 0.35 1.7");
        resource("visual/burst", source);
        command(source, "playsound minecraft:block.amethyst_block.resonate master @a[distance=..48] ~ ~ ~ 0.8 0.65");
        command(source, "spreadplayers ~ ~ 1.8 4 false @e[tag=rift.mob]");
    }

    private void win(Entity anchor) {
        RiftType type = RiftType.fromId(state.get("#type"));
        for (ServerPlayer player : near(anchor, 48)) resource("reward/" + type.resource, at(player));
        for (ServerPlayer player : near(anchor, 64))
            player.sendSystemMessage(Component.literal("Rift sealed! Relic, emeralds and experience earned."));
        command(at(anchor), "playsound minecraft:ui.toast.challenge_complete master @a[distance=..64] ~ ~ ~ 0.8 1");
        command(at(anchor), "particle minecraft:firework ~ ~1 ~ 0.7 0.8 0.7 0.08 50 normal @a[distance=..64]");
        resource("visual/burst", at(anchor));
        finish();
    }

    private void finish() {
        state.set("#active", 0);
        state.set("#cooldown", Math.max(200, state.get("#interval")));
        for (Entity entity : eventEntities()) entity.discard();
        hide(EVENT_BAR);
        hide(BOSS_BAR);
    }

    private void updateBossBar() {
        CustomBossEvent bar = bar(BOSS_BAR);
        if (bar == null) return;
        Entity entity = firstTagged("rift.boss");
        if (state.get("#active") != 1 || !(entity instanceof LivingEntity boss) || !boss.isAlive()) {
            hide(BOSS_BAR);
            return;
        }
        int hp = Math.max(1, (int)boss.getHealth());
        bar.setMax(Math.max(1, Math.round(boss.getMaxHealth() * 10)));
        bar.setValue(Math.max(0, Math.round(boss.getHealth() * 10)));
        bar.setName(Component.literal(boss.getName().getString() + " | " + hp + " / " + (int)boss.getMaxHealth() + " HP"));
        bar.setColor(RiftType.fromId(state.get("#type")).color);
        bar.setPlayers(near(boss, 64));
        bar.setVisible(true);
    }

    private Entity firstTagged(String tag) {
        for (Entity entity : world.getAllEntities())
            if (!entity.isRemoved() && entity.isAlive() && entity.entityTags().contains(tag)) return entity;
        return null;
    }

    private Entity currentAnchor() {
        int id = state.get("#id");
        for (Entity entity : world.getAllEntities()) {
            if (entity.isRemoved() || !entity.entityTags().contains(ANCHOR)) continue;
            if (state.get(ScoreHolder.forNameOnly(entity.getScoreboardName()), "rift.id") == id) return entity;
        }
        return null;
    }

    private List<Entity> eventEntities() {
        List<Entity> result = new ArrayList<>();
        for (Entity entity : world.getAllEntities())
            if (entity.entityTags().contains(ANCHOR) || entity.entityTags().contains(MOB) || entity.entityTags().contains(MODEL))
                result.add(entity);
        return result;
    }

    private int remainingEnemies() {
        int count = 0;
        int id = state.get("#id");
        for (Entity entity : world.getAllEntities()) {
            if (entity.isAlive() && entity.entityTags().contains(MOB)
                    && state.get(ScoreHolder.forNameOnly(entity.getScoreboardName()), "rift.id") == id) count++;
        }
        return count;
    }

    private List<ServerPlayer> near(Entity anchor, double range) {
        double squared = range * range;
        return world.players().stream()
                .filter(p -> !p.isSpectator() && p.distanceToSqr(anchor) <= squared).toList();
    }

    private void announce(String text) {
        for (ServerPlayer player : server.getPlayerList().getPlayers())
            player.sendSystemMessage(Component.literal(text));
    }

    private CustomBossEvent bar(Identifier id) { return server.getCustomBossEvents().get(id); }

    private void hide(Identifier id) {
        CustomBossEvent bar = bar(id);
        if (bar != null) {
            bar.setVisible(false);
            bar.removeAllPlayers();
        }
    }

    private CommandSourceStack origin() {
        return server.createCommandSourceStack().withLevel(world).withSuppressedOutput();
    }

    private CommandSourceStack at(Entity entity) {
        return origin().withEntity(entity).withPosition(entity.position());
    }

    private void command(CommandSourceStack source, String command) {
        server.getCommands().performPrefixedCommand(source, command);
    }

    private void resource(String name, CommandSourceStack source) {
        command(source, "function rift_events:" + name);
    }
}
