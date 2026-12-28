import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1.Networking.Privatelink {
    public struct Endpoints: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Networking.Privatelink {
    public var endpoints: Vercel.Path.V1.Networking.Privatelink.Endpoints { .init(contract: contract) }
}

extension Vercel.Path.V1.Networking.Privatelink.Endpoints {
    public func list(projectId: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> [Vercel.PrivateLinkEndpoint] {
        try await self.contract.v1.networking.privatelink.endpoints.list(VercelContracts4.V1.Networking.Privatelink.Endpoints.Request.ListQuery(projectId: projectId, teamId: teamId, slug: slug))
    }

    public func create(
        _ query: VercelContracts4.V1.Networking.Privatelink.Endpoints.Request.CreateQuery,
        _ request: VercelContracts4.V1.Networking.Privatelink.Endpoints.Request.Create
    ) async throws(Vercel.Failure) -> Vercel.PrivateLinkEndpoint {
        try await self.contract.v1.networking.privatelink.endpoints.create(query, request)
    }
}
