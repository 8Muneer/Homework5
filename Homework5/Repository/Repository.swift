protocol Repository {
    associatedtype Item

    func add(_ item: Item)
    func delete(where predicate: (Item) -> Bool)
    func filter(where predicate: (Item) -> Bool) -> [Item]
}
