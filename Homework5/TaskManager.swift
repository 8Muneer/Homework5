
import Foundation

final class TaskManager<R: Repository> where R.Item == Task {
    private let repository: R

    init(repository: R) {
        self.repository = repository
    }

    func addTask(title: String) {
        repository.add(Task(title: title))
    }

    func completedTasks() -> [Task] {
        repository.filter { $0.isDone }
    }

    func pendingTasks() -> [Task] {
        repository.filter { !$0.isDone }
    }

    func deleteTask(id: UUID) {
        repository.delete { $0.id == id }
    }
}
