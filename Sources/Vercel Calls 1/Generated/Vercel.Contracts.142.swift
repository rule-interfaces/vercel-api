import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types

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
        _ query: VercelContracts4.V1.Security.Firewall.Bypass.Request.CreateQuery,
        _ request: VercelContracts4.V1.Security.Firewall.Bypass.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.Firewall.Bypass.Reply.Create {
        try await self.contract.v1.security.firewall.bypass.create(query, request)
    }

    public func delete(
        _ query: VercelContracts4.V1.Security.Firewall.Bypass.Request.DeleteQuery,
        _ request: VercelContracts4.V1.Security.Firewall.Bypass.Request.Delete
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.Firewall.Bypass.Reply.Delete {
        try await self.contract.v1.security.firewall.bypass.delete(query, request)
    }
}
