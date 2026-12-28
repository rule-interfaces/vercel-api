import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1.Networking.Network.Privatelink {
    public struct Endpoints: Sendable {
        package let contract: VercelContracts.API
        package let networkId: String
    }
}

extension Vercel.Path.V1.Networking.Network.Privatelink {
    public var endpoints: Vercel.Path.V1.Networking.Network.Privatelink.Endpoints { .init(contract: contract, networkId: networkId) }
}

extension Vercel.Path.V1.Networking.Network.Privatelink.Endpoints {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> [Vercel.PrivateLinkNetworkEndpoint] {
        try await self.contract.v1.networking.networks.privatelink.endpoints.list(
            networkId: self.networkId,
            VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request.ListQuery(teamId: teamId, slug: slug)
        )
    }

    public func create(
        _ query: VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request.CreateQuery,
        _ request: VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request.Create
    ) async throws(Vercel.Failure) -> Vercel.PrivateLinkNetworkEndpoint {
        try await self.contract.v1.networking.networks.privatelink.endpoints.create(networkId: self.networkId, query, request)
    }
}
