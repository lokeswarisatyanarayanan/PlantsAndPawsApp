//
//  ExampleViewModelTests.swift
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

struct ExampleViewModelTests {
    @Test func startsLoading() {
        let fixture = ExampleFixture()
        let viewModel = ExampleViewModel(dependencies: fixture.dependencies)

        #expect(viewModel.state.list == .loading)
    }

    @Test func observingLoadsRowsNewestFirst() async throws {
        let fixture = ExampleFixture(items: [ExampleFixture.item("Old", age: 60), ExampleFixture.item("New")])
        let viewModel = ExampleViewModel(dependencies: fixture.dependencies)

        let observing = Task {
            await viewModel.send(.observe)
        }
        await ExampleFixture.waitUntil {
            return viewModel.state.list.value != nil
        }
        observing.cancel()
        await observing.value

        let rows = try #require(viewModel.state.list.value)
        #expect(
            rows.map { row in
                return row.title
            } == ["New", "Old"]
        )
        #expect(rows.first?.subtitle == ExampleFixture.date.formatted(date: .abbreviated, time: .shortened))
    }

    @Test func listUpdatesWhenDataChangesElsewhere() async throws {
        let fixture = ExampleFixture()
        let viewModel = ExampleViewModel(dependencies: fixture.dependencies)
        let observing = Task {
            await viewModel.send(.observe)
        }
        await ExampleFixture.waitUntil {
            return viewModel.state.list.value != nil
        }

        try await fixture.repository.save(ExampleFixture.item("Added elsewhere"))
        await ExampleFixture.waitUntil {
            return viewModel.state.list.value?.count == 1
        }
        observing.cancel()
        await observing.value

        #expect(viewModel.state.list.value?.first?.title == "Added elsewhere")
    }

    @Test func observingFailureShowsFriendlyText() async {
        let fixture = ExampleFixture()
        fixture.repository.fail(with: AppError.storage)
        let viewModel = ExampleViewModel(dependencies: fixture.dependencies)

        await viewModel.send(.observe)

        #expect(viewModel.state.list == .failed(ErrorText.message(for: AppError.storage)))
    }

    @Test func retryGoesBackToLoadingThenLoads() async {
        let fixture = ExampleFixture(items: [ExampleFixture.item("One")])
        fixture.repository.fail(with: AppError.storage)
        let viewModel = ExampleViewModel(dependencies: fixture.dependencies)
        await viewModel.send(.observe)

        fixture.repository.recover()
        await viewModel.send(.retry)
        #expect(viewModel.state.list == .loading)
        #expect(viewModel.state.loadAttempt == 1)

        let observing = Task {
            await viewModel.send(.observe)
        }
        await ExampleFixture.waitUntil {
            return viewModel.state.list.value != nil
        }
        observing.cancel()
        await observing.value

        #expect(viewModel.state.list.value?.count == 1)
    }

    @Test func cancelledObservationIsNotAnError() async {
        let fixture = ExampleFixture()
        let viewModel = ExampleViewModel(dependencies: fixture.dependencies)
        let observing = Task {
            await viewModel.send(.observe)
        }
        await ExampleFixture.waitUntil {
            return viewModel.state.list.value != nil
        }

        observing.cancel()
        await observing.value

        #expect(viewModel.state.list == .loaded([]))
        #expect(viewModel.state.alert == nil)
    }

    @Test func repeatedObserveWhileRunningIsIgnored() async {
        let fixture = ExampleFixture()
        let viewModel = ExampleViewModel(dependencies: fixture.dependencies)
        let observing = Task {
            await viewModel.send(.observe)
        }
        await ExampleFixture.waitUntil {
            return viewModel.state.list.value != nil
        }

        await viewModel.send(.observe)

        observing.cancel()
        await observing.value
        #expect(viewModel.state.list == .loaded([]))
    }

    @Test func addSavesATrimmedItemWithInjectedDate() async throws {
        let fixture = ExampleFixture()
        let viewModel = ExampleViewModel(dependencies: fixture.dependencies)

        await viewModel.send(.add(title: "  Water the fern  "))

        let saved = try await fixture.repository.fetch(ItemQuery())
        #expect(saved.count == 1)
        #expect(saved.first?.title == "Water the fern")
        #expect(saved.first?.createdAt == ExampleFixture.date)
        #expect(!viewModel.state.isSaving)
        #expect(viewModel.state.alert == nil)
    }

    @Test func addWithInvalidTitleShowsAnAlertAndSavesNothing() async throws {
        let fixture = ExampleFixture()
        let viewModel = ExampleViewModel(dependencies: fixture.dependencies)

        await viewModel.send(.add(title: "   "))

        #expect(viewModel.state.alert == ExampleAlert(message: ErrorText.message(for: ItemTitleError.empty)))
        #expect(try await fixture.repository.fetch(ItemQuery()).isEmpty)
    }

    @Test func addFailureKeepsTheErrorInState() async {
        let fixture = ExampleFixture()
        fixture.repository.fail(with: AppError.storage)
        let viewModel = ExampleViewModel(dependencies: fixture.dependencies)

        await viewModel.send(.add(title: "Title"))

        #expect(viewModel.state.alert == ExampleAlert(message: ErrorText.message(for: AppError.storage)))
        #expect(!viewModel.state.isSaving)

        await viewModel.send(.alertDismissed)
        #expect(viewModel.state.alert == nil)
    }

    @Test func repeatedAddWhileSavingSavesOnce() async throws {
        let fixture = ExampleFixture()
        fixture.repository.holdSaves()
        let viewModel = ExampleViewModel(dependencies: fixture.dependencies)

        let first = Task {
            await viewModel.send(.add(title: "First"))
        }
        await ExampleFixture.waitUntil {
            return viewModel.state.isSaving
        }
        #expect(viewModel.state.isSaving)
        await viewModel.send(.add(title: "Second"))

        fixture.repository.releaseSaves()
        await first.value

        let saved = try await fixture.repository.fetch(ItemQuery())
        #expect(
            saved.map { item in
                return item.title
            } == ["First"]
        )
        #expect(!viewModel.state.isSaving)
    }

    @Test func deleteRemovesTheItem() async throws {
        let item = ExampleFixture.item("Gone soon")
        let fixture = ExampleFixture(items: [item])
        let viewModel = ExampleViewModel(dependencies: fixture.dependencies)

        await viewModel.send(.delete(id: item.id))

        #expect(try await fixture.repository.fetch(ItemQuery()).isEmpty)
    }

    @Test func deleteFailureShowsAnAlert() async {
        let item = ExampleFixture.item("Stays")
        let fixture = ExampleFixture(items: [item])
        fixture.repository.fail(with: AppError.storage)
        let viewModel = ExampleViewModel(dependencies: fixture.dependencies)

        await viewModel.send(.delete(id: item.id))

        #expect(viewModel.state.alert == ExampleAlert(message: ErrorText.message(for: AppError.storage)))
    }
}
