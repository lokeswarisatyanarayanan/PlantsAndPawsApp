//
//  ItemListener.swift
//  Data
//
//  Created by Sindhu on 23/12/26.
//

import Domain
import Foundation

struct ItemListener: Sendable {
    let id = UUID()
    let stream: AsyncThrowingStream<[Item], any Error>

    private let query: ItemQuery
    private let continuation: AsyncThrowingStream<[Item], any Error>.Continuation

    init(query: ItemQuery) {
        let (stream, continuation) = AsyncThrowingStream<[Item], any Error>.makeStream()
        self.stream = stream
        self.continuation = continuation
        self.query = query
    }

    @discardableResult
    func send(_ items: [Item]) -> Bool {
        let result = continuation.yield(query.apply(to: items))
        if case .terminated = result {
            return false
        }
        return true
    }

    func finish(with error: any Error) {
        continuation.finish(throwing: error)
    }

    func whenStopped(_ action: @escaping @Sendable () -> Void) {
        continuation.onTermination = { _ in
            action()
        }
    }
}
