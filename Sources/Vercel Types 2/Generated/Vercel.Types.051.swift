public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectFilter: Hashable, Sendable, JSON.Coded {
        public var git: Vercel.ProjectFilter.Git?

        public init(git: Vercel.ProjectFilter.Git? = nil) {
            self.git = git
        }
    }
}

extension Vercel.ProjectFilter.Git.Providers.List {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bitbucket": .bitbucket
            case "github": .github
            case "gitlab": .gitlab
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bitbucket: "bitbucket"
        case .github: "github"
        case .gitlab: "gitlab"
        case .other(let value): value
        }
    }
}

extension Vercel.ProjectFilter.Git.Providers {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("*")].contains(json) { return .empty(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Vercel.ProjectFilter.Git.Providers.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Vercel.ProjectFilter.Git.Providers.List.coder).json(value)
                case .empty(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.ProjectFilter.Git.Providers {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case gitlab
        case other(String)
    }
}

extension Vercel.ProjectFilter.Git {
    public enum Providers: Hashable, Sendable, JSON.Coded {
        indirect case list([Vercel.ProjectFilter.Git.Providers.List])
        indirect case empty(String)
        case other(JSON)
    }
}

extension Vercel.ProjectFilter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Git: Hashable, Sendable, JSON.Coded {
        public var providers: Vercel.ProjectFilter.Git.Providers
        public var owners: [String]?
        public var repos: [String]?

        public init(providers: Vercel.ProjectFilter.Git.Providers, owners: [String]? = nil, repos: [String]? = nil) {
            self.providers = providers
            self.owners = owners
            self.repos = repos
        }
    }
}
