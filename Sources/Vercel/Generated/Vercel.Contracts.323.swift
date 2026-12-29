public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Organization.Team {
    public struct Dsync: Sendable {
        package let contract: VercelContracts.API
        package let organizationId: String
        package let targetTeamId: String
    }
}

extension Vercel.Path.V1.Organization.Team {
    public var dsync: Vercel.Path.V1.Organization.Team.Dsync { .init(contract: contract, organizationId: organizationId, targetTeamId: targetTeamId) }
}

extension Vercel.Path.V1.Organization.Team.Dsync {
    public func replace(
        _ query: VercelContracts4.V1.Organizations.Teams.Dsync.Request.ReplaceQuery,
        _ request: VercelContracts4.V1.Organizations.Teams.Dsync.Request.Replace
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Organizations.Teams.Dsync.Reply.Replace {
        try await self.contract.v1.organizations.teams.dsync.replace(organizationId: self.organizationId, targetTeamId: self.targetTeamId, query, request)
    }
}
