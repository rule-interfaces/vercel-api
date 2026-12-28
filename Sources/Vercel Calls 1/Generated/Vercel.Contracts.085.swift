import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1 {
    public struct GlobalConfig: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var globalConfig: Vercel.Path.V1.GlobalConfig { .init(contract: contract) }
}

extension Vercel.Path.V1.GlobalConfig {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> [VercelContracts6.V1.GlobalConfig.Reply.List] {
        try await self.contract.v1.globalConfig.list(VercelContracts6.V1.GlobalConfig.Request.ListQuery(teamId: teamId, slug: slug))
    }

    public func create(
        _ query: VercelContracts6.V1.GlobalConfig.Request.CreateQuery,
        _ request: VercelContracts6.V1.GlobalConfig.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts6.V1.GlobalConfig.Reply.Create {
        try await self.contract.v1.globalConfig.create(query, request)
    }
}
