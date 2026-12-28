public import Vercel_Calls_1

extension Vercel.Path.V2 {
    public struct Deployments: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2 {
    public var deployments: Vercel.Path.V2.Deployments { .init(contract: contract) }
}
