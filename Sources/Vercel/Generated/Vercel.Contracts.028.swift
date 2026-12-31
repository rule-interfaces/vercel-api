public import Vercel_Calls_1
import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types_1

extension Vercel.Path.V1.GlobalConfigStep {
    public struct Tokens: Sendable {
        package let contract: VercelContracts.API
        package let edgeConfigId: String
    }
}

extension Vercel.Path.V1.GlobalConfigStep {
    public var tokens: Vercel.Path.V1.GlobalConfigStep.Tokens { .init(contract: contract, edgeConfigId: edgeConfigId) }
}

extension Vercel.Path.V1.GlobalConfigStep.Tokens {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> [Vercel.GlobalConfigToken] {
        try await self.contract.v1.globalConfig.tokens.list(edgeConfigId: self.edgeConfigId, VercelContracts3.V1.GlobalConfig.Tokens.Request.ListQuery(teamId: teamId, slug: slug))
    }

    public func delete(teamId: String? = nil, slug: String? = nil, tokens: [String]? = nil, ids: [String]? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.globalConfig.tokens.delete(
            edgeConfigId: self.edgeConfigId,
            VercelContracts3.V1.GlobalConfig.Tokens.Request.DeleteQuery(teamId: teamId, slug: slug),
            VercelContracts3.V1.GlobalConfig.Tokens.Request.Delete(tokens: tokens, ids: ids)
        )
    }
}
