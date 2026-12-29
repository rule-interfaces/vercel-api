import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitProviderOptions: Hashable, Sendable, JSON.Coded {
        @Named("createDeployments")
        public var createDeployments: Vercel.GitProviderOptions.CreateDeployments
        @Named("consolidatedGitCommitStatus")
        public var consolidatedGitCommitStatus: Vercel.GitProviderOptions.ConsolidatedGitCommitStatus?
        @Named("disableRepositoryDispatchEvents")
        public var disableRepositoryDispatchEvents: Bool?
        @Named("gitCommitStatus")
        public var gitCommitStatus: Bool?
        @Named("requireVerifiedCommits")
        public var requireVerifiedCommits: Bool?

        public init(
            createDeployments: Vercel.GitProviderOptions.CreateDeployments,
            consolidatedGitCommitStatus: Vercel.GitProviderOptions.ConsolidatedGitCommitStatus? = nil,
            disableRepositoryDispatchEvents: Bool? = nil,
            gitCommitStatus: Bool? = nil,
            requireVerifiedCommits: Bool? = nil
        ) {
            self.createDeployments = createDeployments
            self.consolidatedGitCommitStatus = consolidatedGitCommitStatus
            self.disableRepositoryDispatchEvents = disableRepositoryDispatchEvents
            self.gitCommitStatus = gitCommitStatus
            self.requireVerifiedCommits = requireVerifiedCommits
        }
    }
}

extension Vercel.GitProviderOptions.CreateDeployments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension Vercel.GitProviderOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConsolidatedGitCommitStatus: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        @Named("propagateFailures")
        public var propagateFailures: Bool

        public init(enabled: Bool, propagateFailures: Bool) {
            self.enabled = enabled
            self.propagateFailures = propagateFailures
        }
    }
}

extension Vercel.GitProviderOptions {
    public enum CreateDeployments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}
