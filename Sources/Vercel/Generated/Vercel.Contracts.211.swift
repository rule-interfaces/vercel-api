public import Vercel_Types

extension Vercel.Path.V1.Project {
    public struct FeatureFlags: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project {
    public var featureFlags: Vercel.Path.V1.Project.FeatureFlags { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.FeatureFlags {
    public struct Overrides: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project.FeatureFlags {
    public var overrides: Vercel.Path.V1.Project.FeatureFlags.Overrides { .init(contract: contract, idOrName: idOrName) }
}
