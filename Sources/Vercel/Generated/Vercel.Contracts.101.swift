public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Microfrontends: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var microfrontends: Vercel.Path.V1.Microfrontends { .init(contract: contract) }
}

extension Vercel.Path.V1.Microfrontends {
    public struct Groups: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Microfrontends {
    public var groups: Vercel.Path.V1.Microfrontends.Groups { .init(contract: contract) }
}

extension Vercel.Path.V1.Microfrontends.Groups {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts4.V1.Microfrontends.Groups.Reply.List {
        try await self.contract.v1.microfrontends.groups.list(VercelContracts4.V1.Microfrontends.Groups.Request.ListQuery(teamId: teamId, slug: slug))
    }
}
