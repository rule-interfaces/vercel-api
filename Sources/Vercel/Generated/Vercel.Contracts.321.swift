public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_4

extension Vercel.Path.V1.Organization.Dsync {
    public struct Group: Sendable {
        package let contract: VercelContracts.API
        package let organizationId: String
        package let groupId: String
    }
}

extension Vercel.Path.V1.Organization.Dsync {
    public func group(_ groupId: String) -> Vercel.Path.V1.Organization.Dsync.Group { .init(contract: contract, organizationId: organizationId, groupId: groupId) }
}

extension Vercel.Path.V1.Organization.Dsync.Group {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.OrganizationDirectorySyncGroup {
        try await self.contract.v1.organizations.dsync.groups.get(
            organizationId: self.organizationId,
            groupId: self.groupId,
            VercelContracts4.V1.Organizations.Dsync.Groups.Request.GetQuery(teamId: teamId, slug: slug)
        )
    }

    public func replace(
        _ query: VercelContracts4.V1.Organizations.Dsync.Groups.Request.ReplaceQuery,
        _ headers: VercelContracts4.V1.Organizations.Dsync.Groups.Request.ReplaceHeaders,
        _ request: VercelContracts4.V1.Organizations.Dsync.Groups.Request.Replace
    ) async throws(Vercel.Failure) -> Vercel.OrganizationDirectorySyncGroup {
        try await self.contract.v1.organizations.dsync.groups.replace(organizationId: self.organizationId, groupId: self.groupId, query, headers, request)
    }

    public func delete(
        _ query: VercelContracts4.V1.Organizations.Dsync.Groups.Request.DeleteQuery,
        _ headers: VercelContracts4.V1.Organizations.Dsync.Groups.Request.DeleteHeaders
    ) async throws(Vercel.Failure) {
        try await self.contract.v1.organizations.dsync.groups.delete(organizationId: self.organizationId, groupId: self.groupId, query, headers)
    }
}
