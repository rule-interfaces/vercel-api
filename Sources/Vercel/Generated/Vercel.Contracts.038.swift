public import Vercel_Calls_1
import Vercel_Contracts_20
import Vercel_Contracts_6
public import Vercel_Types
public import Vercel_Types_1

extension Vercel.Path.V1.GlobalConfigStep {
    public struct TokenStep: Sendable {
        package let contract: VercelContracts.API
        package let edgeConfigId: String
        package let token: String
    }
}

extension Vercel.Path.V1.GlobalConfigStep {
    public func token(_ token: String) -> Vercel.Path.V1.GlobalConfigStep.TokenStep { .init(contract: contract, edgeConfigId: edgeConfigId, token: token) }
}

extension Vercel.Path.V1.GlobalConfigStep.TokenStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.GlobalConfigToken {
        try await self.contract.v1.globalConfig.token.get(
            edgeConfigId: self.edgeConfigId,
            token: self.token,
            VercelContracts6.V1.GlobalConfig.Token.Request.GetEdgeConfigIdTokenQuery(teamId: teamId, slug: slug)
        )
    }
}
