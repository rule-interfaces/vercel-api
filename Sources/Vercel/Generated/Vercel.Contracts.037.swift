public import HTTP
public import HTTP_Router_Reply
public import Vercel_Calls_1
import Vercel_Contracts_20
import Vercel_Contracts_6
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1.GlobalConfigStep {
    public struct ItemStep: Sendable {
        package let contract: VercelContracts.API
        package let edgeConfigId: String
        package let edgeConfigItemKey: String
    }
}

extension Vercel.Path.V1.GlobalConfigStep {
    public func item(_ edgeConfigItemKey: String) -> Vercel.Path.V1.GlobalConfigStep.ItemStep { .init(contract: contract, edgeConfigId: edgeConfigId, edgeConfigItemKey: edgeConfigItemKey) }
}

extension Vercel.Path.V1.GlobalConfigStep.ItemStep {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.GlobalConfigItem? {
        try await self.contract.v1.globalConfig.item.get(
            edgeConfigId: self.edgeConfigId,
            edgeConfigItemKey: self.edgeConfigItemKey,
            VercelContracts6.V1.GlobalConfig.Item.Request.GetQuery(teamId: teamId, slug: slug)
        ).body
    }

    public func getReply(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Vercel.GlobalConfigItem?> {
        try await self.contract.v1.globalConfig.item.get(
            edgeConfigId: self.edgeConfigId,
            edgeConfigItemKey: self.edgeConfigItemKey,
            VercelContracts6.V1.GlobalConfig.Item.Request.GetQuery(teamId: teamId, slug: slug)
        )
    }
}
