import Vercel_Contracts_20
public import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Microfrontends.Project {
    public struct ProductionMfeConfig: Sendable {
        package let contract: VercelContracts.API
        package let projectIdOrName: String
    }
}

extension Vercel.Path.V1.Microfrontends.Project {
    public var productionMfeConfig: Vercel.Path.V1.Microfrontends.Project.ProductionMfeConfig { .init(contract: contract, projectIdOrName: projectIdOrName) }
}

extension Vercel.Path.V1.Microfrontends.Project.ProductionMfeConfig {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get {
        try await self.contract.v1.microfrontends.projects.productionMfeConfig.get(
            projectIdOrName: self.projectIdOrName,
            VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Request.GetQuery(teamId: teamId, slug: slug)
        )
    }
}
