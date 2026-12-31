public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types_1

extension Vercel.Path.V1.Microfrontends {
    public struct Group: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Microfrontends {
    public var group: Vercel.Path.V1.Microfrontends.Group { .init(contract: contract) }
}

extension Vercel.Path.V1.Microfrontends.Group {
    public func create(
        groupName: String,
        defaultApp: Vercel.DefaultApp,
        otherApplications: [Vercel.DefaultApp],
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Microfrontends.Group.Reply.Create {
        try await self.contract.v1.microfrontends.group.create(
            VercelContracts4.V1.Microfrontends.Group.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts4.V1.Microfrontends.Group.Request.Create(groupName: groupName, defaultApp: defaultApp, otherApplications: otherApplications)
        )
    }
}
