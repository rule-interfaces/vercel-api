public import JSON
public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Installation {
    public struct Resource: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
        package let resourceId: String
    }
}

extension Vercel.Path.V1.Installation {
    public func resource(_ resourceId: String) -> Vercel.Path.V1.Installation.Resource { .init(contract: contract, integrationConfigurationId: integrationConfigurationId, resourceId: resourceId) }
}

extension Vercel.Path.V1.Installation.Resource {
    public func get() async throws(Vercel.Failure) -> VercelContracts6.V1.Installations.Resources.Reply.Get {
        try await self.contract.v1.installations.resources.get(integrationConfigurationId: self.integrationConfigurationId, resourceId: self.resourceId)
    }

    public func replace(
        productId: String,
        name: String,
        status: VercelContracts6.V1.Installations.Resources.Request.Replace.Status,
        ownership: VercelContracts6.V1.Installations.Resources.Request.Replace.Ownership? = nil,
        metadata: JSON? = nil,
        billingPlan: VercelContracts6.V1.Installations.Resources.Request.Replace.BillingPlan? = nil,
        notification: VercelContracts6.V1.Installations.Resources.Request.Replace.Notification? = nil,
        extras: JSON? = nil,
        secrets: [VercelContracts6.V1.Installations.Resources.Request.Replace.Secrets]? = nil,
        customClaims: VercelContracts6.V1.Installations.Resources.Request.Replace.CustomClaims? = nil,
        callerClaims: VercelContracts6.V1.Installations.Resources.Request.Replace.CallerClaims? = nil
    ) async throws(Vercel.Failure) -> VercelContracts6.V1.Installations.Resources.Reply.Replace {
        try await self.contract.v1.installations.resources.replace(
            integrationConfigurationId: self.integrationConfigurationId,
            resourceId: self.resourceId,
            VercelContracts6.V1.Installations.Resources.Request.Replace(
                productId: productId,
                name: name,
                status: status,
                ownership: ownership,
                metadata: metadata,
                billingPlan: billingPlan,
                notification: notification,
                extras: extras,
                secrets: secrets,
                customClaims: customClaims,
                callerClaims: callerClaims
            )
        )
    }

    public func update(
        ownership: VercelContracts6.V1.Installations.Resources.Request.Update.Ownership? = nil,
        name: String? = nil,
        status: VercelContracts6.V1.Installations.Resources.Request.Update.Status? = nil,
        metadata: JSON? = nil,
        billingPlan: VercelContracts6.V1.Installations.Resources.Request.Update.BillingPlan? = nil,
        notification: VercelContracts6.V1.Installations.Resources.Request.Update.Notification? = nil,
        extras: JSON? = nil,
        secrets: VercelContracts6.V1.Installations.Resources.Request.Update.Secrets? = nil,
        customClaims: VercelContracts6.V1.Installations.Resources.Request.Update.CustomClaims? = nil,
        callerClaims: VercelContracts6.V1.Installations.Resources.Request.Update.CallerClaims? = nil,
        credentialTypes: [VercelContracts6.V1.Installations.Resources.Request.Update.CredentialTypes]? = nil
    ) async throws(Vercel.Failure) -> VercelContracts6.V1.Installations.Resources.Reply.Update {
        try await self.contract.v1.installations.resources.update(
            integrationConfigurationId: self.integrationConfigurationId,
            resourceId: self.resourceId,
            VercelContracts6.V1.Installations.Resources.Request.Update(
                ownership: ownership,
                name: name,
                status: status,
                metadata: metadata,
                billingPlan: billingPlan,
                notification: notification,
                extras: extras,
                secrets: secrets,
                customClaims: customClaims,
                callerClaims: callerClaims,
                credentialTypes: credentialTypes
            )
        )
    }

    public func delete() async throws(Vercel.Failure) {
        try await self.contract.v1.installations.resources.delete(integrationConfigurationId: self.integrationConfigurationId, resourceId: self.resourceId)
    }
}
