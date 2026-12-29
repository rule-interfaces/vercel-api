public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Registrar: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var registrar: Vercel.Path.V1.Registrar { .init(contract: contract) }
}

extension Vercel.Path.V1.Registrar {
    public struct Domains: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Registrar {
    public var domains: Vercel.Path.V1.Registrar.Domains { .init(contract: contract) }
}
