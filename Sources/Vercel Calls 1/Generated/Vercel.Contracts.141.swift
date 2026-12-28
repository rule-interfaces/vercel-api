import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types

extension Vercel.Path.V1.Security.Firewall {
    public struct AttackStatus: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security.Firewall {
    public var attackStatus: Vercel.Path.V1.Security.Firewall.AttackStatus { .init(contract: contract) }
}

extension Vercel.Path.V1.Security.Firewall.AttackStatus {
    public func get(projectId: String, since: Double? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.Firewall.AttackStatus.Reply.Get {
        try await self.contract.v1.security.firewall.attackStatus.get(
            VercelContracts4.V1.Security.Firewall.AttackStatus.Request.GetQuery(projectId: projectId, since: since, teamId: teamId, slug: slug)
        )
    }
}
