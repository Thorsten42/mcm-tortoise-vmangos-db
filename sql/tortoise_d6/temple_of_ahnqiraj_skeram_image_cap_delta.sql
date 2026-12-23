-- The Prophet Skeram: every image of a split takes its health cap, as in boss_skeram.cpp:294-307.
-- Event 1526343 (his summoned-unit rule) was not repeatable, so only the first image of a fight was capped;
-- the later images kept his full maximum health.
UPDATE `creature_ai_events` SET `event_flags` = 1 WHERE `id` = 1526343;
