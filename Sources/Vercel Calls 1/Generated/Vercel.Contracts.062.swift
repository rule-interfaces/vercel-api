public import Vercel_Types

extension Vercel.Path.V1.Registrar {
    public struct Orders: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Registrar {
    public var orders: Vercel.Path.V1.Registrar.Orders { .init(contract: contract) }
}
