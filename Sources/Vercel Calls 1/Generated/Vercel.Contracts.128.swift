import Vercel_Contracts_20
public import Vercel_Contracts_7
public import Vercel_Types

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
        _ query: VercelContracts7.V1.Microfrontends.Group.Request.CreateQuery,
        _ request: VercelContracts7.V1.Microfrontends.Group.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts7.V1.Microfrontends.Group.Reply.Create {
        try await self.contract.v1.microfrontends.group.create(query, request)
    }
}
