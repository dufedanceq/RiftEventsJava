package ua.riftevents;

import net.fabricmc.api.ModInitializer;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerTickEvents;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/** Fabric entry point. The game logic is driven by Java, once per server tick. */
public final class RiftEventsMod implements ModInitializer {
    public static final Logger LOGGER = LoggerFactory.getLogger("rift_events");

    @Override
    public void onInitialize() {
        ServerTickEvents.END_SERVER_TICK.register(server -> new RiftController(server).tick());
        LOGGER.info("Rift Events 1.6.0: Java rift controller registered");
    }
}
