public import Vercel_Types

extension Vercel.Path.V2 {
    public struct Deployments: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2 {
    public var deployments: Vercel.Path.V2.Deployments { .init(contract: contract) }
}

extension Vercel.Path.V2 {
    public struct Connect: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2 {
    public var connect: Vercel.Path.V2.Connect { .init(contract: contract) }
}
