public import Vercel_Calls_1
public import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types_1

extension Vercel.Path.V1.GlobalConfigStep {
    public struct Token: Sendable {
        package let contract: VercelContracts.API
        package let edgeConfigId: String
    }
}

extension Vercel.Path.V1.GlobalConfigStep {
    public var token: Vercel.Path.V1.GlobalConfigStep.Token { .init(contract: contract, edgeConfigId: edgeConfigId) }
}

extension Vercel.Path.V1.GlobalConfigStep.Token {
    public func get(xVercelGlobalConfigToken: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.GlobalConfigTokenMetadata {
        try await self.contract.v1.globalConfig.token.get(
            edgeConfigId: self.edgeConfigId,
            VercelContracts3.V1.GlobalConfig.Token.Request.GetEdgeConfigIdQuery(teamId: teamId, slug: slug),
            VercelContracts3.V1.GlobalConfig.Token.Request.GetEdgeConfigIdQueryHeaders(xVercelGlobalConfigToken: xVercelGlobalConfigToken)
        )
    }

    public func create(label: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts3.V1.GlobalConfig.Token.Reply.Create {
        try await self.contract.v1.globalConfig.token.create(
            edgeConfigId: self.edgeConfigId,
            VercelContracts3.V1.GlobalConfig.Token.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts3.V1.GlobalConfig.Token.Request.Create(label: label)
        )
    }
}
