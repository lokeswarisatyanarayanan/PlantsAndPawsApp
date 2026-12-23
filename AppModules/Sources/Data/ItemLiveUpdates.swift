//
//  ItemLiveUpdates.swift
//  Data
//
//  Created by Sindhu on 23/12/26.
//

import Domain
import Foundation

@MainActor
final class ItemLiveUpdates {
    private var listeners: [UUID: ItemListener] = [:]

    func start(_ listener: ItemListener, with items: [Item]) {
        let isStillListening = listener.send(items)
        guard isStillListening else {
            return
        }
        listeners[listener.id] = listener
        listener.whenStopped { [weak self] in
            Task { @MainActor in
                self?.forget(listener)
            }
        }
    }

    func send(_ items: [Item]) {
        for listener in listeners.values {
            listener.send(items)
        }
    }

    private func forget(_ listener: ItemListener) {
        listeners[listener.id] = nil
    }
}
