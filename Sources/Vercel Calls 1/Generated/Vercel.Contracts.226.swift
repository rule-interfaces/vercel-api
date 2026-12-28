public import Coder
public import IETF_RFC_3986
import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types

extension Vercel.Path.V1.Deployment.Integration.Resource {
    public struct Action: Sendable {
        package let contract: VercelContracts.API
        package let deploymentId: String
        package let integrationConfigurationId: String
        package let resourceId: String
        package let action: String
    }
}

extension Vercel.Path.V1.Deployment.Integration.Resource {
    public func action(_ action: String) -> Vercel.Path.V1.Deployment.Integration.Resource.Action {
        .init(contract: contract, deploymentId: deploymentId, integrationConfigurationId: integrationConfigurationId, resourceId: resourceId, action: action)
    }
}

extension Vercel.Path.V1.Deployment.Integration.Resource.Action {
    public func update(
        status: VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Status? = nil,
        statusText: String? = nil,
        statusUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        outcomes: [VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update.Outcomes]? = nil
    ) async throws(Vercel.Failure) {
        try await self.contract.v1.deployments.integrations.resources.actions.update(
            deploymentId: self.deploymentId,
            integrationConfigurationId: self.integrationConfigurationId,
            resourceId: self.resourceId,
            action: self.action,
            VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Request.Update(status: status, statusText: statusText, statusUrl: statusUrl, outcomes: outcomes)
        )
    }
}
