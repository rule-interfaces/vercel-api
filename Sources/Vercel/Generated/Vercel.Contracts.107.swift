public import Vercel_Calls_1
public import Vercel_Contracts_10
public import Vercel_Types

extension Vercel.Path.V8.Artifacts {
    public struct Events: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V8.Artifacts {
    public var events: Vercel.Path.V8.Artifacts.Events { .init(contract: contract) }
}

extension Vercel.Path.V8.Artifacts.Events {
    public func create(
        _ query: VercelContracts10.V8.Artifacts.Events.Request.CreateQuery,
        _ headers: VercelContracts10.V8.Artifacts.Events.Request.CreateHeaders,
        _ request: [VercelContracts10.V8.Artifacts.Events.Request.CreateBody]
    ) async throws(Vercel.Failure) {
        try await self.contract.v8.artifacts.events.create(query, headers, request)
    }
}
