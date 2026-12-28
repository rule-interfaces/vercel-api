public import Vercel_Calls_1

extension Vercel.Path.V6 {
    public struct Deployments: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V6 {
    public var deployments: Vercel.Path.V6.Deployments { .init(contract: contract) }
}
