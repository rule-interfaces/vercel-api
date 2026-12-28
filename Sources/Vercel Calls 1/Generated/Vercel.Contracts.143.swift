import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types

extension Vercel.Path.V1.Security.Firewall {
    public struct Events: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security.Firewall {
    public var events: Vercel.Path.V1.Security.Firewall.Events { .init(contract: contract) }
}

extension Vercel.Path.V1.Security.Firewall.Events {
    public func list(
        projectId: String,
        sort: VercelContracts4.V1.Security.Firewall.Events.Request.ListQuery.Sort? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        startTimestamp: Int64? = nil,
        endTimestamp: Int64? = nil,
        hosts: String? = nil,
        ip: [String]? = nil,
        isActive: Bool? = nil,
        action: [VercelContracts4.V1.Security.Firewall.Events.Request.ListQuery.Action]? = nil,
        actionType: [VercelContracts4.V1.Security.Firewall.Events.Request.ListQuery.ActionType]? = nil,
        ruleKind: VercelContracts4.V1.Security.Firewall.Events.Request.ListQuery.RuleKind? = nil,
        ruleId: [String]? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.Firewall.Events.Reply.List {
        try await self.contract.v1.security.firewall.events.list(
            VercelContracts4.V1.Security.Firewall.Events.Request.ListQuery(
                projectId: projectId,
                sort: sort,
                limit: limit,
                cursor: cursor,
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
