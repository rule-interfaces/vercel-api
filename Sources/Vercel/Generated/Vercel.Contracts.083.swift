public import Vercel_Calls_1
public import Vercel_Contracts_4
import Vercel_Contracts_7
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
        assignments: VercelContracts4.V1.Organizations.Dsync.Groups.Request.Replace.Assignments,
        teamId: String? = nil,
        slug: String? = nil,
        overrideLockout: Bool? = nil,
        ifMatch: String? = nil,
        ifNoneMatch: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.OrganizationDirectorySyncGroup {
        try await self.contract.v1.organizations.dsync.groups.replace(
            organizationId: self.organizationId,
            groupId: self.groupId,
            VercelContracts4.V1.Organizations.Dsync.Groups.Request.ReplaceQuery(teamId: teamId, slug: slug),
            VercelContracts4.V1.Organizations.Dsync.Groups.Request.ReplaceHeaders(ifMatch: ifMatch, ifNoneMatch: ifNoneMatch),
            VercelContracts4.V1.Organizations.Dsync.Groups.Request.Replace(assignments: assignments, overrideLockout: overrideLockout)
        )
    }

    public func delete(overrideLockout: Bool? = nil, teamId: String? = nil, slug: String? = nil, ifMatch: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.organizations.dsync.groups.delete(
            organizationId: self.organizationId,
            groupId: self.groupId,
            VercelContracts4.V1.Organizations.Dsync.Groups.Request.DeleteQuery(overrideLockout: overrideLockout, teamId: teamId, slug: slug),
            VercelContracts4.V1.Organizations.Dsync.Groups.Request.DeleteHeaders(ifMatch: ifMatch)
        )
    }
}
