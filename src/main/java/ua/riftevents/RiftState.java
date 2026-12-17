package ua.riftevents;

import net.minecraft.server.MinecraftServer;
import net.minecraft.world.scores.Objective;
import net.minecraft.world.scores.ScoreHolder;
import net.minecraft.world.scores.Scoreboard;

/** Persistent event state backed by the Minecraft scoreboard, compatible with existing saves. */
final class RiftState {
    private final Scoreboard scoreboard;
    RiftState(MinecraftServer server) { scoreboard = server.getScoreboard(); }

    boolean ready() { return scoreboard.getObjective("rift.sys") != null; }

    int get(String key) {
        return get(ScoreHolder.forNameOnly(key), "rift.sys");
    }

    int get(ScoreHolder holder, String objectiveName) {
        Objective objective = scoreboard.getObjective(objectiveName);
        if (objective == null) return 0;
        var score = scoreboard.getPlayerScoreInfo(holder, objective);
        return score == null ? 0 : score.value();
    }

    void set(String key, int value) {
        set(ScoreHolder.forNameOnly(key), "rift.sys", value);
    }

    void set(ScoreHolder holder, String objectiveName, int value) {
        Objective objective = scoreboard.getObjective(objectiveName);
        if (objective != null) scoreboard.getOrCreatePlayerScore(holder, objective).set(value);
    }

    int add(String key, int delta) {
        int value = get(key) + delta;
        set(key, value);
        return value;
    }
}
