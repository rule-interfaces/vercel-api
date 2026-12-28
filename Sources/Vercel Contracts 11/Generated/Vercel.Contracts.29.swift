import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_2

extension VercelContracts11.V7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts11.V7.Deployments.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts11.V7.Deployments.Reply.List
        }
    }
}

extension VercelContracts11.V7.Deployments: HTTP.Interface {}

extension VercelContracts11.V7.Deployments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v7/deployments"
        HTTP.Query.form(VercelContracts11.V7.Deployments.Request.ListQuery.self).minimum(1, "projectIds") { $0.projectIds?.count }.minimum(1, "ids") { $0.ids?.count }
    }
}

extension VercelContracts11.V7.Deployments {
    public enum Request {}
}

extension VercelContracts11.V7.Deployments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var app: String?
        public var from: Double?
        public var limit: Double?
        @Named("projectId")
        public var projectId: String?
        @Named("projectIds")
        public var projectIds: [String]?
        public var ids: [String]?
        public var target: String?
        public var to: Double?
        public var users: String?
        public var creators: String?
        public var since: Double?
        public var until: Double?
        public var state: String?
        @Named("rollbackCandidate")
        public var rollbackCandidate: Bool?
        public var branch: String?
        public var sha: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            app: String? = nil,
            from: Double? = nil,
            limit: Double? = nil,
            projectId: String? = nil,
            projectIds: [String]? = nil,
            ids: [String]? = nil,
            target: String? = nil,
            to: Double? = nil,
            users: String? = nil,
            creators: String? = nil,
            since: Double? = nil,
            until: Double? = nil,
            state: String? = nil,
            rollbackCandidate: Bool? = nil,
            branch: String? = nil,
            sha: String? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.app = app
            self.from = from
            self.limit = limit
            self.projectId = projectId
            self.projectIds = projectIds
            self.ids = ids
            self.target = target
            self.to = to
            self.users = users
            self.creators = creators
            self.since = since
            self.until = until
            self.state = state
            self.rollbackCandidate = rollbackCandidate
            self.branch = branch
            self.sha = sha
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts11.V7.Deployments {
    public enum Reply {}
}

extension VercelContracts11.V7.Deployments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var deployments: [VercelContracts11.V7.Deployments.Reply.List.Deployments]
        public var pagination: Vercel.Pagination

        public init(deployments: [VercelContracts11.V7.Deployments.Reply.List.Deployments], pagination: Vercel.Pagination) {
            self.deployments = deployments
            self.pagination = pagination
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.AliasAssigned {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.Attribution.GitUser.Id {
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

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.Attribution.GitUser {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.Attribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitMeta: Hashable, Sendable, JSON.Coded {
        public var email: String?
        @Named("isVerified")
        public var isVerified: Bool?
        public var name: String?

        public init(email: String? = nil, isVerified: Bool? = nil, name: String? = nil) {
            self.email = email
            self.isVerified = isVerified
            self.name = name
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.Attribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitUser: Hashable, Sendable, JSON.Coded {
        public var id: VercelContracts11.V7.Deployments.Reply.List.Deployments.Attribution.GitUser.Id
        public var login: String
        public var provider: String?
        public var type: String?

        public init(id: VercelContracts11.V7.Deployments.Reply.List.Deployments.Attribution.GitUser.Id, login: String, provider: String? = nil, type: String? = nil) {
            self.id = id
            self.login = login
            self.provider = provider
            self.type = type
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.Attribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelUser: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var username: String
        @Named("teamRoles")
        public var teamRoles: [String]?

        public init(id: String, username: String, teamRoles: [String]? = nil) {
            self.id = id
            self.username = username
            self.teamRoles = teamRoles
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.Checks.DeploymentAlias.State {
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

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.Checks.DeploymentAlias {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case pending
        case succeeded
        case other(String)
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.Checks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentAlias: Hashable, Sendable, JSON.Coded {
        @Named("startedAt")
        public var startedAt: Double
        public var state: VercelContracts11.V7.Deployments.Reply.List.Deployments.Checks.DeploymentAlias.State
        @Named("completedAt")
        public var completedAt: Double?

        public init(startedAt: Double, state: VercelContracts11.V7.Deployments.Reply.List.Deployments.Checks.DeploymentAlias.State, completedAt: Double? = nil) {
            self.startedAt = startedAt
            self.state = state
            self.completedAt = completedAt
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.ChecksConclusion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "failed": .failed
            case "skipped": .skipped
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .failed: "failed"
        case .skipped: "skipped"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.ChecksState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "registered": .registered
            case "running": .running
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .registered: "registered"
        case .running: "running"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.Creator.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app": .app
            case "integration": .integration
            case "project": .project
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "app"
        case .integration: "integration"
        case .project: "project"
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.Creator {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github.RepoId {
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

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github {
    public enum RepoId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github2.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost.RepoId {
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

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost {
    public enum RepoId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubCustomHost = "github-custom-host"
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost2.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubCustomHost = "github-custom-host"
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited.RepoId {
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

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited {
    public enum RepoId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubLimited = "github-limited"
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited2.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubLimited = "github-limited"
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Gitlab.ProjectId {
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

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Gitlab.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Gitlab {
    public enum ProjectId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Gitlab {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Bitbucket.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Bitbucket {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bitbucket
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Bitbucket2.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Bitbucket2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bitbucket
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.VercelValue.CommitMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Author: Hashable, Sendable, JSON.Coded {
        public var date: String
        public var email: String
        public var name: String

        public init(date: String, email: String, name: String) {
            self.date = date
            self.email = email
            self.name = name
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.VercelValue.CommitMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Committer: Hashable, Sendable, JSON.Coded {
        public var date: String
        public var email: String
        public var name: String

        public init(date: String, email: String, name: String) {
            self.date = date
            self.email = email
            self.name = name
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.VercelValue.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.VercelValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitMetadata: Hashable, Sendable, JSON.Coded {
        public var author: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.VercelValue.CommitMetadata.Author
        public var committer: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.VercelValue.CommitMetadata.Committer
        public var message: String

        public init(
            author: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.VercelValue.CommitMetadata.Author,
            committer: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.VercelValue.CommitMetadata.Committer,
            message: String
        ) {
            self.author = author
            self.committer = committer
            self.message = message
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.VercelValue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercel
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.CursorOrigin.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.CursorOrigin {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cursorOrigin = "cursor-origin"
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Entire.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Entire {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entire
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Custom.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Custom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github3.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github3 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost3.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost3 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubCustomHost = "github-custom-host"
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited3.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited3 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubLimited = "github-limited"
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Gitlab2.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Gitlab2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Bitbucket3.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Bitbucket3 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bitbucket
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Vercel2.CommitMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Author: Hashable, Sendable, JSON.Coded {
        public var date: String
        public var email: String
        public var name: String

        public init(date: String, email: String, name: String) {
            self.date = date
            self.email = email
            self.name = name
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Vercel2.CommitMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Committer: Hashable, Sendable, JSON.Coded {
        public var date: String
        public var email: String
        public var name: String

        public init(date: String, email: String, name: String) {
            self.date = date
            self.email = email
            self.name = name
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Vercel2.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Vercel2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitMetadata: Hashable, Sendable, JSON.Coded {
        public var author: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Vercel2.CommitMetadata.Author
        public var committer: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Vercel2.CommitMetadata.Committer
        public var message: String

        public init(
            author: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Vercel2.CommitMetadata.Author,
            committer: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Vercel2.CommitMetadata.Committer,
            message: String
        ) {
            self.author = author
            self.committer = committer
            self.message = message
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Vercel2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercel
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.CursorOrigin2.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.CursorOrigin2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cursorOrigin = "cursor-origin"
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Entire2.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Entire2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entire
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("cursor-origin") {
                    do throws(JSON.Error) {
                        return .cursorOrigin2(try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.CursorOrigin2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("entire") {
                    do throws(JSON.Error) {
                        return .entire2(try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Entire2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("github-custom-host") {
                    do throws(JSON.Error) {
                        return .githubCustomHost3(try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost3.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("bitbucket") {
                    do throws(JSON.Error) {
                        return .bitbucket3(try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Bitbucket3.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("vercel") {
                    do throws(JSON.Error) {
                        return .vercel2(try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Vercel2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("github-custom-host") {
                    do throws(JSON.Error) {
                        return .githubCustomHost2(try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("custom") { return .custom(try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Custom.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github") {
                    do throws(JSON.Error) {
                        return .github3(try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github3.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("github-limited") {
                    do throws(JSON.Error) {
                        return .githubLimited3(try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited3.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("gitlab") {
                    do throws(JSON.Error) {
                        return .gitlab2(try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Gitlab2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("github") {
                    do throws(JSON.Error) {
                        return .github2(try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("github-custom-host") {
                    return .githubCustomHost(try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("github-limited") {
                    do throws(JSON.Error) {
                        return .githubLimited2(try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("bitbucket") {
                    do throws(JSON.Error) {
                        return .bitbucket2(try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Bitbucket2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("vercel") { return .vercel(try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.VercelValue.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github") { return .github(try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github-limited") {
                    return .githubLimited(try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("gitlab") { return .gitlab(try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Gitlab.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("bitbucket") { return .bitbucket(try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Bitbucket.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cursor-origin") {
                    return .cursorOrigin(try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.CursorOrigin.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("entire") { return .entire(try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Entire.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .github(let value): try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github.coder.json(value)
                case .github2(let value): try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github2.coder.json(value)
                case .githubCustomHost(let value): try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost.coder.json(value)
                case .githubCustomHost2(let value): try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost2.coder.json(value)
                case .githubLimited(let value): try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited.coder.json(value)
                case .githubLimited2(let value): try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited2.coder.json(value)
                case .gitlab(let value): try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Gitlab.coder.json(value)
                case .bitbucket(let value): try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Bitbucket.coder.json(value)
                case .bitbucket2(let value): try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Bitbucket2.coder.json(value)
                case .vercel(let value): try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.VercelValue.coder.json(value)
                case .cursorOrigin(let value): try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.CursorOrigin.coder.json(value)
                case .entire(let value): try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Entire.coder.json(value)
                case .custom(let value): try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Custom.coder.json(value)
                case .github3(let value): try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github3.coder.json(value)
                case .githubCustomHost3(let value): try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost3.coder.json(value)
                case .githubLimited3(let value): try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited3.coder.json(value)
                case .gitlab2(let value): try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Gitlab2.coder.json(value)
                case .bitbucket3(let value): try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Bitbucket3.coder.json(value)
                case .vercel2(let value): try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Vercel2.coder.json(value)
                case .cursorOrigin2(let value): try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.CursorOrigin2.coder.json(value)
                case .entire2(let value): try VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Entire2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github: Hashable, Sendable, JSON.Coded {
        @Named("repoId")
        public var repoId: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github.RepoId
        public let type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github.TypeValue
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var sha: String?

        public init(repoId: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github.RepoId, prId: Double? = nil, ref: String? = nil, sha: String? = nil) {
            self.repoId = repoId
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.type = .github
        }

        private init(
            repoId: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github.RepoId,
            type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github.TypeValue,
            prId: Double?,
            ref: String?,
            sha: String?
        ) {
            self.repoId = repoId
            self.type = type
            self.prId = prId
            self.ref = ref
            self.sha = sha
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github2: Hashable, Sendable, JSON.Coded {
        public var org: String
        public var repo: String
        public let type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github2.TypeValue
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var sha: String?

        public init(org: String, repo: String, prId: Double? = nil, ref: String? = nil, sha: String? = nil) {
            self.org = org
            self.repo = repo
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.type = .github
        }

        private init(org: String, repo: String, type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github2.TypeValue, prId: Double?, ref: String?, sha: String?) {
            self.org = org
            self.repo = repo
            self.type = type
            self.prId = prId
            self.ref = ref
            self.sha = sha
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubCustomHost: Hashable, Sendable, JSON.Coded {
        public var host: String
        @Named("repoId")
        public var repoId: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost.RepoId
        public let type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost.TypeValue
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var sha: String?

        public init(host: String, repoId: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost.RepoId, prId: Double? = nil, ref: String? = nil, sha: String? = nil) {
            self.host = host
            self.repoId = repoId
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.type = .githubCustomHost
        }

        private init(
            host: String,
            repoId: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost.RepoId,
            type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost.TypeValue,
            prId: Double?,
            ref: String?,
            sha: String?
        ) {
            self.host = host
            self.repoId = repoId
            self.type = type
            self.prId = prId
            self.ref = ref
            self.sha = sha
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubCustomHost2: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var org: String
        public var repo: String
        public let type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost2.TypeValue
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var sha: String?

        public init(host: String, org: String, repo: String, prId: Double? = nil, ref: String? = nil, sha: String? = nil) {
            self.host = host
            self.org = org
            self.repo = repo
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.type = .githubCustomHost
        }

        private init(
            host: String,
            org: String,
            repo: String,
            type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost2.TypeValue,
            prId: Double?,
            ref: String?,
            sha: String?
        ) {
            self.host = host
            self.org = org
            self.repo = repo
            self.type = type
            self.prId = prId
            self.ref = ref
            self.sha = sha
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubLimited: Hashable, Sendable, JSON.Coded {
        @Named("repoId")
        public var repoId: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited.RepoId
        public let type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited.TypeValue
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var sha: String?

        public init(repoId: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited.RepoId, prId: Double? = nil, ref: String? = nil, sha: String? = nil) {
            self.repoId = repoId
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.type = .githubLimited
        }

        private init(
            repoId: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited.RepoId,
            type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited.TypeValue,
            prId: Double?,
            ref: String?,
            sha: String?
        ) {
            self.repoId = repoId
            self.type = type
            self.prId = prId
            self.ref = ref
            self.sha = sha
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubLimited2: Hashable, Sendable, JSON.Coded {
        public var org: String
        public var repo: String
        public let type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited2.TypeValue
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var sha: String?

        public init(org: String, repo: String, prId: Double? = nil, ref: String? = nil, sha: String? = nil) {
            self.org = org
            self.repo = repo
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.type = .githubLimited
        }

        private init(org: String, repo: String, type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited2.TypeValue, prId: Double?, ref: String?, sha: String?) {
            self.org = org
            self.repo = repo
            self.type = type
            self.prId = prId
            self.ref = ref
            self.sha = sha
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Gitlab.ProjectId
        public let type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Gitlab.TypeValue
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var sha: String?

        public init(projectId: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Gitlab.ProjectId, prId: Double? = nil, ref: String? = nil, sha: String? = nil) {
            self.projectId = projectId
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.type = .gitlab
        }

        private init(
            projectId: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Gitlab.ProjectId,
            type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Gitlab.TypeValue,
            prId: Double?,
            ref: String?,
            sha: String?
        ) {
            self.projectId = projectId
            self.type = type
            self.prId = prId
            self.ref = ref
            self.sha = sha
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bitbucket: Hashable, Sendable, JSON.Coded {
        @Named("repoUuid")
        public var repoUuid: String
        public let type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Bitbucket.TypeValue
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var sha: String?
        @Named("workspaceUuid")
        public var workspaceUuid: String?

        public init(repoUuid: String, prId: Double? = nil, ref: String? = nil, sha: String? = nil, workspaceUuid: String? = nil) {
            self.repoUuid = repoUuid
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.workspaceUuid = workspaceUuid
            self.type = .bitbucket
        }

        private init(repoUuid: String, type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Bitbucket.TypeValue, prId: Double?, ref: String?, sha: String?, workspaceUuid: String?) {
            self.repoUuid = repoUuid
            self.type = type
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.workspaceUuid = workspaceUuid
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bitbucket2: Hashable, Sendable, JSON.Coded {
        public var owner: String
        public var slug: String
        public let type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Bitbucket2.TypeValue
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var sha: String?

        public init(owner: String, slug: String, prId: Double? = nil, ref: String? = nil, sha: String? = nil) {
            self.owner = owner
            self.slug = slug
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.type = .bitbucket
        }

        private init(owner: String, slug: String, type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Bitbucket2.TypeValue, prId: Double?, ref: String?, sha: String?) {
            self.owner = owner
            self.slug = slug
            self.type = type
            self.prId = prId
            self.ref = ref
            self.sha = sha
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelValue: Hashable, Sendable, JSON.Coded {
        @Named("repoId")
        public var repoId: String
        public var sha: String
        public let type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.VercelValue.TypeValue
        @Named("commitMetadata")
        public var commitMetadata: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.VercelValue.CommitMetadata?
        public var org: String?
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var repo: String?
        @Named("repoPushedAt")
        public var repoPushedAt: Double?

        public init(
            repoId: String,
            sha: String,
            commitMetadata: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.VercelValue.CommitMetadata? = nil,
            org: String? = nil,
            prId: Double? = nil,
            ref: String? = nil,
            repo: String? = nil,
            repoPushedAt: Double? = nil
        ) {
            self.repoId = repoId
            self.sha = sha
            self.commitMetadata = commitMetadata
            self.org = org
            self.prId = prId
            self.ref = ref
            self.repo = repo
            self.repoPushedAt = repoPushedAt
            self.type = .vercel
        }

        private init(
            repoId: String,
            sha: String,
            type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.VercelValue.TypeValue,
            commitMetadata: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.VercelValue.CommitMetadata?,
            org: String?,
            prId: Double?,
            ref: String?,
            repo: String?,
            repoPushedAt: Double?
        ) {
            self.repoId = repoId
            self.sha = sha
            self.type = type
            self.commitMetadata = commitMetadata
            self.org = org
            self.prId = prId
            self.ref = ref
            self.repo = repo
            self.repoPushedAt = repoPushedAt
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CursorOrigin: Hashable, Sendable, JSON.Coded {
        @Named("repoId")
        public var repoId: String
        public let type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.CursorOrigin.TypeValue
        public var owner: String?
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var repo: String?
        public var sha: String?

        public init(repoId: String, owner: String? = nil, prId: Double? = nil, ref: String? = nil, repo: String? = nil, sha: String? = nil) {
            self.repoId = repoId
            self.owner = owner
            self.prId = prId
            self.ref = ref
            self.repo = repo
            self.sha = sha
            self.type = .cursorOrigin
        }

        private init(
            repoId: String,
            type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.CursorOrigin.TypeValue,
            owner: String?,
            prId: Double?,
            ref: String?,
            repo: String?,
            sha: String?
        ) {
            self.repoId = repoId
            self.type = type
            self.owner = owner
            self.prId = prId
            self.ref = ref
            self.repo = repo
            self.sha = sha
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entire: Hashable, Sendable, JSON.Coded {
        @Named("repoId")
        public var repoId: String
        public let type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Entire.TypeValue
        @Named("apiBaseUrl")
        public var apiBaseUrl: String?
        @Named("cloneUrl")
        public var cloneUrl: String?
        @Named("entireCloneUrl")
        public var entireCloneUrl: String?
        public var owner: String?
        public var path: String?
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var repo: String?
        public var sha: String?

        public init(
            repoId: String,
            apiBaseUrl: String? = nil,
            cloneUrl: String? = nil,
            entireCloneUrl: String? = nil,
            owner: String? = nil,
            path: String? = nil,
            prId: Double? = nil,
            ref: String? = nil,
            repo: String? = nil,
            sha: String? = nil
        ) {
            self.repoId = repoId
            self.apiBaseUrl = apiBaseUrl
            self.cloneUrl = cloneUrl
            self.entireCloneUrl = entireCloneUrl
            self.owner = owner
            self.path = path
            self.prId = prId
            self.ref = ref
            self.repo = repo
            self.sha = sha
            self.type = .entire
        }

        private init(
            repoId: String,
            type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Entire.TypeValue,
            apiBaseUrl: String?,
            cloneUrl: String?,
            entireCloneUrl: String?,
            owner: String?,
            path: String?,
            prId: Double?,
            ref: String?,
            repo: String?,
            sha: String?
        ) {
            self.repoId = repoId
            self.type = type
            self.apiBaseUrl = apiBaseUrl
            self.cloneUrl = cloneUrl
            self.entireCloneUrl = entireCloneUrl
            self.owner = owner
            self.path = path
            self.prId = prId
            self.ref = ref
            self.repo = repo
            self.sha = sha
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        @Named("gitUrl")
        public var gitUrl: String
        public var ref: String
        public var sha: String
        public let type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Custom.TypeValue

        public init(gitUrl: String, ref: String, sha: String) {
            self.gitUrl = gitUrl
            self.ref = ref
            self.sha = sha
            self.type = .custom
        }

        private init(gitUrl: String, ref: String, sha: String, type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Custom.TypeValue) {
            self.gitUrl = gitUrl
            self.ref = ref
            self.sha = sha
            self.type = type
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github3: Hashable, Sendable, JSON.Coded {
        public var ref: String
        @Named("repoId")
        public var repoId: Double
        public var sha: String
        public let type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github3.TypeValue
        public var org: String?
        public var repo: String?

        public init(ref: String, repoId: Double, sha: String, org: String? = nil, repo: String? = nil) {
            self.ref = ref
            self.repoId = repoId
            self.sha = sha
            self.org = org
            self.repo = repo
            self.type = .github
        }

        private init(ref: String, repoId: Double, sha: String, type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github3.TypeValue, org: String?, repo: String?) {
            self.ref = ref
            self.repoId = repoId
            self.sha = sha
            self.type = type
            self.org = org
            self.repo = repo
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubCustomHost3: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var ref: String
        @Named("repoId")
        public var repoId: Double
        public var sha: String
        public let type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost3.TypeValue
        public var org: String?
        public var repo: String?

        public init(host: String, ref: String, repoId: Double, sha: String, org: String? = nil, repo: String? = nil) {
            self.host = host
            self.ref = ref
            self.repoId = repoId
            self.sha = sha
            self.org = org
            self.repo = repo
            self.type = .githubCustomHost
        }

        private init(
            host: String,
            ref: String,
            repoId: Double,
            sha: String,
            type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost3.TypeValue,
            org: String?,
            repo: String?
        ) {
            self.host = host
            self.ref = ref
            self.repoId = repoId
            self.sha = sha
            self.type = type
            self.org = org
            self.repo = repo
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubLimited3: Hashable, Sendable, JSON.Coded {
        public var ref: String
        @Named("repoId")
        public var repoId: Double
        public var sha: String
        public let type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited3.TypeValue
        public var org: String?
        public var repo: String?

        public init(ref: String, repoId: Double, sha: String, org: String? = nil, repo: String? = nil) {
            self.ref = ref
            self.repoId = repoId
            self.sha = sha
            self.org = org
            self.repo = repo
            self.type = .githubLimited
        }

        private init(ref: String, repoId: Double, sha: String, type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited3.TypeValue, org: String?, repo: String?) {
            self.ref = ref
            self.repoId = repoId
            self.sha = sha
            self.type = type
            self.org = org
            self.repo = repo
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab2: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: Double
        public var ref: String
        public var sha: String
        public let type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Gitlab2.TypeValue

        public init(projectId: Double, ref: String, sha: String) {
            self.projectId = projectId
            self.ref = ref
            self.sha = sha
            self.type = .gitlab
        }

        private init(projectId: Double, ref: String, sha: String, type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Gitlab2.TypeValue) {
            self.projectId = projectId
            self.ref = ref
            self.sha = sha
            self.type = type
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bitbucket3: Hashable, Sendable, JSON.Coded {
        public var ref: String
        @Named("repoUuid")
        public var repoUuid: String
        public var sha: String
        public let type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Bitbucket3.TypeValue
        @Named("workspaceUuid")
        public var workspaceUuid: String
        public var owner: String?
        public var slug: String?

        public init(ref: String, repoUuid: String, sha: String, workspaceUuid: String, owner: String? = nil, slug: String? = nil) {
            self.ref = ref
            self.repoUuid = repoUuid
            self.sha = sha
            self.workspaceUuid = workspaceUuid
            self.owner = owner
            self.slug = slug
            self.type = .bitbucket
        }

        private init(
            ref: String,
            repoUuid: String,
            sha: String,
            type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Bitbucket3.TypeValue,
            workspaceUuid: String,
            owner: String?,
            slug: String?
        ) {
            self.ref = ref
            self.repoUuid = repoUuid
            self.sha = sha
            self.type = type
            self.workspaceUuid = workspaceUuid
            self.owner = owner
            self.slug = slug
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Vercel2: Hashable, Sendable, JSON.Coded {
        public var org: String
        public var ref: String
        public var repo: String
        public var sha: String
        public let type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Vercel2.TypeValue
        @Named("commitMetadata")
        public var commitMetadata: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Vercel2.CommitMetadata?
        @Named("repoId")
        public var repoId: String?
        @Named("repoPushedAt")
        public var repoPushedAt: Double?

        public init(
            org: String,
            ref: String,
            repo: String,
            sha: String,
            commitMetadata: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Vercel2.CommitMetadata? = nil,
            repoId: String? = nil,
            repoPushedAt: Double? = nil
        ) {
            self.org = org
            self.ref = ref
            self.repo = repo
            self.sha = sha
            self.commitMetadata = commitMetadata
            self.repoId = repoId
            self.repoPushedAt = repoPushedAt
            self.type = .vercel
        }

        private init(
            org: String,
            ref: String,
            repo: String,
            sha: String,
            type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Vercel2.TypeValue,
            commitMetadata: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Vercel2.CommitMetadata?,
            repoId: String?,
            repoPushedAt: Double?
        ) {
            self.org = org
            self.ref = ref
            self.repo = repo
            self.sha = sha
            self.type = type
            self.commitMetadata = commitMetadata
            self.repoId = repoId
            self.repoPushedAt = repoPushedAt
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CursorOrigin2: Hashable, Sendable, JSON.Coded {
        public var owner: String
        public var ref: String
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public var sha: String
        public let type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.CursorOrigin2.TypeValue

        public init(owner: String, ref: String, repo: String, repoId: String, sha: String) {
            self.owner = owner
            self.ref = ref
            self.repo = repo
            self.repoId = repoId
            self.sha = sha
            self.type = .cursorOrigin
        }

        private init(owner: String, ref: String, repo: String, repoId: String, sha: String, type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.CursorOrigin2.TypeValue) {
            self.owner = owner
            self.ref = ref
            self.repo = repo
            self.repoId = repoId
            self.sha = sha
            self.type = type
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entire2: Hashable, Sendable, JSON.Coded {
        public var owner: String
        public var ref: String
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public var sha: String
        public let type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Entire2.TypeValue
        @Named("apiBaseUrl")
        public var apiBaseUrl: String?
        @Named("cloneUrl")
        public var cloneUrl: String?
        @Named("entireCloneUrl")
        public var entireCloneUrl: String?
        public var path: String?

        public init(owner: String, ref: String, repo: String, repoId: String, sha: String, apiBaseUrl: String? = nil, cloneUrl: String? = nil, entireCloneUrl: String? = nil, path: String? = nil) {
            self.owner = owner
            self.ref = ref
            self.repo = repo
            self.repoId = repoId
            self.sha = sha
            self.apiBaseUrl = apiBaseUrl
            self.cloneUrl = cloneUrl
            self.entireCloneUrl = entireCloneUrl
            self.path = path
            self.type = .entire
        }

        private init(
            owner: String,
            ref: String,
            repo: String,
            repoId: String,
            sha: String,
            type: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Entire2.TypeValue,
            apiBaseUrl: String?,
            cloneUrl: String?,
            entireCloneUrl: String?,
            path: String?
        ) {
            self.owner = owner
            self.ref = ref
            self.repo = repo
            self.repoId = repoId
            self.sha = sha
            self.type = type
            self.apiBaseUrl = apiBaseUrl
            self.cloneUrl = cloneUrl
            self.entireCloneUrl = entireCloneUrl
            self.path = path
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.ManualProvisioning.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPLETE": .complete
            case "PENDING": .pending
            case "TIMEOUT": .timeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "COMPLETE"
        case .pending: "PENDING"
        case .timeout: "TIMEOUT"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.ManualProvisioning {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case pending
        case timeout
        case other(String)
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.Platform.Origin.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "id": .id
            case "url": .url
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .id: "id"
        case .url: "url"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.Platform.Origin {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case id
        case url
        case other(String)
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.Platform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var avatar: String?

        public init(name: String, avatar: String? = nil) {
            self.name = name
            self.avatar = avatar
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.Platform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Origin: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts11.V7.Deployments.Reply.List.Deployments.Platform.Origin.TypeValue
        public var value: String

        public init(type: VercelContracts11.V7.Deployments.Reply.List.Deployments.Platform.Origin.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.Platform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.ProjectSettings.Framework {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "actix-web": .actixWeb
            case "adonisjs": .adonisjs
            case "angular": .angular
            case "ash": .ash
            case "astro": .astro
            case "axum": .axum
            case "blitzjs": .blitzjs
            case "brunch": .brunch
            case "bun": .bun
            case "container": .container
            case "create-react-app": .createReactApp
            case "django": .django
            case "docusaurus": .docusaurus
            case "docusaurus-2": .docusaurus2
            case "dojo": .dojo
            case "eleventy": .eleventy
            case "elysia": .elysia
            case "ember": .ember
            case "eve": .eve
            case "express": .express
            case "factory-eve": .factoryEve
            case "fastapi": .fastapi
            case "fasthtml": .fasthtml
            case "fastify": .fastify
            case "flask": .flask
            case "gatsby": .gatsby
            case "go": .go
            case "gridsome": .gridsome
            case "h3": .h3
            case "hexo": .hexo
            case "hono": .hono
            case "hugo": .hugo
            case "hydrogen": .hydrogen
            case "ionic-angular": .ionicAngular
            case "ionic-react": .ionicReact
            case "jekyll": .jekyll
            case "koa": .koa
            case "mastra": .mastra
            case "middleman": .middleman
            case "nestjs": .nestjs
            case "nextjs": .nextjs
            case "nitro": .nitro
            case "node": .node
            case "nuxtjs": .nuxtjs
            case "parcel": .parcel
            case "polymer": .polymer
            case "preact": .preact
            case "python": .python
            case "react-router": .reactRouter
            case "redwoodjs": .redwoodjs
            case "remix": .remix
            case "ruby": .ruby
            case "rust": .rust
            case "saber": .saber
            case "sanity": .sanity
            case "sanity-v2": .sanityV2
            case "sapper": .sapper
            case "scully": .scully
            case "services": .services
            case "solidstart": .solidstart
            case "solidstart-1": .solidstart1
            case "stencil": .stencil
            case "storybook": .storybook
            case "svelte": .svelte
            case "sveltekit": .sveltekit
            case "sveltekit-1": .sveltekit1
            case "tanstack-start": .tanstackStart
            case "tanstack-start-lovable": .tanstackStartLovable
            case "umijs": .umijs
            case "vite": .vite
            case "vitepress": .vitepress
            case "vue": .vue
            case "vuepress": .vuepress
            case "xmcp": .xmcp
            case "zola": .zola
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .actixWeb: "actix-web"
        case .adonisjs: "adonisjs"
        case .angular: "angular"
        case .ash: "ash"
        case .astro: "astro"
        case .axum: "axum"
        case .blitzjs: "blitzjs"
        case .brunch: "brunch"
        case .bun: "bun"
        case .container: "container"
        case .createReactApp: "create-react-app"
        case .django: "django"
        case .docusaurus: "docusaurus"
        case .docusaurus2: "docusaurus-2"
        case .dojo: "dojo"
        case .eleventy: "eleventy"
        case .elysia: "elysia"
        case .ember: "ember"
        case .eve: "eve"
        case .express: "express"
        case .factoryEve: "factory-eve"
        case .fastapi: "fastapi"
        case .fasthtml: "fasthtml"
        case .fastify: "fastify"
        case .flask: "flask"
        case .gatsby: "gatsby"
        case .go: "go"
        case .gridsome: "gridsome"
        case .h3: "h3"
        case .hexo: "hexo"
        case .hono: "hono"
        case .hugo: "hugo"
        case .hydrogen: "hydrogen"
        case .ionicAngular: "ionic-angular"
        case .ionicReact: "ionic-react"
        case .jekyll: "jekyll"
        case .koa: "koa"
        case .mastra: "mastra"
        case .middleman: "middleman"
        case .nestjs: "nestjs"
        case .nextjs: "nextjs"
        case .nitro: "nitro"
        case .node: "node"
        case .nuxtjs: "nuxtjs"
        case .parcel: "parcel"
        case .polymer: "polymer"
        case .preact: "preact"
        case .python: "python"
        case .reactRouter: "react-router"
        case .redwoodjs: "redwoodjs"
        case .remix: "remix"
        case .ruby: "ruby"
        case .rust: "rust"
        case .saber: "saber"
        case .sanity: "sanity"
        case .sanityV2: "sanity-v2"
        case .sapper: "sapper"
        case .scully: "scully"
        case .services: "services"
        case .solidstart: "solidstart"
        case .solidstart1: "solidstart-1"
        case .stencil: "stencil"
        case .storybook: "storybook"
        case .svelte: "svelte"
        case .sveltekit: "sveltekit"
        case .sveltekit1: "sveltekit-1"
        case .tanstackStart: "tanstack-start"
        case .tanstackStartLovable: "tanstack-start-lovable"
        case .umijs: "umijs"
        case .vite: "vite"
        case .vitepress: "vitepress"
        case .vue: "vue"
        case .vuepress: "vuepress"
        case .xmcp: "xmcp"
        case .zola: "zola"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.ProjectSettings.NodeVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "10.x": ._10X
            case "12.x": ._12X
            case "14.x": ._14X
            case "16.x": ._16X
            case "18.x": ._18X
            case "20.x": ._20X
            case "22.x": ._22X
            case "24.x": ._24X
            case "26.x": ._26X
            case "8.10.x": ._810X
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._10X: "10.x"
        case ._12X: "12.x"
        case ._14X: "14.x"
        case ._16X: "16.x"
        case ._18X: "18.x"
        case ._20X: "20.x"
        case ._22X: "22.x"
        case ._24X: "24.x"
        case ._26X: "26.x"
        case ._810X: "8.10.x"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.ProjectSettings {
    public enum Framework: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case actixWeb
        case adonisjs
        case angular
        case ash
        case astro
        case axum
        case blitzjs
        case brunch
        case bun
        case container
        case createReactApp
        case django
        case docusaurus
        case docusaurus2
        case dojo
        case eleventy
        case elysia
        case ember
        case eve
        case express
        case factoryEve
        case fastapi
        case fasthtml
        case fastify
        case flask
        case gatsby
        case go
        case gridsome
        case h3
        case hexo
        case hono
        case hugo
        case hydrogen
        case ionicAngular
        case ionicReact
        case jekyll
        case koa
        case mastra
        case middleman
        case nestjs
        case nextjs
        case nitro
        case node
        case nuxtjs
        case parcel
        case polymer
        case preact
        case python
        case reactRouter
        case redwoodjs
        case remix
        case ruby
        case rust
        case saber
        case sanity
        case sanityV2
        case sapper
        case scully
        case services
        case solidstart
        case solidstart1
        case stencil
        case storybook
        case svelte
        case sveltekit
        case sveltekit1
        case tanstackStart
        case tanstackStartLovable
        case umijs
        case vite
        case vitepress
        case vue
        case vuepress
        case xmcp
        case zola
        case other(String)
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.ProjectSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitComments: Hashable, Sendable, JSON.Coded {
        @Named("onCommit")
        public var onCommit: Bool
        @Named("onPullRequest")
        public var onPullRequest: Bool

        public init(onCommit: Bool, onPullRequest: Bool) {
            self.onCommit = onCommit
            self.onPullRequest = onPullRequest
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.ProjectSettings {
    public enum NodeVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _10X
        case _12X
        case _14X
        case _16X
        case _18X
        case _20X
        case _22X
        case _24X
        case _26X
        case _810X
        case other(String)
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.ProjectSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeedInsights: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("canceledAt")
        public var canceledAt: Double?
        @Named("dataReceivedAt")
        public var dataReceivedAt: Double?
        @Named("disabledAt")
        public var disabledAt: Double?
        @Named("enabledAt")
        public var enabledAt: Double?
        @Named("hasData")
        public var hasData: Bool?
        @Named("paidAt")
        public var paidAt: Double?

        public init(id: String, canceledAt: Double? = nil, dataReceivedAt: Double? = nil, disabledAt: Double? = nil, enabledAt: Double? = nil, hasData: Bool? = nil, paidAt: Double? = nil) {
            self.id = id
            self.canceledAt = canceledAt
            self.dataReceivedAt = dataReceivedAt
            self.disabledAt = disabledAt
            self.enabledAt = enabledAt
            self.hasData = hasData
            self.paidAt = paidAt
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.ProjectSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelFlags: Hashable, Sendable, JSON.Coded {
        @Named("enabledAt")
        public var enabledAt: Double?

        public init(enabledAt: Double? = nil) {
            self.enabledAt = enabledAt
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.ProjectSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebAnalytics: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("canceledAt")
        public var canceledAt: Double?
        @Named("disabledAt")
        public var disabledAt: Double?
        @Named("enabledAt")
        public var enabledAt: Double?
        @Named("hasData")
        public var hasData: Bool?

        public init(id: String, canceledAt: Double? = nil, disabledAt: Double? = nil, enabledAt: Double? = nil, hasData: Bool? = nil) {
            self.id = id
            self.canceledAt = canceledAt
            self.disabledAt = disabledAt
            self.enabledAt = enabledAt
            self.hasData = hasData
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.ReadyState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "BUILDING": .building
            case "CANCELED": .canceled
            case "DELETED": .deleted
            case "ERROR": .error
            case "INITIALIZING": .initializing
            case "QUEUED": .queued
            case "READY": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "BLOCKED"
        case .building: "BUILDING"
        case .canceled: "CANCELED"
        case .deleted: "DELETED"
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .queued: "QUEUED"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.ReadySubstate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROMOTED": .promoted
            case "ROLLING": .rolling
            case "STAGED": .staged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .promoted: "PROMOTED"
        case .rolling: "ROLLING"
        case .staged: "STAGED"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.SeatBlock.BlockCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMMIT_AUTHOR_REQUIRED": .commitAuthorRequired
            case "TEAM_ACCESS_REQUIRED": .teamAccessRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .commitAuthorRequired: "COMMIT_AUTHOR_REQUIRED"
        case .teamAccessRequired: "TEAM_ACCESS_REQUIRED"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.SeatBlock.GitProvider {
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

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.SeatBlock.GitUserId {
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

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.SeatBlock {
    public enum BlockCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commitAuthorRequired
        case teamAccessRequired
        case other(String)
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.SeatBlock {
    public enum GitProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case gitlab
        case other(String)
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.SeatBlock {
    public enum GitUserId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api-trigger-git-deploy": .apiTriggerGitDeploy
            case "cli": .cli
            case "clone/repo": .cloneRepo
            case "drop": .drop
            case "git": .git
            case "git-deploy-hook": .gitDeployHook
            case "import": .`import`
            case "import/repo": .importRepo
            case "redeploy": .redeploy
            case "v0-web": .v0Web
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiTriggerGitDeploy: "api-trigger-git-deploy"
        case .cli: "cli"
        case .cloneRepo: "clone/repo"
        case .drop: "drop"
        case .git: "git"
        case .gitDeployHook: "git-deploy-hook"
        case .`import`: "import"
        case .importRepo: "import/repo"
        case .redeploy: "redeploy"
        case .v0Web: "v0-web"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "BUILDING": .building
            case "CANCELED": .canceled
            case "DELETED": .deleted
            case "ERROR": .error
            case "INITIALIZING": .initializing
            case "QUEUED": .queued
            case "READY": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "BLOCKED"
        case .building: "BUILDING"
        case .canceled: "CANCELED"
        case .deleted: "DELETED"
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .queued: "QUEUED"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "staging": .staging
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .staging: "staging"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments {
    public enum AliasAssigned: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AliasError: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String

        public init(code: String, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attribution: Hashable, Sendable, JSON.Coded {
        @Named("commitMeta")
        public var commitMeta: VercelContracts11.V7.Deployments.Reply.List.Deployments.Attribution.CommitMeta?
        @Named("gitUser")
        public var gitUser: VercelContracts11.V7.Deployments.Reply.List.Deployments.Attribution.GitUser?
        @Named("vercelUser")
        public var vercelUser: VercelContracts11.V7.Deployments.Reply.List.Deployments.Attribution.VercelUser?

        public init(
            commitMeta: VercelContracts11.V7.Deployments.Reply.List.Deployments.Attribution.CommitMeta? = nil,
            gitUser: VercelContracts11.V7.Deployments.Reply.List.Deployments.Attribution.GitUser? = nil,
            vercelUser: VercelContracts11.V7.Deployments.Reply.List.Deployments.Attribution.VercelUser? = nil
        ) {
            self.commitMeta = commitMeta
            self.gitUser = gitUser
            self.vercelUser = vercelUser
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Checks: Hashable, Sendable, JSON.Coded {
        @Named("deployment-alias")
        public var deploymentAlias: VercelContracts11.V7.Deployments.Reply.List.Deployments.Checks.DeploymentAlias

        public init(deploymentAlias: VercelContracts11.V7.Deployments.Reply.List.Deployments.Checks.DeploymentAlias) {
            self.deploymentAlias = deploymentAlias
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments {
    public enum ChecksConclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case skipped
        case succeeded
        case other(String)
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments {
    public enum ChecksState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case registered
        case running
        case other(String)
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var uid: String
        public var email: String?
        @Named("githubLogin")
        public var githubLogin: String?
        @Named("gitlabLogin")
        public var gitlabLogin: String?
        public var name: String?
        public var type: VercelContracts11.V7.Deployments.Reply.List.Deployments.Creator.TypeValue?
        public var username: String?

        public init(
            uid: String,
            email: String? = nil,
            githubLogin: String? = nil,
            gitlabLogin: String? = nil,
            name: String? = nil,
            type: VercelContracts11.V7.Deployments.Reply.List.Deployments.Creator.TypeValue? = nil,
            username: String? = nil
        ) {
            self.uid = uid
            self.email = email
            self.githubLogin = githubLogin
            self.gitlabLogin = gitlabLogin
            self.name = name
            self.type = type
            self.username = username
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomEnvironment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var slug: String?

        public init(id: String, slug: String? = nil) {
            self.id = id
            self.slug = slug
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments {
    public enum GitSource: Hashable, Sendable, JSON.Coded {
        indirect case github(VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github)
        indirect case github2(VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github2)
        indirect case githubCustomHost(VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost)
        indirect case githubCustomHost2(VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost2)
        indirect case githubLimited(VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited)
        indirect case githubLimited2(VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited2)
        indirect case gitlab(VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Gitlab)
        indirect case bitbucket(VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Bitbucket)
        indirect case bitbucket2(VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Bitbucket2)
        indirect case vercel(VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.VercelValue)
        indirect case cursorOrigin(VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.CursorOrigin)
        indirect case entire(VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Entire)
        indirect case custom(VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Custom)
        indirect case github3(VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Github3)
        indirect case githubCustomHost3(VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubCustomHost3)
        indirect case githubLimited3(VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.GithubLimited3)
        indirect case gitlab2(VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Gitlab2)
        indirect case bitbucket3(VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Bitbucket3)
        indirect case vercel2(VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Vercel2)
        indirect case cursorOrigin2(VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.CursorOrigin2)
        indirect case entire2(VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource.Entire2)
        case other(JSON)
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManualProvisioning: Hashable, Sendable, JSON.Coded {
        public var state: VercelContracts11.V7.Deployments.Reply.List.Deployments.ManualProvisioning.State
        @Named("completedAt")
        public var completedAt: Double?

        public init(state: VercelContracts11.V7.Deployments.Reply.List.Deployments.ManualProvisioning.State, completedAt: Double? = nil) {
            self.state = state
            self.completedAt = completedAt
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Platform: Hashable, Sendable, JSON.Coded {
        public var creator: VercelContracts11.V7.Deployments.Reply.List.Deployments.Platform.Creator
        public var origin: VercelContracts11.V7.Deployments.Reply.List.Deployments.Platform.Origin
        public var source: VercelContracts11.V7.Deployments.Reply.List.Deployments.Platform.Source
        public var meta: [String: String]?

        public init(
            creator: VercelContracts11.V7.Deployments.Reply.List.Deployments.Platform.Creator,
            origin: VercelContracts11.V7.Deployments.Reply.List.Deployments.Platform.Origin,
            source: VercelContracts11.V7.Deployments.Reply.List.Deployments.Platform.Source,
            meta: [String: String]? = nil
        ) {
            self.creator = creator
            self.origin = origin
            self.source = source
            self.meta = meta
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectSettings: Hashable, Sendable, JSON.Coded {
        @Named("buildCommand")
        public var buildCommand: String?
        @Named("commandForIgnoringBuildStep")
        public var commandForIgnoringBuildStep: String?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("customerSupportCodeVisibility")
        public var customerSupportCodeVisibility: Bool?
        @Named("devCommand")
        public var devCommand: String?
        public var framework: VercelContracts11.V7.Deployments.Reply.List.Deployments.ProjectSettings.Framework?
        @Named("gitComments")
        public var gitComments: VercelContracts11.V7.Deployments.Reply.List.Deployments.ProjectSettings.GitComments?
        @Named("gitForkProtection")
        public var gitForkProtection: Bool?
        @Named("gitLFS")
        public var gitLfs: Bool?
        @Named("installCommand")
        public var installCommand: String?
        @Named("nodeVersion")
        public var nodeVersion: VercelContracts11.V7.Deployments.Reply.List.Deployments.ProjectSettings.NodeVersion?
        @Named("outputDirectory")
        public var outputDirectory: String?
        @Named("rootDirectory")
        public var rootDirectory: String?
        @Named("skipGitConnectDuringLink")
        public var skipGitConnectDuringLink: Bool?
        @Named("sourceFilesOutsideRootDirectory")
        public var sourceFilesOutsideRootDirectory: Bool?
        @Named("speedInsights")
        public var speedInsights: VercelContracts11.V7.Deployments.Reply.List.Deployments.ProjectSettings.SpeedInsights?
        @Named("vercelFlags")
        public var vercelFlags: VercelContracts11.V7.Deployments.Reply.List.Deployments.ProjectSettings.VercelFlags?
        @Named("webAnalytics")
        public var webAnalytics: VercelContracts11.V7.Deployments.Reply.List.Deployments.ProjectSettings.WebAnalytics?

        public init(
            buildCommand: String? = nil,
            commandForIgnoringBuildStep: String? = nil,
            createdAt: Double? = nil,
            customerSupportCodeVisibility: Bool? = nil,
            devCommand: String? = nil,
            framework: VercelContracts11.V7.Deployments.Reply.List.Deployments.ProjectSettings.Framework? = nil,
            gitComments: VercelContracts11.V7.Deployments.Reply.List.Deployments.ProjectSettings.GitComments? = nil,
            gitForkProtection: Bool? = nil,
            gitLfs: Bool? = nil,
            installCommand: String? = nil,
            nodeVersion: VercelContracts11.V7.Deployments.Reply.List.Deployments.ProjectSettings.NodeVersion? = nil,
            outputDirectory: String? = nil,
            rootDirectory: String? = nil,
            skipGitConnectDuringLink: Bool? = nil,
            sourceFilesOutsideRootDirectory: Bool? = nil,
            speedInsights: VercelContracts11.V7.Deployments.Reply.List.Deployments.ProjectSettings.SpeedInsights? = nil,
            vercelFlags: VercelContracts11.V7.Deployments.Reply.List.Deployments.ProjectSettings.VercelFlags? = nil,
            webAnalytics: VercelContracts11.V7.Deployments.Reply.List.Deployments.ProjectSettings.WebAnalytics? = nil
        ) {
            self.buildCommand = buildCommand
            self.commandForIgnoringBuildStep = commandForIgnoringBuildStep
            self.createdAt = createdAt
            self.customerSupportCodeVisibility = customerSupportCodeVisibility
            self.devCommand = devCommand
            self.framework = framework
            self.gitComments = gitComments
            self.gitForkProtection = gitForkProtection
            self.gitLfs = gitLfs
            self.installCommand = installCommand
            self.nodeVersion = nodeVersion
            self.outputDirectory = outputDirectory
            self.rootDirectory = rootDirectory
            self.skipGitConnectDuringLink = skipGitConnectDuringLink
            self.sourceFilesOutsideRootDirectory = sourceFilesOutsideRootDirectory
            self.speedInsights = speedInsights
            self.vercelFlags = vercelFlags
            self.webAnalytics = webAnalytics
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments {
    public enum ReadyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case building
        case canceled
        case deleted
        case error
        case initializing
        case queued
        case ready
        case other(String)
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments {
    public enum ReadySubstate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promoted
        case rolling
        case staged
        case other(String)
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeatBlock: Hashable, Sendable, JSON.Coded {
        @Named("blockCode")
        public var blockCode: VercelContracts11.V7.Deployments.Reply.List.Deployments.SeatBlock.BlockCode
        @Named("gitProvider")
        public var gitProvider: VercelContracts11.V7.Deployments.Reply.List.Deployments.SeatBlock.GitProvider?
        @Named("gitUserId")
        public var gitUserId: VercelContracts11.V7.Deployments.Reply.List.Deployments.SeatBlock.GitUserId?
        @Named("isVerified")
        public var isVerified: Bool?
        @Named("userId")
        public var userId: String?

        public init(
            blockCode: VercelContracts11.V7.Deployments.Reply.List.Deployments.SeatBlock.BlockCode,
            gitProvider: VercelContracts11.V7.Deployments.Reply.List.Deployments.SeatBlock.GitProvider? = nil,
            gitUserId: VercelContracts11.V7.Deployments.Reply.List.Deployments.SeatBlock.GitUserId? = nil,
            isVerified: Bool? = nil,
            userId: String? = nil
        ) {
            self.blockCode = blockCode
            self.gitProvider = gitProvider
            self.gitUserId = gitUserId
            self.isVerified = isVerified
            self.userId = userId
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiTriggerGitDeploy
        case cli
        case cloneRepo
        case drop
        case git
        case gitDeployHook
        case `import`
        case importRepo
        case redeploy
        case v0Web
        case other(String)
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case building
        case canceled
        case deleted
        case error
        case initializing
        case queued
        case ready
        case other(String)
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case staging
        case other(String)
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Team: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var slug: String
        public var avatar: String?

        public init(id: String, name: String, slug: String, avatar: String? = nil) {
            self.id = id
            self.name = name
            self.slug = slug
            self.avatar = avatar
        }
    }
}

extension VercelContracts11.V7.Deployments.Reply.List.Deployments {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lambdas = "LAMBDAS"
    }
}

extension VercelContracts11.V7.Deployments.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployments: Hashable, Sendable, JSON.Coded {
        public var created: Double
        @Named("createdAt")
        public var createdAt: Double
        public var creator: VercelContracts11.V7.Deployments.Reply.List.Deployments.Creator
        public var id: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        @Named("projectId")
        public var projectId: String
        @Named("readyState")
        public var readyState: VercelContracts11.V7.Deployments.Reply.List.Deployments.ReadyState
        public var team: VercelContracts11.V7.Deployments.Reply.List.Deployments.Team
        public let type: VercelContracts11.V7.Deployments.Reply.List.Deployments.TypeValue
        public var uid: String
        public var url: String
        @Named("aliasAssigned")
        public var aliasAssigned: VercelContracts11.V7.Deployments.Reply.List.Deployments.AliasAssigned?
        @Named("aliasError")
        public var aliasError: VercelContracts11.V7.Deployments.Reply.List.Deployments.AliasError?
        public var attribution: VercelContracts11.V7.Deployments.Reply.List.Deployments.Attribution?
        @Named("buildingAt")
        public var buildingAt: Double?
        public var checks: VercelContracts11.V7.Deployments.Reply.List.Deployments.Checks?
        @Named("checksConclusion")
        public var checksConclusion: VercelContracts11.V7.Deployments.Reply.List.Deployments.ChecksConclusion?
        @Named("checksState")
        public var checksState: VercelContracts11.V7.Deployments.Reply.List.Deployments.ChecksState?
        @Named("connectBuildsEnabled")
        public var connectBuildsEnabled: Bool?
        @Named("connectConfigurationId")
        public var connectConfigurationId: String?
        @Named("customEnvironment")
        public var customEnvironment: VercelContracts11.V7.Deployments.Reply.List.Deployments.CustomEnvironment?
        @Named("defaultRoute")
        public var defaultRoute: String?
        public var deleted: Double?
        @Named("errorCode")
        public var errorCode: String?
        @Named("errorMessage")
        public var errorMessage: String?
        public var expiration: Double?
        @Named("gitSource")
        public var gitSource: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource?
        @Named("inspectorUrl")
        public var inspectorUrl: String?
        @Named("isRollbackCandidate")
        public var isRollbackCandidate: Bool?
        @Named("manualProvisioning")
        public var manualProvisioning: VercelContracts11.V7.Deployments.Reply.List.Deployments.ManualProvisioning?
        public var meta: [String: String]?
        @Named("oomReport")
        public var oomReport: String?
        @Named("passiveConnectConfigurationId")
        public var passiveConnectConfigurationId: String?
        public var platform: VercelContracts11.V7.Deployments.Reply.List.Deployments.Platform?
        public var prebuilt: Bool?
        @Named("projectSettings")
        public var projectSettings: VercelContracts11.V7.Deployments.Reply.List.Deployments.ProjectSettings?
        @Named("proposedExpiration")
        public var proposedExpiration: Double?
        public var ready: Double?
        @Named("readySubstate")
        public var readySubstate: VercelContracts11.V7.Deployments.Reply.List.Deployments.ReadySubstate?
        @Named("seatBlock")
        public var seatBlock: VercelContracts11.V7.Deployments.Reply.List.Deployments.SeatBlock?
        @Named("softDeletedByRetention")
        public var softDeletedByRetention: Bool?
        public var source: VercelContracts11.V7.Deployments.Reply.List.Deployments.Source?
        public var state: VercelContracts11.V7.Deployments.Reply.List.Deployments.State?
        public var target: VercelContracts11.V7.Deployments.Reply.List.Deployments.Target?
        public var undeleted: Double?

        @inline(never)
        public init(
            created: Double,
            createdAt: Double,
            creator: VercelContracts11.V7.Deployments.Reply.List.Deployments.Creator,
            id: String,
            name: String,
            ownerId: String,
            projectId: String,
            readyState: VercelContracts11.V7.Deployments.Reply.List.Deployments.ReadyState,
            team: VercelContracts11.V7.Deployments.Reply.List.Deployments.Team,
            uid: String,
            url: String,
            aliasAssigned: VercelContracts11.V7.Deployments.Reply.List.Deployments.AliasAssigned? = nil,
            aliasError: VercelContracts11.V7.Deployments.Reply.List.Deployments.AliasError? = nil,
            attribution: VercelContracts11.V7.Deployments.Reply.List.Deployments.Attribution? = nil,
            buildingAt: Double? = nil,
            checks: VercelContracts11.V7.Deployments.Reply.List.Deployments.Checks? = nil,
            checksConclusion: VercelContracts11.V7.Deployments.Reply.List.Deployments.ChecksConclusion? = nil,
            checksState: VercelContracts11.V7.Deployments.Reply.List.Deployments.ChecksState? = nil,
            connectBuildsEnabled: Bool? = nil,
            connectConfigurationId: String? = nil,
            customEnvironment: VercelContracts11.V7.Deployments.Reply.List.Deployments.CustomEnvironment? = nil,
            defaultRoute: String? = nil,
            deleted: Double? = nil,
            errorCode: String? = nil,
            errorMessage: String? = nil,
            expiration: Double? = nil,
            gitSource: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource? = nil,
            inspectorUrl: String? = nil,
            isRollbackCandidate: Bool? = nil,
            manualProvisioning: VercelContracts11.V7.Deployments.Reply.List.Deployments.ManualProvisioning? = nil,
            meta: [String: String]? = nil,
            oomReport: String? = nil,
            passiveConnectConfigurationId: String? = nil,
            platform: VercelContracts11.V7.Deployments.Reply.List.Deployments.Platform? = nil,
            prebuilt: Bool? = nil,
            projectSettings: VercelContracts11.V7.Deployments.Reply.List.Deployments.ProjectSettings? = nil,
            proposedExpiration: Double? = nil,
            ready: Double? = nil,
            readySubstate: VercelContracts11.V7.Deployments.Reply.List.Deployments.ReadySubstate? = nil,
            seatBlock: VercelContracts11.V7.Deployments.Reply.List.Deployments.SeatBlock? = nil,
            softDeletedByRetention: Bool? = nil,
            source: VercelContracts11.V7.Deployments.Reply.List.Deployments.Source? = nil,
            state: VercelContracts11.V7.Deployments.Reply.List.Deployments.State? = nil,
            target: VercelContracts11.V7.Deployments.Reply.List.Deployments.Target? = nil,
            undeleted: Double? = nil
        ) {
            self.created = created
            self.createdAt = createdAt
            self.creator = creator
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.projectId = projectId
            self.readyState = readyState
            self.team = team
            self.uid = uid
            self.url = url
            self.aliasAssigned = aliasAssigned
            self.aliasError = aliasError
            self.attribution = attribution
            self.buildingAt = buildingAt
            self.checks = checks
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.customEnvironment = customEnvironment
            self.defaultRoute = defaultRoute
            self.deleted = deleted
            self.errorCode = errorCode
            self.errorMessage = errorMessage
            self.expiration = expiration
            self.gitSource = gitSource
            self.inspectorUrl = inspectorUrl
            self.isRollbackCandidate = isRollbackCandidate
            self.manualProvisioning = manualProvisioning
            self.meta = meta
            self.oomReport = oomReport
            self.passiveConnectConfigurationId = passiveConnectConfigurationId
            self.platform = platform
            self.prebuilt = prebuilt
            self.projectSettings = projectSettings
            self.proposedExpiration = proposedExpiration
            self.ready = ready
            self.readySubstate = readySubstate
            self.seatBlock = seatBlock
            self.softDeletedByRetention = softDeletedByRetention
            self.source = source
            self.state = state
            self.target = target
            self.undeleted = undeleted
            self.type = .lambdas
        }

        private init(
            created: Double,
            createdAt: Double,
            creator: VercelContracts11.V7.Deployments.Reply.List.Deployments.Creator,
            id: String,
            name: String,
            ownerId: String,
            projectId: String,
            readyState: VercelContracts11.V7.Deployments.Reply.List.Deployments.ReadyState,
            team: VercelContracts11.V7.Deployments.Reply.List.Deployments.Team,
            type: VercelContracts11.V7.Deployments.Reply.List.Deployments.TypeValue,
            uid: String,
            url: String,
            aliasAssigned: VercelContracts11.V7.Deployments.Reply.List.Deployments.AliasAssigned?,
            aliasError: VercelContracts11.V7.Deployments.Reply.List.Deployments.AliasError?,
            attribution: VercelContracts11.V7.Deployments.Reply.List.Deployments.Attribution?,
            buildingAt: Double?,
            checks: VercelContracts11.V7.Deployments.Reply.List.Deployments.Checks?,
            checksConclusion: VercelContracts11.V7.Deployments.Reply.List.Deployments.ChecksConclusion?,
            checksState: VercelContracts11.V7.Deployments.Reply.List.Deployments.ChecksState?,
            connectBuildsEnabled: Bool?,
            connectConfigurationId: String?,
            customEnvironment: VercelContracts11.V7.Deployments.Reply.List.Deployments.CustomEnvironment?,
            defaultRoute: String?,
            deleted: Double?,
            errorCode: String?,
            errorMessage: String?,
            expiration: Double?,
            gitSource: VercelContracts11.V7.Deployments.Reply.List.Deployments.GitSource?,
            inspectorUrl: String?,
            isRollbackCandidate: Bool?,
            manualProvisioning: VercelContracts11.V7.Deployments.Reply.List.Deployments.ManualProvisioning?,
            meta: [String: String]?,
            oomReport: String?,
            passiveConnectConfigurationId: String?,
            platform: VercelContracts11.V7.Deployments.Reply.List.Deployments.Platform?,
            prebuilt: Bool?,
            projectSettings: VercelContracts11.V7.Deployments.Reply.List.Deployments.ProjectSettings?,
            proposedExpiration: Double?,
            ready: Double?,
            readySubstate: VercelContracts11.V7.Deployments.Reply.List.Deployments.ReadySubstate?,
            seatBlock: VercelContracts11.V7.Deployments.Reply.List.Deployments.SeatBlock?,
            softDeletedByRetention: Bool?,
            source: VercelContracts11.V7.Deployments.Reply.List.Deployments.Source?,
            state: VercelContracts11.V7.Deployments.Reply.List.Deployments.State?,
            target: VercelContracts11.V7.Deployments.Reply.List.Deployments.Target?,
            undeleted: Double?
        ) {
            self.created = created
            self.createdAt = createdAt
            self.creator = creator
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.projectId = projectId
            self.readyState = readyState
            self.team = team
            self.type = type
            self.uid = uid
            self.url = url
            self.aliasAssigned = aliasAssigned
            self.aliasError = aliasError
            self.attribution = attribution
            self.buildingAt = buildingAt
            self.checks = checks
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.customEnvironment = customEnvironment
            self.defaultRoute = defaultRoute
            self.deleted = deleted
            self.errorCode = errorCode
            self.errorMessage = errorMessage
            self.expiration = expiration
            self.gitSource = gitSource
            self.inspectorUrl = inspectorUrl
            self.isRollbackCandidate = isRollbackCandidate
            self.manualProvisioning = manualProvisioning
            self.meta = meta
            self.oomReport = oomReport
            self.passiveConnectConfigurationId = passiveConnectConfigurationId
            self.platform = platform
            self.prebuilt = prebuilt
            self.projectSettings = projectSettings
            self.proposedExpiration = proposedExpiration
            self.ready = ready
            self.readySubstate = readySubstate
            self.seatBlock = seatBlock
            self.softDeletedByRetention = softDeletedByRetention
            self.source = source
            self.state = state
            self.target = target
            self.undeleted = undeleted
        }
    }
}
