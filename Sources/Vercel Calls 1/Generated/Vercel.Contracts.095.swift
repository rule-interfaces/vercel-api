public import Vercel_Types

extension Vercel.Path.V1.Integrations {
    public struct Installations: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Integrations {
    public var installations: Vercel.Path.V1.Integrations.Installations { .init(contract: contract) }
}
