public import Vercel_Calls_1

extension Vercel.Path.V3 {
    public struct Deployments: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V3 {
    public var deployments: Vercel.Path.V3.Deployments { .init(contract: contract) }
}
