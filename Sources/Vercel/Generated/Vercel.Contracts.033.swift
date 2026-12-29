public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Networking: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var networking: Vercel.Path.V1.Networking { .init(contract: contract) }
}

extension Vercel.Path.V1.Networking {
    public struct Privatelink: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Networking {
    public var privatelink: Vercel.Path.V1.Networking.Privatelink { .init(contract: contract) }
}
