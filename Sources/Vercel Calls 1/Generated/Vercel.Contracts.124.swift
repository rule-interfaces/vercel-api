public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Microfrontends: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var microfrontends: Vercel.Path.V1.Microfrontends { .init(contract: contract) }
}
