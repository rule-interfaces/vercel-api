import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_1

extension VercelContracts3.V1.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Request: Request.Interface, Sendable {
        public protocol Interface {
            func create(teamId: String, _ request: VercelContracts3.V1.Teams.Request.Request.Create) async throws(Vercel.Failure) -> VercelContracts3.V1.Teams.Request.Reply.Create
            func get(teamId: String, userId: String) async throws(Vercel.Failure) -> VercelContracts3.V1.Teams.Request.Reply.Get
        }
    }
}

extension VercelContracts3.V1.Teams.Request: HTTP.Interface {}

extension VercelContracts3.V1.Teams.Request.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/teams"
        \.teamId
        "request"
        HTTP.Body.json(VercelContracts3.V1.Teams.Request.Request.Create.self)
    }
}

extension VercelContracts3.V1.Teams.Request.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/teams"
        \.teamId
        "request"
        \.userId
    }
}

extension VercelContracts3.V1.Teams.Request {
    public enum Request {}
}

extension VercelContracts3.V1.Teams.Request.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("joinedFrom")
        public var joinedFrom: VercelContracts3.V1.Teams.Request.Request.Create.JoinedFrom

        public init(joinedFrom: VercelContracts3.V1.Teams.Request.Request.Create.JoinedFrom) {
            self.joinedFrom = joinedFrom
        }
    }
}

extension VercelContracts3.V1.Teams.Request {
    public enum Reply {}
}

extension VercelContracts3.V1.Teams.Request.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var confirmed: Bool
        @Named("teamName")
        public var teamName: String
        @Named("teamSlug")
        public var teamSlug: String
        @Named("accessRequestedAt")
        public var accessRequestedAt: Double?
        public var bitbucket: Vercel.Bitbucket2?
        public var github: Vercel.Bitbucket2?
        public var gitlab: Vercel.Bitbucket2?
        @Named("joinedFrom")
        public var joinedFrom: Vercel.JoinedFrom?

        public init(
            confirmed: Bool,
            teamName: String,
            teamSlug: String,
            accessRequestedAt: Double? = nil,
            bitbucket: Vercel.Bitbucket2? = nil,
            github: Vercel.Bitbucket2? = nil,
            gitlab: Vercel.Bitbucket2? = nil,
            joinedFrom: Vercel.JoinedFrom? = nil
        ) {
            self.confirmed = confirmed
            self.teamName = teamName
            self.teamSlug = teamSlug
            self.accessRequestedAt = accessRequestedAt
            self.bitbucket = bitbucket
            self.github = github
            self.gitlab = gitlab
            self.joinedFrom = joinedFrom
        }
    }
}

extension VercelContracts3.V1.Teams.Request.Reply {
    @Coded(keys: .snake)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("accessRequestedAt")
        public var accessRequestedAt: Double
        public var confirmed: Bool
        @Named("joinedFrom")
        public var joinedFrom: Vercel.JoinedFrom
        @Named("teamName")
        public var teamName: String
        @Named("teamSlug")
        public var teamSlug: String
        public var bitbucket: Vercel.Bitbucket2?
        public var github: Vercel.Bitbucket2?
        public var gitlab: Vercel.Bitbucket2?

        public init(
            accessRequestedAt: Double,
            confirmed: Bool,
            joinedFrom: Vercel.JoinedFrom,
            teamName: String,
            teamSlug: String,
            bitbucket: Vercel.Bitbucket2? = nil,
            github: Vercel.Bitbucket2? = nil,
            gitlab: Vercel.Bitbucket2? = nil
        ) {
            self.accessRequestedAt = accessRequestedAt
            self.confirmed = confirmed
            self.joinedFrom = joinedFrom
            self.teamName = teamName
            self.teamSlug = teamSlug
            self.bitbucket = bitbucket
            self.github = github
            self.gitlab = gitlab
        }
    }
}

extension VercelContracts3.V1.Teams.Request.Request.Create.JoinedFrom.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "import": .`import`
            case "teams": .teams
            case "github": .github
            case "gitlab": .gitlab
            case "bitbucket": .bitbucket
            case "feedback": .feedback
            case "organization-teams": .organizationTeams
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`import`: "import"
        case .teams: "teams"
        case .github: "github"
        case .gitlab: "gitlab"
        case .bitbucket: "bitbucket"
        case .feedback: "feedback"
        case .organizationTeams: "organization-teams"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Teams.Request.Request.Create.JoinedFrom.GitUserId {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Teams.Request.Request.Create.JoinedFrom {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `import`
        case teams
        case github
        case gitlab
        case bitbucket
        case feedback
        case organizationTeams
        case other(String)
    }
}

extension VercelContracts3.V1.Teams.Request.Request.Create.JoinedFrom {
    public enum GitUserId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Teams.Request.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JoinedFrom: Hashable, Sendable, JSON.Coded {
        public var origin: VercelContracts3.V1.Teams.Request.Request.Create.JoinedFrom.Origin
        @Named("commitId")
        public var commitId: String?
        @Named("repoId")
        public var repoId: String?
        @Named("repoPath")
        public var repoPath: String?
        @Named("gitUserId")
        public var gitUserId: VercelContracts3.V1.Teams.Request.Request.Create.JoinedFrom.GitUserId?
        @Named("gitUserLogin")
        public var gitUserLogin: String?

        public init(
            origin: VercelContracts3.V1.Teams.Request.Request.Create.JoinedFrom.Origin,
            commitId: String? = nil,
            repoId: String? = nil,
            repoPath: String? = nil,
            gitUserId: VercelContracts3.V1.Teams.Request.Request.Create.JoinedFrom.GitUserId? = nil,
            gitUserLogin: String? = nil
        ) {
            self.origin = origin
            self.commitId = commitId
            self.repoId = repoId
            self.repoPath = repoPath
            self.gitUserId = gitUserId
            self.gitUserLogin = gitUserLogin
        }
    }
}
