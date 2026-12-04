Adventures-Sarah-1.0v-beta


A 2D psychological horror game I built from scratch in Godot 4.6.3 (`GDScript`). Since this is an early beta build, it can still include a few bugs—I handled everything myself, from coding the gameplay systems to drawing the 2D art.


Overview of Adventures Sarah 1.0 v (Beta): 

Systemic Categorization: Deterministic 2D Psychological Horror Simulation.  

Core Framework and Environment (technical language): Godot 4.6.3 Engine Architecture; GDScript Runtime.  

Scope: Solo project (all programming, gameplay systems, and 2D visual assets built from scratch)


Project Abstract and Academic Contextualization:

*Adventures Sarah 1.0v (Beta)* explores how time-based environmental state machines, player-evasion loops, and global state tracking work together in a 2D game loop.

I built completely from an empty repository, the project separates underlying gameplay logic from visual updates so lighting, inventory, and enemy behavior stay synchronized in real time.


Dynamic Day/Night Cycle (`day_night_cycle.gd`):

1) I engineered a decoupled environment orchestration system (`day\_night\_cycle.gd`) that dynamically alters ambient luminescence profiles, localized tile maps, and hostile visibility coefficients predicated on a granular time-step matrix.

2) I used smooth interpolation so visual lighting transitions cleanly without disrupting underlying game states.


Enemy AI & Pursuit:

1) I formulated custom tracking and movement logic so the antagonist patrols and approaches the player without relying on basic passive navigation presets.
2) Structured a state machine that switches between wandering, line-of-sight detection, and active pursuit—adjusting speed and path checks based on player visibility and the in-game clock.


State & Inventory Management (`GlobalData.gd`, `InventoryManager.gd`, `inventory.gd`):

1) I programmed a global state-management framework (`GlobalData.gd`) to handle persistent global singletons, tracking critical binary flags (`is\_past\_midnight`, `is\_enemy\_alive`).

2) Abstracted the dedicated mechanics (`InventoryManager.gd` \& `inventory.gd`) into modular, encapsulated components, ensuring subsequent system expansion occurs without computational degradation or memory allocation leakage.


Timed Midnight Trigger:

1) I added a runtime event trigger that spawns the main antagonist right at `12:00 AM` (`is_past_midnight == true`), shifting the game from exploration into active evasion.
2) I linked real-time detection radius checks and pursuit speed modifiers to the midnight state to escalate tension.
