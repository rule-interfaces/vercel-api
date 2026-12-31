public import Vercel_Calls_1

extension Vercel.Path.V12 {
    public struct Deployments: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V12 {
    public var deployments: Vercel.Path.V12.Deployments { .init(contract: contract) }
}
