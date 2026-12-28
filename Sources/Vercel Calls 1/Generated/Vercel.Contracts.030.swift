import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1.Connect.Connector {
    public struct TriggerDestinations: Sendable {
        package let contract: VercelContracts.API
        package let connector: String
    }
}

extension Vercel.Path.V1.Connect.Connector {
    public var triggerDestinations: Vercel.Path.V1.Connect.Connector.TriggerDestinations { .init(contract: contract, connector: connector) }
}

extension Vercel.Path.V1.Connect.Connector.TriggerDestinations {
    public func update(
        _ query: VercelContracts4.V1.Connect.Connectors.TriggerDestinations.Request.UpdateQuery,
        _ request: VercelContracts4.V1.Connect.Connectors.TriggerDestinations.Request.Update
    ) async throws(Vercel.Failure) -> Vercel.ConnectConnector {
        try await self.contract.v1.connect.connectors.triggerDestinations.update(connector: self.connector, query, request)
    }
}
