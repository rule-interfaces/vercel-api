public import Coder
public import IETF_RFC_3339
public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Installation.Billing {
    public struct Balance: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
    }
}

extension Vercel.Path.V1.Installation.Billing {
    public var balance: Vercel.Path.V1.Installation.Billing.Balance { .init(contract: contract, integrationConfigurationId: integrationConfigurationId) }
}

extension Vercel.Path.V1.Installation.Billing.Balance {
    public func create(timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, balances: [VercelContracts6.V1.Installations.Billing.Balance.Request.Create.Balances]) async throws(Vercel.Failure) {
        try await self.contract.v1.installations.billing.balance.create(
            integrationConfigurationId: self.integrationConfigurationId,
            VercelContracts6.V1.Installations.Billing.Balance.Request.Create(timestamp: timestamp, balances: balances)
        )
    }
}
