public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1 {
    public struct GlobalConfigStep: Sendable {
        package let contract: VercelContracts.API
        package let edgeConfigId: String
    }
}

extension Vercel.Path.V1 {
    public func globalConfig(_ edgeConfigId: String) -> Vercel.Path.V1.GlobalConfigStep { .init(contract: contract, edgeConfigId: edgeConfigId) }
}

extension Vercel.Path.V1.GlobalConfigStep {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts6.V1.GlobalConfig.Reply.Get {
        try await self.contract.v1.globalConfig.get(edgeConfigId: self.edgeConfigId, VercelContracts6.V1.GlobalConfig.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func replace(
        _ query: VercelContracts6.V1.GlobalConfig.Request.ReplaceQuery,
        _ request: VercelContracts6.V1.GlobalConfig.Request.Replace
    ) async throws(Vercel.Failure) -> VercelContracts6.V1.GlobalConfig.Reply.Replace {
        try await self.contract.v1.globalConfig.replace(edgeConfigId: self.edgeConfigId, query, request)
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.globalConfig.delete(edgeConfigId: self.edgeConfigId, VercelContracts6.V1.GlobalConfig.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}
