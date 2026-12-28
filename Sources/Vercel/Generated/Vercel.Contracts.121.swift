public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.V2.Connect {
    public struct Connector: Sendable {
        package let contract: VercelContracts.API
        package let connector: String
    }
}

extension Vercel.Path.V2.Connect {
    public func connector(_ connector: String) -> Vercel.Path.V2.Connect.Connector { .init(contract: contract, connector: connector) }
}

extension Vercel.Path.V2.Connect.Connector {
    public func update(
        _ query: VercelContracts9.V2.Connect.Connectors.Request.UpdateQuery,
        _ request: VercelContracts9.V2.Connect.Connectors.Request.Update
    ) async throws(Vercel.Failure) -> Vercel.ConnectConnectorUpdateResult {
        try await self.contract.v2.connect.connectors.update(connector: self.connector, query, request)
    }
}
