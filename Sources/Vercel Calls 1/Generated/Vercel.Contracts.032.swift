import Vercel_Contracts_20
import Vercel_Contracts_4
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1.Connect.Connector.Managed {
    public struct Eject: Sendable {
        package let contract: VercelContracts.API
        package let connector: String
    }
}

extension Vercel.Path.V1.Connect.Connector.Managed {
    public var eject: Vercel.Path.V1.Connect.Connector.Managed.Eject { .init(contract: contract, connector: connector) }
}

extension Vercel.Path.V1.Connect.Connector.Managed.Eject {
    public func create(slug: String? = nil) async throws(Vercel.Failure) -> Vercel.ConnectConnector {
        try await self.contract.v1.connect.connectors.managed.eject.create(connector: self.connector, VercelContracts4.V1.Connect.Connectors.Managed.Eject.Request.CreateQuery(slug: slug))
    }
}
