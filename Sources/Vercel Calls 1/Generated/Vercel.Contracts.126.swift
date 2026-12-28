import Vercel_Contracts_20
public import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Microfrontends {
    public struct Groups: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Microfrontends {
    public var groups: Vercel.Path.V1.Microfrontends.Groups { .init(contract: contract) }
}

extension Vercel.Path.V1.Microfrontends.Groups {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts7.V1.Microfrontends.Groups.Reply.List {
        try await self.contract.v1.microfrontends.groups.list(VercelContracts7.V1.Microfrontends.Groups.Request.ListQuery(teamId: teamId, slug: slug))
    }
}
