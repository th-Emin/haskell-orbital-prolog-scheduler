% This code write for Principles of Programming Languages Homework 2
% th-Emin

has_skill(arda, engineer).
has_skill(arda, pilot).
has_skill(caner, medic).
has_skill(caner, botanist).
has_skill(kerem, engineer).
has_skill(kerem, mechanic).
has_skill(yunus, engineer).
has_skill(yunus, roboticist).

task(harvest_crops, botanist).
task(reboot_server, engineer).
task(repair_life_support, engineer).
task(fix_rover, mechanic).
task(weld_hull_breach, mechanic).
task(treat_injury, medic).
task(synthesize_medicine, medic).
task(dock_shuttle, pilot).
task(navigate_debris, pilot).
task(calibrate_arm, roboticist).
task(reprogram_drone, roboticist).

eligible_for(Astronaut, Task) :-
    task(Task, RequiredSkill),
    has_skill(Astronaut, RequiredSkill).

schedule_tasks([], [], _).
schedule_tasks([CurrentTask | RemainingTasks], [assign(CurrentTask, Person) | RemainingSchedule], BusyList) :-
    eligible_for(Person, CurrentTask),
    \+ member(Person, BusyList),
    schedule_tasks(RemainingTasks, RemainingSchedule, [Person | BusyList]).
