public import Vercel_Calls_1
public import Vercel_Contracts_5

extension Vercel.Path.V2.Deployment {
    public struct Aliases: Sendable {
        package let contract: VercelContracts.API
        package let deploymentId: String
    }
}

extension Vercel.Path.V2.Deployment {
    public var aliases: Vercel.Path.V2.Deployment.Aliases { .init(contract: contract, deploymentId: deploymentId) }
}

extension Vercel.Path.V2.Deployment.Aliases {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V2.Deployments.Aliases.Reply.List {
        try await self.contract.v2.deployments.aliases.list(deploymentId: self.deploymentId, VercelContracts5.V2.Deployments.Aliases.Request.ListQuery(teamId: teamId, slug: slug))
    }

    public func create(teamId: String? = nil, slug: String? = nil, alias: String? = nil, redirect: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V2.Deployments.Aliases.Reply.Create {
        try await self.contract.v2.deployments.aliases.create(
            deploymentId: self.deploymentId,
            VercelContracts5.V2.Deployments.Aliases.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts5.V2.Deployments.Aliases.Request.Create(alias: alias, redirect: redirect)
        )
    }
}
