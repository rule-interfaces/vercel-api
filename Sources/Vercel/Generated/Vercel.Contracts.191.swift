public import Vercel_Calls_1
public import Vercel_Contracts_11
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
    public func fork(
        _ query: VercelContracts11.V3.Sandboxes.Request.ForkQuery,
        _ request: VercelContracts11.V3.Sandboxes.Request.Fork
    ) async throws(Vercel.Failure) -> VercelContracts11.V3.Sandboxes.Reply.Fork {
        try await self.contract.v3.sandboxes.fork(name: self.name, query, request)
    }
}
