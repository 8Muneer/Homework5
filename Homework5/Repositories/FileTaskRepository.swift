import Foundation

final class FileTaskRepository: Repository {
    typealias Item = Task

    private var items: [Task] = []
    private let url: URL

    init(filename: String = "tasks.json") {
        let dir = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        self.url = dir.appendingPathComponent(filename)
        load()
    }

    func add(_ item: Task) {
        items.append(item)
        save()
    }

    func delete(where predicate: (Task) -> Bool) {
        items.removeAll(where: predicate)
        save()
    }

    func filter(where predicate: (Task) -> Bool) -> [Task] {
        items.filter(predicate)
    }

    private func save() {
        if let data = try? JSONEncoder().encode(items) {
            try? data.write(to: url)
        }
    }

    private func load() {
        guard let data = try? Data(contentsOf: url),
              let decoded = try? JSONDecoder().decode([Task].self, from: data)
        else { return }
        items = decoded
    }
}
