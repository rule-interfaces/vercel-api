public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1 {
    public struct EnvStep: Sendable {
        package let contract: VercelContracts.API
        package let id: String
    }
}

extension Vercel.Path.V1 {
    public func env(_ id: String) -> Vercel.Path.V1.EnvStep { .init(contract: contract, id: id) }
}

extension Vercel.Path.V1.EnvStep {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts6.V1.Env.Reply.Get {
        try await self.contract.v1.env.get(id: self.id, VercelContracts6.V1.Env.Request.GetQuery(teamId: teamId, slug: slug))
    }
}
