//
//  DelayRecorder.swift
//  NetworkingTests
//
//  Created by Sindhu on 23/12/26.
//

import Synchronization

final class DelayRecorder: Sendable {
    private let recorded = Mutex<[Duration]>([])

    var delays: [Duration] {
        return recorded.withLock { delays in
            return delays
        }
    }

    func record(_ delay: Duration) {
        recorded.withLock { delays in
            delays.append(delay)
        }
    }
}
