public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1.Organization {
    public struct Teams: Sendable {
        package let contract: VercelContracts.API
        package let organizationId: String
    }
}

extension Vercel.Path.V1.Organization {
    public var teams: Vercel.Path.V1.Organization.Teams { .init(contract: contract, organizationId: organizationId) }
}

extension Vercel.Path.V1.Organization.Teams {
    public func list(
        cursor: String? = nil,
        billingPlan: VercelContracts8.V1.Organizations.Teams.Request.ListQuery.BillingPlan? = nil,
        includeMemberCount: Bool? = nil,
        includeAuthenticationStatus: Bool? = nil
    ) async throws(Vercel.Failure) -> VercelContracts8.V1.Organizations.Teams.Reply.List {
        try await self.contract.v1.organizations.teams.list(
            organizationId: self.organizationId,
            VercelContracts8.V1.Organizations.Teams.Request.ListQuery(
                cursor: cursor,
                billingPlan: billingPlan,
                includeMemberCount: includeMemberCount,
                includeAuthenticationStatus: includeAuthenticationStatus
            )
        )
    }

    public func create(
        mode: VercelContracts8.V1.Organizations.Teams.Request.Create.Mode,
        teamId: String? = nil,
        slug: String? = nil,
        name: String? = nil,
        billingPlan: VercelContracts8.V1.Organizations.Teams.Request.Create.BillingPlan? = nil
    ) async throws(Vercel.Failure) -> Vercel.OrganizationTeam {
        try await self.contract.v1.organizations.teams.create(
            organizationId: self.organizationId,
            VercelContracts8.V1.Organizations.Teams.Request.Create(mode: mode, teamId: teamId, slug: slug, name: name, billingPlan: billingPlan)
        )
    }
}
