public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types

extension Vercel.Path.V1.Organization {
    public struct Team: Sendable {
        package let contract: VercelContracts.API
        package let organizationId: String
        package let targetTeamId: String
    }
}

extension Vercel.Path.V1.Organization {
    public func team(_ targetTeamId: String) -> Vercel.Path.V1.Organization.Team { .init(contract: contract, organizationId: organizationId, targetTeamId: targetTeamId) }
}

extension Vercel.Path.V1.Organization.Team {
    public func delete() async throws(Vercel.Failure) -> VercelContracts8.V1.Organizations.Teams.Reply.Delete {
        try await self.contract.v1.organizations.teams.delete(organizationId: self.organizationId, targetTeamId: self.targetTeamId)
    }
}
