public import Vercel_Types

extension Vercel.Path.V1.Networking.Network {
    public struct Privatelink: Sendable {
        package let contract: VercelContracts.API
        package let networkId: String
    }
}

extension Vercel.Path.V1.Networking.Network {
    public var privatelink: Vercel.Path.V1.Networking.Network.Privatelink { .init(contract: contract, networkId: networkId) }
}
