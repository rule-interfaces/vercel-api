public import Coder
public import IETF_RFC_3339
public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Installation.Billing {
    public struct Invoices: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
    }
}

extension Vercel.Path.V1.Installation.Billing {
    public var invoices: Vercel.Path.V1.Installation.Billing.Invoices { .init(contract: contract, integrationConfigurationId: integrationConfigurationId) }
}

extension Vercel.Path.V1.Installation.Billing.Invoices {
    public func create(
        invoiceDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        period: VercelContracts6.V1.Installations.Billing.Invoices.Request.Create.Period,
        items: [VercelContracts6.V1.Installations.Billing.Invoices.Request.Create.Items],
        externalId: String? = nil,
        memo: String? = nil,
        discounts: [VercelContracts6.V1.Installations.Billing.Invoices.Request.Create.Discounts]? = nil,
        final: Bool? = nil,
        test: VercelContracts6.V1.Installations.Billing.Invoices.Request.Create.Test? = nil
    ) async throws(Vercel.Failure) -> VercelContracts6.V1.Installations.Billing.Invoices.Reply.Create {
        try await self.contract.v1.installations.billing.invoices.create(
            integrationConfigurationId: self.integrationConfigurationId,
            VercelContracts6.V1.Installations.Billing.Invoices.Request.Create(
                invoiceDate: invoiceDate,
                period: period,
                items: items,
                externalId: externalId,
                memo: memo,
                discounts: discounts,
                final: final,
                test: test
            )
        )
    }
}
