//
//  ModelHost.swift
//  FeatureKit
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI

public struct ModelHost<Model: AnyObject, Content: View>: View {
    @State private var holder = ModelHolder<Model>()

    private let make: () -> Model
    private let content: (Model) -> Content

    public init(make: @escaping () -> Model, @ViewBuilder content: @escaping (Model) -> Content) {
        self.make = make
        self.content = content
    }

    public var body: some View {
        content(holder.resolve(make))
    }
}

private final class ModelHolder<Model: AnyObject> {
    private var model: Model?

    func resolve(_ make: () -> Model) -> Model {
        if let model {
            return model
        }
        let made = make()
        model = made
        return made
    }
}
