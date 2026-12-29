public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V3 {
    public struct Sandbox: Sendable {
        package let contract: VercelContracts.API
        package let name: String
    }
}

extension Vercel.Path.V3 {
    public func sandbox(_ name: String) -> Vercel.Path.V3.Sandbox { .init(contract: contract, name: name) }
}

extension Vercel.Path.V3.Sandbox {
    public func fork(_ query: VercelContracts6.V3.Sandboxes.Request.ForkQuery, _ request: VercelContracts6.V3.Sandboxes.Request.Fork) async throws(Vercel.Failure) -> Vercel.CreateSandboxesV2Reply {
        try await self.contract.v3.sandboxes.fork(name: self.name, query, request)
    }
}
