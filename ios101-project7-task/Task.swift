//
//  Task.swift
//

import UIKit

// The Task model
struct Task: Codable {

    // The task's title
    var title: String

    // An optional note
    var note: String?

    // The due date by which the task should be completed
    var dueDate: Date

    // Initialize a new task
    // `note` and `dueDate` properties have default values provided if none are passed into the init by the caller.
    init(title: String, note: String? = nil, dueDate: Date = Date()) {
        self.title = title
        self.note = note
        self.dueDate = dueDate
    }

    // A boolean to determine if the task has been completed. Defaults to `false`
    var isComplete: Bool = false {

        // Any time a task is completed, update the completedDate accordingly.
        didSet {
            if isComplete {
                // The task has just been marked complete, set the completed date to "right now".
                completedDate = Date()
            } else {
                completedDate = nil
            }
        }
    }

    // The date the task was completed
    // private(set) means this property can only be set from within this struct, but read from anywhere (i.e. public)
    private(set) var completedDate: Date?

    // The date the task was created
    // This property is set as the current date whenever the task is initially created.
    private(set) var createdDate: Date = Date()

    // An id (Universal Unique Identifier) used to identify a task.
    private(set) var id: String = UUID().uuidString
}

// MARK: - Task + UserDefaults
extension Task {

    // The key used to store and look up tasks in UserDefaults.
    static var tasksKey: String { "Tasks" }

    // Given an array of tasks, encodes them to data and saves to UserDefaults.
    static func save(_ tasks: [Task]) {

        // Encode the tasks into Data and store them under `tasksKey`.
        let defaults = UserDefaults.standard
        let encodedData = try! JSONEncoder().encode(tasks)
        defaults.set(encodedData, forKey: tasksKey)
    }

    // Retrieve an array of saved tasks from UserDefaults.
    static func getTasks() -> [Task] {
        
        // Read the saved Data (if any) and decode it back into an array of tasks.
        let defaults = UserDefaults.standard
        if let data = defaults.data(forKey: tasksKey),
           let decodedTasks = try? JSONDecoder().decode([Task].self, from: data) {
            return decodedTasks
        }
        // Nothing saved yet (first launch), so start with an empty list.
        return []
    }

    // Add a new task or update an existing task with the current task.
    func save() {

        var tasks = Task.getTasks()

        if let index = tasks.firstIndex(where: { $0.id == self.id }) {
            // A task with this id already exists: replace it with the edited version.
            tasks.remove(at: index)
            tasks.insert(self, at: index)
        } else {
            // A brand-new task: add it to the end of the list.
            tasks.append(self)
        }

        Task.save(tasks)
    }
}
