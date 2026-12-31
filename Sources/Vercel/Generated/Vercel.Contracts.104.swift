public import Vercel_Calls_1

extension Vercel.Path.V8 {
    public struct Deployments: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V8 {
    public var deployments: Vercel.Path.V8.Deployments { .init(contract: contract) }
}
