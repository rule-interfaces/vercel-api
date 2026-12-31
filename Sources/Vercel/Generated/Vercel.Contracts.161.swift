public import Vercel_Calls_1

extension Vercel.Path.V2.Project {
    public struct FeatureFlags: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V2.Project {
    public var featureFlags: Vercel.Path.V2.Project.FeatureFlags { .init(contract: contract, idOrName: idOrName) }
}
