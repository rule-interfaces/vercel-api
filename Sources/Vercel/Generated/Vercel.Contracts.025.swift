public import Vercel_Calls_1
public import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types_3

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
        try await self.contract.v1.globalConfig.items.list(edgeConfigId: self.edgeConfigId, VercelContracts3.V1.GlobalConfig.Items.Request.ListQuery(teamId: teamId, slug: slug))
    }

    public func update(
        items: [VercelContracts3.V1.GlobalConfig.Items.Request.Update.Items],
        teamId: String? = nil,
        slug: String? = nil,
        ifMatch: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts3.V1.GlobalConfig.Items.Reply.Update {
        try await self.contract.v1.globalConfig.items.update(
            edgeConfigId: self.edgeConfigId,
            VercelContracts3.V1.GlobalConfig.Items.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts3.V1.GlobalConfig.Items.Request.UpdateHeaders(ifMatch: ifMatch),
            VercelContracts3.V1.GlobalConfig.Items.Request.Update(items: items)
        )
    }
}
