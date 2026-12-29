public import Vercel_Types

extension Vercel.Path.V1.Connect.Connector {
    public struct Projects: Sendable {
        package let contract: VercelContracts.API
        package let connector: String
    }
}

extension Vercel.Path.V1.Connect.Connector {
    public var projects: Vercel.Path.V1.Connect.Connector.Projects { .init(contract: contract, connector: connector) }
}
