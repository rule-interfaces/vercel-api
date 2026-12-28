public import Vercel_Types

extension Vercel.Path.V1.Networking {
    public struct Networks: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Networking {
    public var networks: Vercel.Path.V1.Networking.Networks { .init(contract: contract) }
}
