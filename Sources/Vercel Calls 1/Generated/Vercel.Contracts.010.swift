public import Vercel_Types

extension Vercel.Path.V1.Observability.Manage {
    public struct Configuration: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Observability.Manage {
    public var configuration: Vercel.Path.V1.Observability.Manage.Configuration { .init(contract: contract) }
}
