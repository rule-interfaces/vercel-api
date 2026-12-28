public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Installation {
    public struct MemberStep: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
        package let memberId: String
    }
}

extension Vercel.Path.V1.Installation {
    public func member(_ memberId: String) -> Vercel.Path.V1.Installation.MemberStep { .init(contract: contract, integrationConfigurationId: integrationConfigurationId, memberId: memberId) }
}

extension Vercel.Path.V1.Installation.MemberStep {
    public func get() async throws(Vercel.Failure) -> VercelContracts6.V1.Installations.Member.Reply.Get {
        try await self.contract.v1.installations.member.get(integrationConfigurationId: self.integrationConfigurationId, memberId: self.memberId)
    }
}
