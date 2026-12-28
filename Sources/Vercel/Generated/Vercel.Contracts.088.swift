public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types

extension Vercel.Path.V1.Organization.Dsync {
    public struct Groups: Sendable {
        package let contract: VercelContracts.API
        package let organizationId: String
    }
}

extension Vercel.Path.V1.Organization.Dsync {
    public var groups: Vercel.Path.V1.Organization.Dsync.Groups { .init(contract: contract, organizationId: organizationId) }
}

extension Vercel.Path.V1.Organization.Dsync.Groups {
    public func list(
        cursor: String? = nil,
        limit: Double? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts8.V1.Organizations.Dsync.Groups.Reply.List {
        try await self.contract.v1.organizations.dsync.groups.list(
            organizationId: self.organizationId,
            VercelContracts8.V1.Organizations.Dsync.Groups.Request.ListQuery(cursor: cursor, limit: limit, teamId: teamId, slug: slug)
        )
    }
}
