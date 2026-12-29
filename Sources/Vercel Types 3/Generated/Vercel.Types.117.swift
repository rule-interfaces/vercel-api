public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentSources: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var environments: [Vercel.Environments2]
        public var sources: [Vercel.DeploymentSources.Sources]

        public init(enabled: Bool, environments: [Vercel.Environments2], sources: [Vercel.DeploymentSources.Sources]) {
            self.enabled = enabled
            self.environments = environments
            self.sources = sources
        }
    }
}

extension Vercel.DeploymentSources.Sources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cli": .cli
            case "deploy-hook": .deployHook
            case "git": .git
            case "integration": .integration
            case "rest-api": .restApi
            case "v0": .v0
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cli: "cli"
        case .deployHook: "deploy-hook"
        case .git: "git"
        case .integration: "integration"
        case .restApi: "rest-api"
        case .v0: "v0"
        case .other(let value): value
        }
    }
}

extension Vercel.DeploymentSources {
    public enum Sources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cli
        case deployHook
        case git
        case integration
        case restApi
        case v0
        case other(String)
    }
}
