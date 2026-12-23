//
//  ExampleDetailViewModelTests.swift
//  ExampleFeatureTests
//
//  Created by Sindhu on 23/12/26.
//

import Core
import Domain
import ExampleFeature
import FeatureKit
import Foundation
import TestSupport
import Testing

struct ExampleDetailViewModelTests {
    @Test func loadsTheItem() async {
        let item = ExampleFixture.item("Fern")
        let fixture = ExampleFixture(items: [item, ExampleFixture.item("Other")])
        let viewModel = ExampleDetailViewModel(id: item.id, dependencies: fixture.dependencies)

        #expect(viewModel.state == .loading)
        await viewModel.send(.load)

        #expect(viewModel.state.value?.id == item.id)
        #expect(viewModel.state.value?.title == "Fern")
    }

    @Test func missingItemFails() async {
        let fixture = ExampleFixture()
        let viewModel = ExampleDetailViewModel(id: UUID(), dependencies: fixture.dependencies)

        await viewModel.send(.load)

        #expect(viewModel.state.value == nil)
        #expect(viewModel.state != .loading)
    }

    @Test func failureThenRetryLoads() async {
        let item = ExampleFixture.item("Fern")
        let fixture = ExampleFixture(items: [item])
        fixture.repository.fail(with: AppError.storage)
        let viewModel = ExampleDetailViewModel(id: item.id, dependencies: fixture.dependencies)

        await viewModel.send(.load)
        #expect(viewModel.state == .failed(ErrorText.message(for: AppError.storage)))

        fixture.repository.recover()
        await viewModel.send(.load)
        #expect(viewModel.state.value?.title == "Fern")
    }
}
