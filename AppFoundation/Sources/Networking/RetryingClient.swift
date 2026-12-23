//
//  RetryingClient.swift
//  Networking
//
//  Created by Sindhu on 23/12/26.
//

public struct RetryingClient: HTTPClient {
    private let client: any HTTPClient
    private let maximumAttempts: Int
    private let firstDelay: Duration
    private let wait: @Sendable (Duration) async throws -> Void

    public init(
        wrapping client: any HTTPClient,
        maximumAttempts: Int = 3,
        firstDelay: Duration = .milliseconds(500),
        wait: @escaping @Sendable (Duration) async throws -> Void = { duration in
            try await Task.sleep(for: duration)
        }
    ) {
        self.client = client
        self.maximumAttempts = max(maximumAttempts, 1)
        self.firstDelay = firstDelay
        self.wait = wait
    }

    public func send<Response>(_ request: Request<Response>) async throws(NetworkError) -> Response {
        var attempt = 1
        var delay = firstDelay
        while true {
            do {
                return try await client.send(request)
            } catch {
                guard request.method.isSafeToRetry, isTemporary(error), attempt < maximumAttempts else {
                    throw error
                }
            }
            do {
                try await wait(delay)
            } catch {
                throw NetworkError.cancelled
            }
            attempt += 1
            delay *= 2
        }
    }

    private func isTemporary(_ error: NetworkError) -> Bool {
        switch error {
        case .offline, .unreachable:
            return true
        case .badStatus(let status):
            return status >= 500
        case .invalidRequest, .cancelled, .unreadable:
            return false
        }
    }
}
