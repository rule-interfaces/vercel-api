public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Integrations: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var integrations: Vercel.Path.V1.Integrations { .init(contract: contract) }
}
