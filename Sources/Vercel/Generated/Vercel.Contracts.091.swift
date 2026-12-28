public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_8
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
        _ query: VercelContracts8.V1.Organizations.Teams.Dsync.Request.ReplaceQuery,
        _ request: VercelContracts8.V1.Organizations.Teams.Dsync.Request.Replace
    ) async throws(Vercel.Failure) -> VercelContracts8.V1.Organizations.Teams.Dsync.Reply.Replace {
        try await self.contract.v1.organizations.teams.dsync.replace(organizationId: self.organizationId, targetTeamId: self.targetTeamId, query, request)
    }
}
