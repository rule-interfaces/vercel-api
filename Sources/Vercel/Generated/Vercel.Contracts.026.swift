public import JSON
public import Vercel_Calls_1
import Vercel_Contracts_3
import Vercel_Contracts_7

extension Vercel.Path.V1.GlobalConfigStep {
    public struct Schema: Sendable {
        package let contract: VercelContracts.API
        package let edgeConfigId: String
    }
}

extension Vercel.Path.V1.GlobalConfigStep {
    public var schema: Vercel.Path.V1.GlobalConfigStep.Schema { .init(contract: contract, edgeConfigId: edgeConfigId) }
}

extension Vercel.Path.V1.GlobalConfigStep.Schema {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v1.globalConfig.schema.get(edgeConfigId: self.edgeConfigId, VercelContracts3.V1.GlobalConfig.Schema.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func create(definition: JSON, dryRun: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v1.globalConfig.schema.create(
            edgeConfigId: self.edgeConfigId,
            VercelContracts3.V1.GlobalConfig.Schema.Request.CreateQuery(dryRun: dryRun, teamId: teamId, slug: slug),
            VercelContracts3.V1.GlobalConfig.Schema.Request.Create(definition: definition)
        )
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.globalConfig.schema.delete(edgeConfigId: self.edgeConfigId, VercelContracts3.V1.GlobalConfig.Schema.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}
