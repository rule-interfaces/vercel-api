public import Vercel_Calls_1
import Vercel_Contracts_20
import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Installation.Billing {
    public struct Finalize: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
    }
}

extension Vercel.Path.V1.Installation.Billing {
    public var finalize: Vercel.Path.V1.Installation.Billing.Finalize { .init(contract: contract, integrationConfigurationId: integrationConfigurationId) }
}

extension Vercel.Path.V1.Installation.Billing.Finalize {
    public func create() async throws(Vercel.Failure) { try await self.contract.v1.installations.billing.finalize.create(integrationConfigurationId: self.integrationConfigurationId) }
}
