public import Vercel_Types

extension Vercel.Path.V1.Registrar {
    public struct Domains: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Registrar {
    public var domains: Vercel.Path.V1.Registrar.Domains { .init(contract: contract) }
}
