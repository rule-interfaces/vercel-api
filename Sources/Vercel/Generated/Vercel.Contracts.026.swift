import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_3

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
        try await self.contract.v1.connect.connectors.managed.eject.create(connector: self.connector, VercelContracts1.V1.Connect.Connectors.Managed.Eject.Request.CreateQuery(slug: slug))
    }
}
