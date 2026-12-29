public import Vercel_Types

extension Vercel.Path.V1.Networking {
    public struct Networks: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Networking {
    public var networks: Vercel.Path.V1.Networking.Networks { .init(contract: contract) }
}

extension Vercel.Path.V1.Networking {
    public struct Network: Sendable {
        package let contract: VercelContracts.API
        package let networkId: String
    }
}

extension Vercel.Path.V1.Networking {
    public func network(_ networkId: String) -> Vercel.Path.V1.Networking.Network { .init(contract: contract, networkId: networkId) }
}
