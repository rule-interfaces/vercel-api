import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1.Networking.Network.Privatelink {
    public struct Endpoint: Sendable {
        package let contract: VercelContracts.API
        package let networkId: String
        package let endpointId: String
    }
}

extension Vercel.Path.V1.Networking.Network.Privatelink {
    public func endpoint(_ endpointId: String) -> Vercel.Path.V1.Networking.Network.Privatelink.Endpoint { .init(contract: contract, networkId: networkId, endpointId: endpointId) }
}

extension Vercel.Path.V1.Networking.Network.Privatelink.Endpoint {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.PrivateLinkNetworkEndpoint {
        try await self.contract.v1.networking.networks.privatelink.endpoints.get(
            networkId: self.networkId,
            endpointId: self.endpointId,
            VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request.GetQuery(teamId: teamId, slug: slug)
        )
    }

    public func update(
        _ query: VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request.UpdateQuery,
        _ request: VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request.Update
    ) async throws(Vercel.Failure) -> Vercel.PrivateLinkNetworkEndpoint {
        try await self.contract.v1.networking.networks.privatelink.endpoints.update(networkId: self.networkId, endpointId: self.endpointId, query, request)
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.networking.networks.privatelink.endpoints.delete(
            networkId: self.networkId,
            endpointId: self.endpointId,
            VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Request.DeleteQuery(teamId: teamId, slug: slug)
        )
    }
}
