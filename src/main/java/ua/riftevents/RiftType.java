package ua.riftevents;

import net.minecraft.world.BossEvent.BossBarColor;
import java.util.List;
import java.util.concurrent.ThreadLocalRandom;

/** Original enemy composition, now expressed as Java data rather than MCFunction branches. */
enum RiftType {
    VOID(1, "void", BossBarColor.PURPLE, "zombie", "skeleton", "zombie"),
    EMBER(2, "ember", BossBarColor.RED, "husk", "blaze", "husk"),
    FROST(3, "frost", BossBarColor.BLUE, "stray", "zombie", "stray");

    record Enemy(String baseEntity, String modelFunction) {}

    final int id;
    final String resource;
    final BossBarColor color;
    private final Enemy melee;
    private final Enemy specialist;
    private final Enemy boss;

    RiftType(int id, String resource, BossBarColor color, String first, String second, String guardian) {
        this.id = id;
        this.resource = resource;
        this.color = color;
        melee = new Enemy(first, resource + "_0");
        specialist = new Enemy(second, resource + "_1");
        boss = new Enemy(guardian, resource + "_2");
    }

    List<Enemy> wave(int number) {
        return switch (number) {
            case 1 -> List.of(melee, melee, specialist);
            case 2 -> List.of(melee, specialist, specialist, melee, melee);
            case 3 -> List.of(melee, boss, specialist);
            default -> throw new IllegalArgumentException("Invalid wave: " + number);
        };
    }

    static RiftType random() {
        return values()[ThreadLocalRandom.current().nextInt(values().length)];
    }

    static RiftType fromId(int id) {
        for (RiftType type : values()) if (type.id == id) return type;
        return VOID;
    }
}
