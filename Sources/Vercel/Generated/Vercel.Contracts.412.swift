public import Vercel_Contracts_6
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
        _ query: VercelContracts6.V3.Sandboxes.Request.CreateQuery,
        _ request: VercelContracts6.V3.Sandboxes.Request.Create
    ) async throws(Vercel.Failure) -> Vercel.CreateSandboxesV2Reply {
        try await self.contract.v3.sandboxes.create(query, request)
    }
}
