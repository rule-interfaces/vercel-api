import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1.Connect {
    public struct Network: Sendable {
        package let contract: VercelContracts.API
        package let networkId: String
    }
}

extension Vercel.Path.V1.Connect {
    public func network(_ networkId: String) -> Vercel.Path.V1.Connect.Network { .init(contract: contract, networkId: networkId) }
}

extension Vercel.Path.V1.Connect.Network {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Network {
        try await self.contract.v1.connect.networks.get(networkId: self.networkId, VercelContracts4.V1.Connect.Networks.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func update(
        _ query: VercelContracts4.V1.Connect.Networks.Request.UpdateQuery,
        _ request: VercelContracts4.V1.Connect.Networks.Request.Update
    ) async throws(Vercel.Failure) -> Vercel.Network {
        try await self.contract.v1.connect.networks.update(networkId: self.networkId, query, request)
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.connect.networks.delete(networkId: self.networkId, VercelContracts4.V1.Connect.Networks.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}
