public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1.GlobalConfigStep {
    public struct Items: Sendable {
        package let contract: VercelContracts.API
        package let edgeConfigId: String
    }
}

extension Vercel.Path.V1.GlobalConfigStep {
    public var items: Vercel.Path.V1.GlobalConfigStep.Items { .init(contract: contract, edgeConfigId: edgeConfigId) }
}

extension Vercel.Path.V1.GlobalConfigStep.Items {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> [Vercel.GlobalConfigItem] {
        try await self.contract.v1.globalConfig.items.list(edgeConfigId: self.edgeConfigId, VercelContracts6.V1.GlobalConfig.Items.Request.ListQuery(teamId: teamId, slug: slug))
    }

    public func update(
        _ query: VercelContracts6.V1.GlobalConfig.Items.Request.UpdateQuery,
        _ headers: VercelContracts6.V1.GlobalConfig.Items.Request.UpdateHeaders,
        _ request: VercelContracts6.V1.GlobalConfig.Items.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts6.V1.GlobalConfig.Items.Reply.Update {
        try await self.contract.v1.globalConfig.items.update(edgeConfigId: self.edgeConfigId, query, headers, request)
    }
}
