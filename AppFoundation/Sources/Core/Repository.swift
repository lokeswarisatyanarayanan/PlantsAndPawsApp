//
//  Repository.swift
//  Core
//
//  Created by Sindhu on 23/12/26.
//

@MainActor
public protocol Repository<Entity> {
    associatedtype Entity: Storable

    func fetch(_ query: Entity.Query) async throws -> [Entity]
    func save(_ entity: Entity) async throws
    func delete(id: Entity.ID) async throws
    func changes(_ query: Entity.Query) -> AsyncThrowingStream<[Entity], any Error>
}
