public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Installation {
    public struct Account: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
    }
}

extension Vercel.Path.V1.Installation {
    public var account: Vercel.Path.V1.Installation.Account { .init(contract: contract, integrationConfigurationId: integrationConfigurationId) }
}

extension Vercel.Path.V1.Installation.Account {
    public func get() async throws(Vercel.Failure) -> VercelContracts6.V1.Installations.Account.Reply.Get {
        try await self.contract.v1.installations.account.get(integrationConfigurationId: self.integrationConfigurationId)
    }
}
