Adventures-Sarah-1.0v-beta


A 2D psychological horror game I built from scratch in Godot 4.6.3 (`GDScript`). Since this is an early beta build, it can still include a few bugs.


Overview of Adventures Sarah 1.0 v (Beta): 

Genre: Deterministic 2D Psychological Horror.  

Engine and language: Godot 4.6.3 ('GDScript').  

Scope: Solo project (all programming, gameplay systems, and 2D visual assets built from scratch)


Core Systems and Architecture:


Dynamic Day/Night Cycle (`day_night_cycle.gd`):

1) I built a time lighting system (`day_night_cycle.gd`) that updates ambient light, tile map.

2) I used smooth color and light interpolation, so transitions happen cleanly without interrupting gameplay.


Enemy AI & Pursuit:

1) I formulated custom tracking and movement logic, so the antagonist searches and approaches the player without relying on basic passive navigation presets.
2) I built a state machine, switching between wandering, spotting the player, and updating speed and path checks based on player visibility and the clock in game.


State & Inventory Management (`GlobalData.gd`, `InventoryManager.gd`, `inventory.gd`):

1) I used (`GlobalData.gd`) for persistent global singletons.

2) Kept the inventory system in its own separate scripts (`InventoryManager.gd`, `inventory.gd`), so adding new items doesn't break the rest of the game.

Timed Midnight Trigger:

1) I added a time trigger that spawns the main antagonist right at `12:00 AM` (`is_past_midnight == true`) and shifting the game from calm exploration into survival.
2) Tied the enemy's detection radius to the midnight to raise the tension.
