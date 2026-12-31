public import Vercel_Calls_1
public import Vercel_Contracts_5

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
        _ query: VercelContracts5.V8.Artifacts.Events.Request.CreateQuery,
        _ headers: VercelContracts5.V8.Artifacts.Events.Request.CreateHeaders,
        _ request: [VercelContracts5.V8.Artifacts.Events.Request.CreateBody]
    ) async throws(Vercel.Failure) {
        try await self.contract.v8.artifacts.events.create(query, headers, request)
    }
}
