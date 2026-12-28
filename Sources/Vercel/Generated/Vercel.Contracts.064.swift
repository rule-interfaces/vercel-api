public import Coder
public import IETF_RFC_3339
public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Installation {
    public struct Billing: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
    }
}

extension Vercel.Path.V1.Installation {
    public var billing: Vercel.Path.V1.Installation.Billing { .init(contract: contract, integrationConfigurationId: integrationConfigurationId) }
}

extension Vercel.Path.V1.Installation.Billing {
    public func submit(
        timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        eod: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        period: VercelContracts6.V1.Installations.Billing.Request.Submit.Period,
        billing: VercelContracts6.V1.Installations.Billing.Request.Submit.Billing,
        usage: [VercelContracts6.V1.Installations.Billing.Request.Submit.Usage]
    ) async throws(Vercel.Failure) {
        try await self.contract.v1.installations.billing.submit(
            integrationConfigurationId: self.integrationConfigurationId,
            VercelContracts6.V1.Installations.Billing.Request.Submit(timestamp: timestamp, eod: eod, period: period, billing: billing, usage: usage)
        )
    }
}
