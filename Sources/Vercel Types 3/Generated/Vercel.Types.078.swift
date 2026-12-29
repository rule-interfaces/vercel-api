import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum DeploymentPolicy2: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.DeploymentPolicy2.Object)
        indirect case text(String)
        case other(JSON)
    }
}

extension Vercel.DeploymentPolicy2.Object.GitSources.List.Sources.Org.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "github": .github
            case "bitbucket": .bitbucket
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .github: "github"
        case .bitbucket: "bitbucket"
        case .other(let value): value
        }
    }
}

extension Vercel.DeploymentPolicy2.Object.GitSources.List.Sources.Org {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case github
        case bitbucket
        case other(String)
    }
}

extension Vercel.DeploymentPolicy2.Object.GitSources.List.Sources.Gitlab.Provider {
    public var description: String { rawValue }
}

extension Vercel.DeploymentPolicy2.Object.GitSources.List.Sources.Gitlab {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab
    }
}

extension Vercel.DeploymentPolicy2.Object.GitSources.List.Sources {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("gitlab") { return .gitlab(try Vercel.DeploymentPolicy2.Object.GitSources.List.Sources.Gitlab.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["provider", "org"]) { return .org(try Vercel.DeploymentPolicy2.Object.GitSources.List.Sources.Org.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .org(let value): try Vercel.DeploymentPolicy2.Object.GitSources.List.Sources.Org.coder.json(value)
                case .gitlab(let value): try Vercel.DeploymentPolicy2.Object.GitSources.List.Sources.Gitlab.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.DeploymentPolicy2.Object.GitSources.List.Sources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Org: Hashable, Sendable, JSON.Coded {
        public var provider: Vercel.DeploymentPolicy2.Object.GitSources.List.Sources.Org.Provider
        public var org: String
        public var repo: String?

        public init(provider: Vercel.DeploymentPolicy2.Object.GitSources.List.Sources.Org.Provider, org: String, repo: String? = nil) {
            self.provider = provider
            self.org = org
            self.repo = repo
        }
    }
}

extension Vercel.DeploymentPolicy2.Object.GitSources.List.Sources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab: Hashable, Sendable, JSON.Coded {
        public let provider: Vercel.DeploymentPolicy2.Object.GitSources.List.Sources.Gitlab.Provider
        public var namespace: String
        public var project: String?

        public init(namespace: String, project: String? = nil) {
            self.namespace = namespace
            self.project = project
            self.provider = .gitlab
        }

        private init(provider: Vercel.DeploymentPolicy2.Object.GitSources.List.Sources.Gitlab.Provider, namespace: String, project: String?) {
            self.provider = provider
            self.namespace = namespace
            self.project = project
        }
    }
}

extension Vercel.DeploymentPolicy2.Object.GitSources.List {
    public enum Sources: Hashable, Sendable, JSON.Coded {
        indirect case org(Vercel.DeploymentPolicy2.Object.GitSources.List.Sources.Org)
        indirect case gitlab(Vercel.DeploymentPolicy2.Object.GitSources.List.Sources.Gitlab)
        case other(JSON)
    }
}

extension Vercel.DeploymentPolicy2.Object.GitSources {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Vercel.DeploymentPolicy2.Object.GitSources.List.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Vercel.DeploymentPolicy2.Object.GitSources.List.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.DeploymentPolicy2.Object.GitSources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var environments: [Vercel.Environments3]
        public var sources: [Vercel.DeploymentPolicy2.Object.GitSources.List.Sources]

        public init(enabled: Bool, environments: [Vercel.Environments3], sources: [Vercel.DeploymentPolicy2.Object.GitSources.List.Sources]) {
            self.enabled = enabled
            self.environments = environments
            self.sources = sources
        }
    }
}

extension Vercel.DeploymentPolicy2.Object.DeploymentSources.List.Sources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "git": .git
            case "cli": .cli
            case "rest-api": .restApi
            case "deploy-hook": .deployHook
            case "integration": .integration
            case "v0": .v0
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .git: "git"
        case .cli: "cli"
        case .restApi: "rest-api"
        case .deployHook: "deploy-hook"
        case .integration: "integration"
        case .v0: "v0"
        case .other(let value): value
        }
    }
}

extension Vercel.DeploymentPolicy2.Object.DeploymentSources.List {
    public enum Sources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case git
        case cli
        case restApi
        case deployHook
        case integration
        case v0
        case other(String)
    }
}

extension Vercel.DeploymentPolicy2.Object.DeploymentSources {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Vercel.DeploymentPolicy2.Object.DeploymentSources.List.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Vercel.DeploymentPolicy2.Object.DeploymentSources.List.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.DeploymentPolicy2.Object.DeploymentSources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var environments: [Vercel.Environments3]
        public var sources: [Vercel.DeploymentPolicy2.Object.DeploymentSources.List.Sources]

        public init(enabled: Bool, environments: [Vercel.Environments3], sources: [Vercel.DeploymentPolicy2.Object.DeploymentSources.List.Sources]) {
            self.enabled = enabled
            self.environments = environments
            self.sources = sources
        }
    }
}

extension Vercel.DeploymentPolicy2.Object {
    public enum GitSources: Hashable, Sendable, JSON.Coded {
        indirect case list([Vercel.DeploymentPolicy2.Object.GitSources.List])
        indirect case text(String)
        case other(JSON)
    }
}

extension Vercel.DeploymentPolicy2.Object {
    public enum DeploymentSources: Hashable, Sendable, JSON.Coded {
        indirect case list([Vercel.DeploymentPolicy2.Object.DeploymentSources.List])
        indirect case text(String)
        case other(JSON)
    }
}

extension Vercel.DeploymentPolicy2 {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try Vercel.DeploymentPolicy2.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.DeploymentPolicy2.Object.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.DeploymentPolicy2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("gitSources")
        public var gitSources: Vercel.DeploymentPolicy2.Object.GitSources?
        @Named("deploymentSources")
        public var deploymentSources: Vercel.DeploymentPolicy2.Object.DeploymentSources?

        public init(gitSources: Vercel.DeploymentPolicy2.Object.GitSources? = nil, deploymentSources: Vercel.DeploymentPolicy2.Object.DeploymentSources? = nil) {
            self.gitSources = gitSources
            self.deploymentSources = deploymentSources
        }
    }
}
