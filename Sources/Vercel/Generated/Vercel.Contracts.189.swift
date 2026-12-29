public import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Deployment {
    public struct FeatureFlags: Sendable {
        package let contract: VercelContracts.API
        package let deploymentId: String
    }
}

extension Vercel.Path.V1.Deployment {
    public var featureFlags: Vercel.Path.V1.Deployment.FeatureFlags { .init(contract: contract, deploymentId: deploymentId) }
}

extension Vercel.Path.V1.Deployment.FeatureFlags {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts1.V1.Deployments.FeatureFlags.Reply.List {
        try await self.contract.v1.deployments.featureFlags.list(deploymentId: self.deploymentId, VercelContracts1.V1.Deployments.FeatureFlags.Request.ListQuery(teamId: teamId, slug: slug))
    }
}
