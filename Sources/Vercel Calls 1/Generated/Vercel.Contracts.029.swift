import Vercel_Contracts_20
import Vercel_Contracts_4
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1.Connect {
    public struct Connector: Sendable {
        package let contract: VercelContracts.API
        package let connector: String
    }
}

extension Vercel.Path.V1.Connect {
    public func connector(_ connector: String) -> Vercel.Path.V1.Connect.Connector { .init(contract: contract, connector: connector) }
}

extension Vercel.Path.V1.Connect.Connector {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.ConnectConnector {
        try await self.contract.v1.connect.connectors.get(connector: self.connector, VercelContracts4.V1.Connect.Connectors.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.connect.connectors.delete(connector: self.connector, VercelContracts4.V1.Connect.Connectors.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}
