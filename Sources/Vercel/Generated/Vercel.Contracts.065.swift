public import JSON
public import Vercel_Calls_1
public import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types_1
public import Vercel_Types_2
public import Vercel_Types_3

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
    public func get() async throws(Vercel.Failure) -> VercelContracts3.V1.Installations.Resources.Reply.Get {
        try await self.contract.v1.installations.resources.get(integrationConfigurationId: self.integrationConfigurationId, resourceId: self.resourceId)
    }

    public func replace(
        productId: String,
        name: String,
        status: VercelContracts3.V1.Installations.Resources.Request.Replace.Status,
        ownership: VercelContracts3.V1.Installations.Resources.Request.Replace.Ownership? = nil,
        metadata: JSON? = nil,
        billingPlan: Vercel.BillingPlan? = nil,
        notification: VercelContracts3.V1.Installations.Resources.Request.Replace.Notification? = nil,
        extras: JSON? = nil,
        secrets: [Vercel.Secrets]? = nil,
        customClaims: Vercel.CustomClaims? = nil,
        callerClaims: Vercel.CallerClaims? = nil
    ) async throws(Vercel.Failure) -> Vercel.NewTeam {
        try await self.contract.v1.installations.resources.replace(
            integrationConfigurationId: self.integrationConfigurationId,
            resourceId: self.resourceId,
            VercelContracts3.V1.Installations.Resources.Request.Replace(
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
        ownership: VercelContracts3.V1.Installations.Resources.Request.Update.Ownership? = nil,
        name: String? = nil,
        status: VercelContracts3.V1.Installations.Resources.Request.Update.Status? = nil,
        metadata: JSON? = nil,
        billingPlan: Vercel.BillingPlan? = nil,
        notification: Vercel.Notification? = nil,
        extras: JSON? = nil,
        secrets: VercelContracts3.V1.Installations.Resources.Request.Update.Secrets? = nil,
        customClaims: Vercel.CustomClaims? = nil,
        callerClaims: Vercel.CallerClaims? = nil,
        credentialTypes: [VercelContracts3.V1.Installations.Resources.Request.Update.CredentialTypes]? = nil
    ) async throws(Vercel.Failure) -> Vercel.NewTeam {
        try await self.contract.v1.installations.resources.update(
            integrationConfigurationId: self.integrationConfigurationId,
            resourceId: self.resourceId,
            VercelContracts3.V1.Installations.Resources.Request.Update(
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
