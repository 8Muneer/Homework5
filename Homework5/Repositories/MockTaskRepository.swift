
final class MockTaskRepository: Repository {
    typealias Item = Task

    func add(_ item: Task) {
        // do nothing
    }

    func delete(where predicate: (Task) -> Bool) {
        // do nothing
    }

    func filter(where predicate: (Task) -> Bool) -> [Task] {
        []
    }
}
