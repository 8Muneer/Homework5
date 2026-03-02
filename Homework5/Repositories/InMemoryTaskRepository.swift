final class InMemoryTaskRepository: Repository {
    typealias Item = Task

    private var items: [Task] = []

    func add(_ item: Task) {
        items.append(item)
    }

    func delete(where predicate: (Task) -> Bool) {
        items.removeAll(where: predicate)
    }

    func filter(where predicate: (Task) -> Bool) -> [Task] {
        items.filter(predicate)
    }
}
