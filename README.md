# haskell-orbital-prolog-scheduler

Implementations of functional and logic programming concepts. This repository includes a 2D physics calculator for interplanetary orbital maneuvers written in Haskell, and a constraint-based astronaut task scheduling engine written in Prolog. 

This code was originally developed as coursework for a Principles of Programming Languages class to demonstrate mastery of multiple programming paradigms.

## Repository Structure

The project is divided into two distinct parts:

1. **Functional Programming (Haskell):** `Orbital2D` module for spaceflight mechanics.
2. **Logic Programming (Prolog):** `task_scheduler.pl` for constraint-based assignment.

---

## Part 1: Orbital Maneuver Calculator (Haskell)

A functional approach to calculating the required Δv (Delta-v) and Time of Flight (ToF) for transferring spacecraft between solar system bodies. It compares standard Hohmann Transfer orbits with Bi-Elliptical transfers (utilizing the Oort Cloud as an apoapsis point).

### Files
* `Main.hs` - The entry point. Defines planetary bodies and executes the transfer calculations.
* `Orbital2D/Maneuvers.hs` - Contains the core maneuver logic (`calculateHohmannTransfer`, `calculateBiEllipticalTransfer`).
* `Orbital2D/Physics.hs` - Pure functions for orbital mechanics equations (Vis-Viva equation, orbital period, circular velocity).
* `Orbital2D/Types.hs` - Custom data types utilizing `newtype` wrappers for type-safe physics (`Radius`, `Velocity`, `Mu`, `Time`, `Mass`).

### How to Run
Ensure you have the Glasgow Haskell Compiler (GHC) installed.

You can run the script directly:
```bash
runhaskell Main.hs
```

Or compile and execute it for better performance:
```bash
ghc Main.hs -o main
./main
```

### Expected Output
The program will output the specific burn requirements (Δv) and flight times (in both seconds and years) for:
* Earth → Jupiter (Hohmann Transfer)
* Earth → Pluto (Hohmann Transfer)
* Earth → Pluto via Oort Cloud (Bi-Elliptical Transfer)

---

## Part 2: Astronaut Task Scheduler (Prolog)

A logic-based system that matches astronauts to critical space mission tasks based on their specific skill sets (e.g., engineer, pilot, medic, botanist, mechanic, roboticist). The scheduling engine ensures that required skills are met and prevents double-booking (an astronaut cannot be assigned to multiple concurrent tasks).

### Files
* `task_scheduler.pl` - Contains the knowledge base of astronauts, their skills, task requirements, and the recursive scheduling rule.

### How to Run
Ensure you have SWI-Prolog installed.

1. Open the SWI-Prolog REPL and load the file:
```bash
swipl task_scheduler.pl
```

2. Query the `schedule_tasks/3` rule by providing a list of tasks you want to accomplish, a variable for the resulting Schedule, and an empty list `[]` for the initial busy list.

**Example Query:**
```prolog
?- schedule_tasks([harvest_crops, reboot_server, treat_injury, dock_shuttle], Schedule, []).
```

**Example Output:**
```prolog
Schedule = [assign(harvest_crops, caner), assign(reboot_server, arda), assign(treat_injury, caner), assign(dock_shuttle, arda)] ;
false.
```
*(Note: You can press `;` to search for alternative valid schedules if multiple astronauts share the required skills).*
