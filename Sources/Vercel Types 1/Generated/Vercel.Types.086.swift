import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Checks: Hashable, Sendable, JSON.Coded {
        @Named("deployment-alias")
        public var deploymentAlias: Vercel.Checks.DeploymentAlias

        public init(deploymentAlias: Vercel.Checks.DeploymentAlias) {
            self.deploymentAlias = deploymentAlias
        }
    }
}

extension Vercel.Checks.DeploymentAlias.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "pending": .pending
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .pending: "pending"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension Vercel.Checks.DeploymentAlias {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case pending
        case succeeded
        case other(String)
    }
}

extension Vercel.Checks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentAlias: Hashable, Sendable, JSON.Coded {
        @Named("startedAt")
        public var startedAt: Double
        public var state: Vercel.Checks.DeploymentAlias.State
        @Named("completedAt")
        public var completedAt: Double?

        public init(startedAt: Double, state: Vercel.Checks.DeploymentAlias.State, completedAt: Double? = nil) {
            self.startedAt = startedAt
            self.state = state
            self.completedAt = completedAt
        }
    }
}
