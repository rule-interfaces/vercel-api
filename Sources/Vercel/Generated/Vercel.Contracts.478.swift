public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V4 {
    public struct Sandboxes: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V4 {
    public var sandboxes: Vercel.Path.V4.Sandboxes { .init(contract: contract) }
}

extension Vercel.Path.V4.Sandboxes {
    public func create(
        _ query: VercelContracts6.V4.Sandboxes.Request.CreateQuery,
        _ request: VercelContracts6.V4.Sandboxes.Request.Create
    ) async throws(Vercel.Failure) -> Vercel.CreateSandboxesV2Reply {
        try await self.contract.v4.sandboxes.create(query, request)
    }
}
