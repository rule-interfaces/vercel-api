public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types
public import Vercel_Types_2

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
            VercelContracts8.V1.Organizations.Dsync.Groups.Request.GetQuery(teamId: teamId, slug: slug)
        )
    }

    public func replace(
        _ query: VercelContracts8.V1.Organizations.Dsync.Groups.Request.ReplaceQuery,
        _ headers: VercelContracts8.V1.Organizations.Dsync.Groups.Request.ReplaceHeaders,
        _ request: VercelContracts8.V1.Organizations.Dsync.Groups.Request.Replace
    ) async throws(Vercel.Failure) -> Vercel.OrganizationDirectorySyncGroup {
        try await self.contract.v1.organizations.dsync.groups.replace(organizationId: self.organizationId, groupId: self.groupId, query, headers, request)
    }

    public func delete(
        _ query: VercelContracts8.V1.Organizations.Dsync.Groups.Request.DeleteQuery,
        _ headers: VercelContracts8.V1.Organizations.Dsync.Groups.Request.DeleteHeaders
    ) async throws(Vercel.Failure) {
        try await self.contract.v1.organizations.dsync.groups.delete(organizationId: self.organizationId, groupId: self.groupId, query, headers)
    }
}
