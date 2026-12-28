import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types

extension Vercel.Path.V1.Security.Firewall.Events {
    public struct Summary: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security.Firewall.Events {
    public var summary: Vercel.Path.V1.Security.Firewall.Events.Summary { .init(contract: contract) }
}

extension Vercel.Path.V1.Security.Firewall.Events.Summary {
    public func get(
        projectId: String,
        startTimestamp: Int64? = nil,
        endTimestamp: Int64? = nil,
        hosts: String? = nil,
        ip: [String]? = nil,
        isActive: Bool? = nil,
        action: [VercelContracts4.V1.Security.Firewall.Events.Summary.Request.GetQuery.Action]? = nil,
        actionType: [VercelContracts4.V1.Security.Firewall.Events.Summary.Request.GetQuery.ActionType]? = nil,
        ruleKind: VercelContracts4.V1.Security.Firewall.Events.Summary.Request.GetQuery.RuleKind? = nil,
        ruleId: [String]? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.Firewall.Events.Summary.Reply.Get {
        try await self.contract.v1.security.firewall.events.summary.get(
            VercelContracts4.V1.Security.Firewall.Events.Summary.Request.GetQuery(
                projectId: projectId,
                startTimestamp: startTimestamp,
                endTimestamp: endTimestamp,
                hosts: hosts,
                ip: ip,
                isActive: isActive,
                action: action,
                actionType: actionType,
                ruleKind: ruleKind,
                ruleId: ruleId,
                teamId: teamId,
                slug: slug
            )
        )
    }
}
