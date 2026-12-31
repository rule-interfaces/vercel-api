public import Vercel_Calls_1
public import Vercel_Contracts_3
import Vercel_Contracts_7

extension Vercel.Path.V1.Installation.Billing {
    public struct Invoice: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
        package let invoiceId: String
    }
}

extension Vercel.Path.V1.Installation.Billing {
    public func invoice(_ invoiceId: String) -> Vercel.Path.V1.Installation.Billing.Invoice { .init(contract: contract, integrationConfigurationId: integrationConfigurationId, invoiceId: invoiceId) }
}

extension Vercel.Path.V1.Installation.Billing.Invoice {
    public func get() async throws(Vercel.Failure) -> VercelContracts3.V1.Installations.Billing.Invoices.Reply.Get {
        try await self.contract.v1.installations.billing.invoices.get(integrationConfigurationId: self.integrationConfigurationId, invoiceId: self.invoiceId)
    }

    public func actions(_ request: VercelContracts3.V1.Installations.Billing.Invoices.Request.ActionsBody) async throws(Vercel.Failure) {
        try await self.contract.v1.installations.billing.invoices.actions(integrationConfigurationId: self.integrationConfigurationId, invoiceId: self.invoiceId, request)
    }
}
