public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitSources: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var environments: [Vercel.Environments2]
        public var sources: [Vercel.GitSources.Sources]

        public init(enabled: Bool, environments: [Vercel.Environments2], sources: [Vercel.GitSources.Sources]) {
            self.enabled = enabled
            self.environments = environments
            self.sources = sources
        }
    }
}

extension Vercel.GitSources.Sources.Org.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bitbucket": .bitbucket
            case "github": .github
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bitbucket: "bitbucket"
        case .github: "github"
        case .other(let value): value
        }
    }
}

extension Vercel.GitSources.Sources.Org {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case other(String)
    }
}

extension Vercel.GitSources.Sources.Gitlab.Provider {
    public var description: String { rawValue }
}

extension Vercel.GitSources.Sources.Gitlab {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab
    }
}

extension Vercel.GitSources.Sources {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("gitlab") { return .gitlab(try Vercel.GitSources.Sources.Gitlab.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["org", "provider"]) { return .org(try Vercel.GitSources.Sources.Org.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .org(let value): try Vercel.GitSources.Sources.Org.coder.json(value)
                case .gitlab(let value): try Vercel.GitSources.Sources.Gitlab.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.GitSources.Sources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Org: Hashable, Sendable, JSON.Coded {
        public var org: String
        public var provider: Vercel.GitSources.Sources.Org.Provider
        public var repo: String?

        public init(org: String, provider: Vercel.GitSources.Sources.Org.Provider, repo: String? = nil) {
            self.org = org
            self.provider = provider
            self.repo = repo
        }
    }
}

extension Vercel.GitSources.Sources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab: Hashable, Sendable, JSON.Coded {
        public var namespace: String
        public let provider: Vercel.GitSources.Sources.Gitlab.Provider
        public var project: String?

        public init(namespace: String, project: String? = nil) {
            self.namespace = namespace
            self.project = project
            self.provider = .gitlab
        }

        private init(namespace: String, provider: Vercel.GitSources.Sources.Gitlab.Provider, project: String?) {
            self.namespace = namespace
            self.provider = provider
            self.project = project
        }
    }
}

extension Vercel.GitSources {
    public enum Sources: Hashable, Sendable, JSON.Coded {
        indirect case org(Vercel.GitSources.Sources.Org)
        indirect case gitlab(Vercel.GitSources.Sources.Gitlab)
        case other(JSON)
    }
}
