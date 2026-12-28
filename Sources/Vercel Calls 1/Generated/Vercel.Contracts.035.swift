public import Vercel_Types

extension Vercel.Path.V1.Connect.Connector.Project {
    public struct Environments: Sendable {
        package let contract: VercelContracts.API
        package let connector: String
        package let projectId: String
    }
}

extension Vercel.Path.V1.Connect.Connector.Project {
    public var environments: Vercel.Path.V1.Connect.Connector.Project.Environments { .init(contract: contract, connector: connector, projectId: projectId) }
}
