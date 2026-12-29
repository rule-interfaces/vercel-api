public import Vercel_Types

extension Vercel.Path.V1.Connect.Connector {
    public struct Managed: Sendable {
        package let contract: VercelContracts.API
        package let connector: String
    }
}

extension Vercel.Path.V1.Connect.Connector {
    public var managed: Vercel.Path.V1.Connect.Connector.Managed { .init(contract: contract, connector: connector) }
}
