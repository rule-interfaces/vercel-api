public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types_2

extension Vercel.Path.V1.Security.Firewall {
    public struct Bypass: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security.Firewall {
    public var bypass: Vercel.Path.V1.Security.Firewall.Bypass { .init(contract: contract) }
}

extension Vercel.Path.V1.Security.Firewall.Bypass {
    public func list(
        projectId: String,
        limit: Double? = nil,
        sourceIp: String? = nil,
        domain: String? = nil,
        projectScope: Bool? = nil,
        offset: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.Firewall.Bypass.Reply.List {
        try await self.contract.v1.security.firewall.bypass.list(
            VercelContracts4.V1.Security.Firewall.Bypass.Request.ListQuery(
                projectId: projectId,
                limit: limit,
                sourceIp: sourceIp,
                domain: domain,
                projectScope: projectScope,
                offset: offset,
                teamId: teamId,
                slug: slug
            )
        )
    }

    public func create(
        projectId: String,
        teamId: String? = nil,
        slug: String? = nil,
        domain: String? = nil,
        projectScope: Bool? = nil,
        sourceIp: String? = nil,
        allSources: Bool? = nil,
        ttl: Double? = nil,
        note: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.Firewall.Bypass.Reply.Create {
        try await self.contract.v1.security.firewall.bypass.create(
            VercelContracts4.V1.Security.Firewall.Bypass.Request.CreateQuery(projectId: projectId, teamId: teamId, slug: slug),
            VercelContracts4.V1.Security.Firewall.Bypass.Request.Create(domain: domain, projectScope: projectScope, sourceIp: sourceIp, allSources: allSources, ttl: ttl, note: note)
        )
    }

    public func delete(
        projectId: String,
        teamId: String? = nil,
        slug: String? = nil,
        domain: String? = nil,
        projectScope: Bool? = nil,
        sourceIp: String? = nil,
        allSources: Bool? = nil,
        note: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.PutProjectDaemonInstancesReply {
        try await self.contract.v1.security.firewall.bypass.delete(
            VercelContracts4.V1.Security.Firewall.Bypass.Request.DeleteQuery(projectId: projectId, teamId: teamId, slug: slug),
            VercelContracts4.V1.Security.Firewall.Bypass.Request.Delete(domain: domain, projectScope: projectScope, sourceIp: sourceIp, allSources: allSources, note: note)
        )
    }
}
