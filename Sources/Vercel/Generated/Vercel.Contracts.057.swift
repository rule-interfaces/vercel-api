public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Installation: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
    }
}

extension Vercel.Path.V1 {
    public func installation(_ integrationConfigurationId: String) -> Vercel.Path.V1.Installation { .init(contract: contract, integrationConfigurationId: integrationConfigurationId) }
}

extension Vercel.Path.V1.Installation {
    public func update(
        status: VercelContracts6.V1.Installations.Request.Update.Status? = nil,
        externalId: String? = nil,
        billingPlan: VercelContracts6.V1.Installations.Request.Update.BillingPlan? = nil,
        notification: VercelContracts6.V1.Installations.Request.Update.Notification? = nil
    ) async throws(Vercel.Failure) {
        try await self.contract.v1.installations.update(
            integrationConfigurationId: self.integrationConfigurationId,
            VercelContracts6.V1.Installations.Request.Update(status: status, externalId: externalId, billingPlan: billingPlan, notification: notification)
        )
    }

    public func create(event: VercelContracts6.V1.Installations.Request.Create.Event) async throws(Vercel.Failure) {
        try await self.contract.v1.installations.create(integrationConfigurationId: self.integrationConfigurationId, VercelContracts6.V1.Installations.Request.Create(event: event))
    }
}
