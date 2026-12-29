public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Microfrontends {
    public struct Projects: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Microfrontends {
    public var projects: Vercel.Path.V1.Microfrontends.Projects { .init(contract: contract) }
}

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
        _ query: VercelContracts4.V1.Microfrontends.Group.Request.CreateQuery,
        _ request: VercelContracts4.V1.Microfrontends.Group.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Microfrontends.Group.Reply.Create {
        try await self.contract.v1.microfrontends.group.create(query, request)
    }
}
