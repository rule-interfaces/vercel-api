import Vercel_Contracts_20
public import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Microfrontends.GroupStep {
    public struct Projects: Sendable {
        package let contract: VercelContracts.API
        package let groupId: String
    }
}

extension Vercel.Path.V1.Microfrontends.GroupStep {
    public var projects: Vercel.Path.V1.Microfrontends.GroupStep.Projects { .init(contract: contract, groupId: groupId) }
}

extension Vercel.Path.V1.Microfrontends.GroupStep.Projects {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List {
        try await self.contract.v1.microfrontends.groups.projects.list(groupId: self.groupId, VercelContracts7.V1.Microfrontends.Groups.Projects.Request.ListQuery(teamId: teamId, slug: slug))
    }
}
