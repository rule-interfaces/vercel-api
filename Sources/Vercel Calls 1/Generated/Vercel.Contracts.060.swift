public import Vercel_Types

extension Vercel.Path.V1.Registrar {
    public struct Tlds: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Registrar {
    public var tlds: Vercel.Path.V1.Registrar.Tlds { .init(contract: contract) }
}
