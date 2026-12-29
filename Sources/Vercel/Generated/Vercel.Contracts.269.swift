public import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types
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
    public func get(
        _ query: VercelContracts3.V1.GlobalConfig.Token.Request.GetEdgeConfigIdQuery,
        _ headers: VercelContracts3.V1.GlobalConfig.Token.Request.GetEdgeConfigIdQueryHeaders
    ) async throws(Vercel.Failure) -> Vercel.GlobalConfigTokenMetadata {
        try await self.contract.v1.globalConfig.token.get(edgeConfigId: self.edgeConfigId, query, headers)
    }

    public func create(
        _ query: VercelContracts3.V1.GlobalConfig.Token.Request.CreateQuery,
        _ request: VercelContracts3.V1.GlobalConfig.Token.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts3.V1.GlobalConfig.Token.Reply.Create {
        try await self.contract.v1.globalConfig.token.create(edgeConfigId: self.edgeConfigId, query, request)
    }
}
