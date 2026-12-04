# Project 7 - *Task*

Submitted by: **Wannie Zarwolo**

**Task** is a to-do app that remembers your tasks. You can add, edit, complete and delete tasks, see them on a calendar by due date, and everything is still there after the app is closed and reopened.

## Required Features

The following **required** functionality is completed:

- [x] Tasks are saved locally with UserDefaults and persist across app launches
- [x] `Task` conforms to `Codable` so tasks can be encoded to and decoded from `Data`
- [x] `Task.save(_:)` encodes and saves an array of tasks
- [x] `Task.getTasks()` loads and decodes the saved tasks (an empty list on first launch)
- [x] `task.save()` adds a new task, or updates an existing task in place by matching its `id`

The following **optional** features are implemented:

- [x] Added polish and finishing touches to the UI

The following **additional** features are implemented:

- [x] Tab bar with **Tasks** and **Calendar** tabs, with SF Symbol icons
- [x] Calendar tab shows tasks by due date, with a marker on days that have tasks
- [x] Tap the circle to mark a task complete, and the completed state is saved
- [x] Tap a task to edit it; swipe left to delete it
- [x] Empty-state message when there are no tasks

## Notes

- UserDefaults can only store simple types, so the task array is turned into JSON `Data` with `JSONEncoder` before saving and turned back with `JSONDecoder` when loading.
- Editing reuses the same `id`, so `save()` replaces the matching task instead of adding a duplicate.
- The starter storyboard had the Tasks and Calendar screens but no tab bar controller connecting them, so one was added as the app's starting screen.

## License

    Copyright 2026 Wannie Zarwolo

    Licensed under the Apache License, Version 2.0 (the "License");
    you may not use this file except in compliance with the License.
    You may obtain a copy of the License at

        http://www.apache.org/licenses/LICENSE-2.0

    Unless required by applicable law or agreed to in writing, software
    distributed under the License is distributed on an "AS IS" BASIS,
    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
    See the License for the specific language governing permissions and
    limitations under the License.
