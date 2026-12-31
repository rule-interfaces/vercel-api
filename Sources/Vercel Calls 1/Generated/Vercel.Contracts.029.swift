import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_1
public import Vercel_Types_3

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
    public func update(destinations: [Vercel.ConnectTriggerDestinationInput], teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.ConnectConnector {
        try await self.contract.v1.connect.connectors.triggerDestinations.update(
            connector: self.connector,
            VercelContracts1.V1.Connect.Connectors.TriggerDestinations.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts1.V1.Connect.Connectors.TriggerDestinations.Request.Update(destinations: destinations)
        )
    }
}
