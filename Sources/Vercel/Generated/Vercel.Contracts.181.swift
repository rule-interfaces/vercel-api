public import Vercel_Calls_1
public import Vercel_Contracts_11
public import Vercel_Types

extension Vercel.Path.V3 {
    public struct Sandboxes: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V3 {
    public var sandboxes: Vercel.Path.V3.Sandboxes { .init(contract: contract) }
}

extension Vercel.Path.V3.Sandboxes {
    public func create(
        _ query: VercelContracts11.V3.Sandboxes.Request.CreateQuery,
        _ request: VercelContracts11.V3.Sandboxes.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts11.V3.Sandboxes.Reply.Create {
        try await self.contract.v3.sandboxes.create(query, request)
    }
}
