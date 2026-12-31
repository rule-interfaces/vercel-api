import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_3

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
        try await self.contract.v1.connect.networks.get(networkId: self.networkId, VercelContracts1.V1.Connect.Networks.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func update(name: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Network {
        try await self.contract.v1.connect.networks.update(
            networkId: self.networkId,
            VercelContracts1.V1.Connect.Networks.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts1.V1.Connect.Networks.Request.Update(name: name)
        )
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.connect.networks.delete(networkId: self.networkId, VercelContracts1.V1.Connect.Networks.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}
