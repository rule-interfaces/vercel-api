import Coder_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts7.V1.Microfrontends.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            func list(
                groupId: String,
                _ query: VercelContracts7.V1.Microfrontends.Groups.Projects.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects: HTTP.Interface {}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/microfrontends/groups"
        \.groupId
        "projects"
        HTTP.Query.form(VercelContracts7.V1.Microfrontends.Groups.Projects.Request.ListQuery.self)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects {
    public enum Reply {}
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var projects: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects]

        public init(projects: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects]) {
            self.projects = projects
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.ConfiguredBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "CNAME": .cname
            case "dns-01": .dns01
            case "http": .http
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .cname: "CNAME"
        case .dns01: "dns-01"
        case .http: "http"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.AliasAssigned {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.BranchMatcher.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "endsWith": .endsWith
            case "equals": .equals
            case "startsWith": .startsWith
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .endsWith: "endsWith"
        case .equals: "equals"
        case .startsWith: "startsWith"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.BranchMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endsWith
        case equals
        case startsWith
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.ChecksConclusion {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.ChecksState {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.Plan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enterprise": .enterprise
            case "hobby": .hobby
            case "pro": .pro
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enterprise: "enterprise"
        case .hobby: "hobby"
        case .pro: "pro"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.ReadyState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "BUILDING": .building
            case "CANCELED": .canceled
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
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .queued: "QUEUED"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.ReadySubstate {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment {
    public enum AliasAssigned: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchMatcher: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.BranchMatcher.TypeValue

        public init(pattern: String, type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.BranchMatcher.TypeValue) {
            self.pattern = pattern
            self.type = type
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Builds: Hashable, Sendable, JSON.Coded {
        public var use: String
        public var dest: String?
        public var src: String?

        public init(use: String, dest: String? = nil, src: String? = nil) {
            self.use = use
            self.dest = dest
            self.src = src
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment {
    public enum ChecksConclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case skipped
        case succeeded
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment {
    public enum ChecksState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case registered
        case running
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var uid: String
        public var username: String
        @Named("githubLogin")
        public var githubLogin: String?
        @Named("gitlabLogin")
        public var gitlabLogin: String?

        public init(email: String, uid: String, username: String, githubLogin: String? = nil, gitlabLogin: String? = nil) {
            self.email = email
            self.uid = uid
            self.username = username
            self.githubLogin = githubLogin
            self.gitlabLogin = gitlabLogin
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcTokenClaims: Hashable, Sendable, JSON.Coded {
        public var aud: String
        public var environment: String
        public var iss: String
        public var owner: String
        public var ownerId: String
        public var project: String
        public var projectId: String
        public var scope: String
        public var sub: String
        public var customEnvironmentId: String?
        public var deploymentId: String?
        public var mfeGroupIds: [String]?
        public var plan: String?
        public var projectTier: String?

        public init(
            aud: String,
            environment: String,
            iss: String,
            owner: String,
            ownerId: String,
            project: String,
            projectId: String,
            scope: String,
            sub: String,
            customEnvironmentId: String? = nil,
            deploymentId: String? = nil,
            mfeGroupIds: [String]? = nil,
            plan: String? = nil,
            projectTier: String? = nil
        ) {
            self.aud = aud
            self.environment = environment
            self.iss = iss
            self.owner = owner
            self.ownerId = ownerId
            self.project = project
            self.projectId = projectId
            self.scope = scope
            self.sub = sub
            self.customEnvironmentId = customEnvironmentId
            self.deploymentId = deploymentId
            self.mfeGroupIds = mfeGroupIds
            self.plan = plan
            self.projectTier = projectTier
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment {
    public enum Plan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case hobby
        case pro
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment {
    public enum ReadyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case building
        case canceled
        case error
        case initializing
        case queued
        case ready
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment {
    public enum ReadySubstate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promoted
        case rolling
        case staged
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lambdas = "LAMBDAS"
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Environment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PREVIEW": .preview
            case "PRODUCTION": .production
            case "STAGING": .staging
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "PREVIEW"
        case .production: "PRODUCTION"
        case .staging: "STAGING"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias {
    public enum ConfiguredBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case cname
        case dns01
        case http
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdIn")
        public var createdIn: String
        @Named("deploymentHostname")
        public var deploymentHostname: String
        public var id: String
        public var name: String
        public var plan: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.Plan
        public var `private`: Bool
        @Named("readyState")
        public var readyState: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.ReadyState
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.TypeValue
        public var url: String
        public var alias: [String]?
        @Named("aliasAssigned")
        public var aliasAssigned: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.AliasAssigned?
        @Named("aliasError")
        public var aliasError: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.AliasError?
        @Named("aliasFinal")
        public var aliasFinal: String?
        @Named("automaticAliases")
        public var automaticAliases: [String]?
        @Named("branchMatcher")
        public var branchMatcher: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.BranchMatcher?
        @Named("buildingAt")
        public var buildingAt: Double?
        public var builds: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.Builds]?
        @Named("checksConclusion")
        public var checksConclusion: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.ChecksConclusion?
        @Named("checksState")
        public var checksState: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.ChecksState?
        @Named("connectBuildsEnabled")
        public var connectBuildsEnabled: Bool?
        @Named("connectConfigurationId")
        public var connectConfigurationId: String?
        public var creator: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.Creator?
        @Named("deletedAt")
        public var deletedAt: Double?
        public var forced: Bool?
        public var meta: [String: String]?
        @Named("monorepoManager")
        public var monorepoManager: String?
        @Named("oidcTokenClaims")
        public var oidcTokenClaims: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.OidcTokenClaims?
        @Named("previewCommentsEnabled")
        public var previewCommentsEnabled: Bool?
        @Named("readyAt")
        public var readyAt: Double?
        @Named("readySubstate")
        public var readySubstate: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.ReadySubstate?
        @Named("requestedAt")
        public var requestedAt: Double?
        public var target: String?
        @Named("teamId")
        public var teamId: String?
        @Named("userId")
        public var userId: String?
        @Named("withCache")
        public var withCache: Bool?

        @inline(never)
        public init(
            createdAt: Double,
            createdIn: String,
            deploymentHostname: String,
            id: String,
            name: String,
            plan: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.Plan,
            private: Bool,
            readyState: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.ReadyState,
            url: String,
            alias: [String]? = nil,
            aliasAssigned: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.AliasAssigned? = nil,
            aliasError: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.AliasError? = nil,
            aliasFinal: String? = nil,
            automaticAliases: [String]? = nil,
            branchMatcher: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.BranchMatcher? = nil,
            buildingAt: Double? = nil,
            builds: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.Builds]? = nil,
            checksConclusion: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.ChecksConclusion? = nil,
            checksState: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.ChecksState? = nil,
            connectBuildsEnabled: Bool? = nil,
            connectConfigurationId: String? = nil,
            creator: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.Creator? = nil,
            deletedAt: Double? = nil,
            forced: Bool? = nil,
            meta: [String: String]? = nil,
            monorepoManager: String? = nil,
            oidcTokenClaims: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.OidcTokenClaims? = nil,
            previewCommentsEnabled: Bool? = nil,
            readyAt: Double? = nil,
            readySubstate: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.ReadySubstate? = nil,
            requestedAt: Double? = nil,
            target: String? = nil,
            teamId: String? = nil,
            userId: String? = nil,
            withCache: Bool? = nil
        ) {
            self.createdAt = createdAt
            self.createdIn = createdIn
            self.deploymentHostname = deploymentHostname
            self.id = id
            self.name = name
            self.plan = plan
            self.`private` = `private`
            self.readyState = readyState
            self.url = url
            self.alias = alias
            self.aliasAssigned = aliasAssigned
            self.aliasError = aliasError
            self.aliasFinal = aliasFinal
            self.automaticAliases = automaticAliases
            self.branchMatcher = branchMatcher
            self.buildingAt = buildingAt
            self.builds = builds
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.creator = creator
            self.deletedAt = deletedAt
            self.forced = forced
            self.meta = meta
            self.monorepoManager = monorepoManager
            self.oidcTokenClaims = oidcTokenClaims
            self.previewCommentsEnabled = previewCommentsEnabled
            self.readyAt = readyAt
            self.readySubstate = readySubstate
            self.requestedAt = requestedAt
            self.target = target
            self.teamId = teamId
            self.userId = userId
            self.withCache = withCache
            self.type = .lambdas
        }

        private init(
            createdAt: Double,
            createdIn: String,
            deploymentHostname: String,
            id: String,
            name: String,
            plan: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.Plan,
            private: Bool,
            readyState: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.ReadyState,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.TypeValue,
            url: String,
            alias: [String]?,
            aliasAssigned: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.AliasAssigned?,
            aliasError: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.AliasError?,
            aliasFinal: String?,
            automaticAliases: [String]?,
            branchMatcher: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.BranchMatcher?,
            buildingAt: Double?,
            builds: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.Builds]?,
            checksConclusion: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.ChecksConclusion?,
            checksState: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.ChecksState?,
            connectBuildsEnabled: Bool?,
            connectConfigurationId: String?,
            creator: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.Creator?,
            deletedAt: Double?,
            forced: Bool?,
            meta: [String: String]?,
            monorepoManager: String?,
            oidcTokenClaims: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.OidcTokenClaims?,
            previewCommentsEnabled: Bool?,
            readyAt: Double?,
            readySubstate: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment.ReadySubstate?,
            requestedAt: Double?,
            target: String?,
            teamId: String?,
            userId: String?,
            withCache: Bool?
        ) {
            self.createdAt = createdAt
            self.createdIn = createdIn
            self.deploymentHostname = deploymentHostname
            self.id = id
            self.name = name
            self.plan = plan
            self.`private` = `private`
            self.readyState = readyState
            self.type = type
            self.url = url
            self.alias = alias
            self.aliasAssigned = aliasAssigned
            self.aliasError = aliasError
            self.aliasFinal = aliasFinal
            self.automaticAliases = automaticAliases
            self.branchMatcher = branchMatcher
            self.buildingAt = buildingAt
            self.builds = builds
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.creator = creator
            self.deletedAt = deletedAt
            self.forced = forced
            self.meta = meta
            self.monorepoManager = monorepoManager
            self.oidcTokenClaims = oidcTokenClaims
            self.previewCommentsEnabled = previewCommentsEnabled
            self.readyAt = readyAt
            self.readySubstate = readySubstate
            self.requestedAt = requestedAt
            self.target = target
            self.teamId = teamId
            self.userId = userId
            self.withCache = withCache
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias {
    public enum Environment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case staging
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ConnectConfigurations.EnvId.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ConnectConfigurations.EnvId {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ConnectConfigurations.EnvId.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ConnectConfigurations.EnvId.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ConnectConfigurations.EnvId {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ConnectConfigurations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Aws: Hashable, Sendable, JSON.Coded {
        @Named("subnetIds")
        public var subnetIds: [String]
        @Named("securityGroupId")
        public var securityGroupId: String?

        public init(subnetIds: [String], securityGroupId: String? = nil) {
            self.subnetIds = subnetIds
            self.securityGroupId = securityGroupId
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ConnectConfigurations {
    public enum EnvId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ConnectConfigurations.EnvId.Choice)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via.App.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via.App {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppValue: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("clientId")
        public var clientId: String?

        public init(id: String, clientId: String? = nil) {
            self.id = id
            self.clientId = clientId
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via.App {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via.Integration.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via.Integration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationValue: Hashable, Sendable, JSON.Coded {
        @Named("configurationId")
        public var configurationId: String
        @Named("integrationId")
        public var integrationId: String

        public init(configurationId: String, integrationId: String) {
            self.configurationId = configurationId
            self.integrationId = integrationId
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via.Integration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("app") {
                    return .app(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via.App.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("integration") {
                    return .integration(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via.Integration.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .app(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via.App.coder.json(value)
                case .integration(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via.Integration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var app: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via.App.AppValue
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via.App.TypeValue

        public init(app: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via.App.AppValue) {
            self.app = app
            self.type = .app
        }

        private init(
            app: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via.App.AppValue,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via.App.TypeValue
        ) {
            self.app = app
            self.type = type
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        public var integration: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via.Integration.IntegrationValue
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via.Integration.TypeValue

        public init(integration: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via.Integration.IntegrationValue) {
            self.integration = integration
            self.type = .integration
        }

        private init(
            integration: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via.Integration.IntegrationValue,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via.Integration.TypeValue
        ) {
            self.integration = integration
            self.type = type
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User {
    public enum Via: Hashable, Sendable, JSON.Coded {
        indirect case app(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via.App)
        indirect case integration(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via.Integration)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserValue: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.Project.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.Project {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectValue: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.Project {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case project
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.App.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.App {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppValue: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("clientId")
        public var clientId: String?

        public init(id: String, clientId: String? = nil) {
            self.id = id
            self.clientId = clientId
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.App {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.Integration.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.Integration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationValue: Hashable, Sendable, JSON.Coded {
        @Named("configurationId")
        public var configurationId: String
        @Named("integrationId")
        public var integrationId: String

        public init(configurationId: String, integrationId: String) {
            self.configurationId = configurationId
            self.integrationId = integrationId
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.Integration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.System.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.System {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("user") { return .user(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("project") {
                    return .project(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.Project.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("app") { return .app(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.App.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("integration") {
                    return .integration(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.Integration.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("system") {
                    return .system(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.System.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.coder.json(value)
                case .project(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.Project.coder.json(value)
                case .app(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.App.coder.json(value)
                case .integration(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.Integration.coder.json(value)
                case .system(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.System.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator {
    @Coded(keys: .snake)
    public struct User: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.TypeValue
        public var user: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.UserValue
        public var via: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via?

        public init(
            user: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.UserValue,
            via: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via? = nil
        ) {
            self.user = user
            self.via = via
            self.type = .user
        }

        private init(
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.TypeValue,
            user: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.UserValue,
            via: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User.Via?
        ) {
            self.type = type
            self.user = user
            self.via = via
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var project: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.Project.ProjectValue
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.Project.TypeValue

        public init(project: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.Project.ProjectValue) {
            self.project = project
            self.type = .project
        }

        private init(
            project: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.Project.ProjectValue,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.Project.TypeValue
        ) {
            self.project = project
            self.type = type
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var app: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.App.AppValue
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.App.TypeValue

        public init(app: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.App.AppValue) {
            self.app = app
            self.type = .app
        }

        private init(
            app: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.App.AppValue,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.App.TypeValue
        ) {
            self.app = app
            self.type = type
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        public var integration: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.Integration.IntegrationValue
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.Integration.TypeValue

        public init(integration: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.Integration.IntegrationValue) {
            self.integration = integration
            self.type = .integration
        }

        private init(
            integration: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.Integration.IntegrationValue,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.Integration.TypeValue
        ) {
            self.integration = integration
            self.type = type
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct System: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.System.TypeValue

        public init() {
            self.type = .system
        }

        private init(type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.System.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Crons {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Definitions: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var path: String
        public var schedule: String
        public var description: String?
        @Named("hostInferred")
        public var hostInferred: Bool?
        public var source: String?

        public init(host: String, path: String, schedule: String, description: String? = nil, hostInferred: Bool? = nil, source: String? = nil) {
            self.host = host
            self.path = path
            self.schedule = schedule
            self.description = description
            self.hostInferred = hostInferred
            self.source = source
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.CustomEnvironments.BranchMatcher.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "endsWith": .endsWith
            case "equals": .equals
            case "startsWith": .startsWith
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .endsWith: "endsWith"
        case .equals: "equals"
        case .startsWith: "startsWith"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.CustomEnvironments.BranchMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endsWith
        case equals
        case startsWith
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.CustomEnvironments.Domains {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verification: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var reason: String
        public var type: String
        public var value: String

        public init(domain: String, reason: String, type: String, value: String) {
            self.domain = domain
            self.reason = reason
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.CustomEnvironments.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "development": .development
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .development: "development"
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.CustomEnvironments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchMatcher: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.CustomEnvironments.BranchMatcher.TypeValue

        public init(pattern: String, type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.CustomEnvironments.BranchMatcher.TypeValue) {
            self.pattern = pattern
            self.type = type
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.CustomEnvironments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        @Named("apexName")
        public var apexName: String
        public var name: String
        @Named("projectId")
        public var projectId: String
        public var verified: Bool
        @Named("createdAt")
        public var createdAt: Double?
        @Named("customEnvironmentId")
        public var customEnvironmentId: String?
        @Named("gitBranch")
        public var gitBranch: String?
        public var redirect: String?
        @Named("redirectStatusCode")
        public var redirectStatusCode: Double?
        @Named("updatedAt")
        public var updatedAt: Double?
        public var verification: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.CustomEnvironments.Domains.Verification]?

        public init(
            apexName: String,
            name: String,
            projectId: String,
            verified: Bool,
            createdAt: Double? = nil,
            customEnvironmentId: String? = nil,
            gitBranch: String? = nil,
            redirect: String? = nil,
            redirectStatusCode: Double? = nil,
            updatedAt: Double? = nil,
            verification: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.CustomEnvironments.Domains.Verification]? = nil
        ) {
            self.apexName = apexName
            self.name = name
            self.projectId = projectId
            self.verified = verified
            self.createdAt = createdAt
            self.customEnvironmentId = customEnvironmentId
            self.gitBranch = gitBranch
            self.redirect = redirect
            self.redirectStatusCode = redirectStatusCode
            self.updatedAt = updatedAt
            self.verification = verification
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.CustomEnvironments {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildMachine.Architecture {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "arm64": .arm64
            case "x86_64": .x8664
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arm64: "arm64"
        case .x8664: "x86_64"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildMachine {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arm64
        case x8664
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildMachineElasticReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "basic-floor": .basicFloor
            case "build-timeout-failure": .buildTimeoutFailure
            case "enospc-failure": .enospcFailure
            case "enterprise-floor": .enterpriseFloor
            case "high-peak-disk": .highPeakDisk
            case "high-peak-memory": .highPeakMemory
            case "long-build-duration": .longBuildDuration
            case "low-utilization": .lowUtilization
            case "oom-failure": .oomFailure
            case "short-build-duration": .shortBuildDuration
            case "sustained-high-cpu": .sustainedHighCpu
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basicFloor: "basic-floor"
        case .buildTimeoutFailure: "build-timeout-failure"
        case .enospcFailure: "enospc-failure"
        case .enterpriseFloor: "enterprise-floor"
        case .highPeakDisk: "high-peak-disk"
        case .highPeakMemory: "high-peak-memory"
        case .longBuildDuration: "long-build-duration"
        case .lowUtilization: "low-utilization"
        case .oomFailure: "oom-failure"
        case .shortBuildDuration: "short-build-duration"
        case .sustainedHighCpu: "sustained-high-cpu"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildMachineElasticTransition.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "downgrade": .downgrade
            case "upgrade": .upgrade
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .downgrade: "downgrade"
        case .upgrade: "upgrade"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildMachineElasticTransition {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case downgrade
        case upgrade
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildMachineSelection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "elastic": .elastic
            case "fixed": .fixed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .elastic: "elastic"
        case .fixed: "fixed"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildQueue.Configuration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SKIP_NAMESPACE_QUEUE": .skipNamespaceQueue
            case "WAIT_FOR_NAMESPACE_QUEUE": .waitForNamespaceQueue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .skipNamespaceQueue: "SKIP_NAMESPACE_QUEUE"
        case .waitForNamespaceQueue: "WAIT_FOR_NAMESPACE_QUEUE"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildQueue {
    public enum Configuration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skipNamespaceQueue
        case waitForNamespaceQueue
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine.Standard.Label {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine.Standard {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case standard
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine.Enhanced.Label {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine.Enhanced {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enhanced
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2.Label {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2 {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _14Cpu28Gb = "14cpu-28gb"
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine.Turbo.Label {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine.Turbo {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case turbo
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["label"] == .string("standard") {
                    return .standard(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine.Standard.coder.parse(json: json))
                }
                if json.isObject && json["label"] == .string("enhanced") {
                    return .enhanced(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine.Enhanced.coder.parse(json: json))
                }
                if json.isObject && json["label"] == .string("14cpu-28gb") {
                    return ._14Cpu28Gb(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2.coder.parse(json: json))
                }
                if json.isObject && json["label"] == .string("turbo") {
                    return .turbo(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine.Turbo.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .standard(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine.Standard.coder.json(value)
                case .enhanced(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine.Enhanced.coder.json(value)
                case ._14Cpu28Gb(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2.coder.json(value)
                case .turbo(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine.Turbo.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Standard: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine.Standard.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = .standard
        }

        private init(cores: Double, label: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine.Standard.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enhanced: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine.Enhanced.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = .enhanced
        }

        private init(cores: Double, label: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine.Enhanced.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct _14Cpu28Gb2: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = ._14Cpu28Gb
        }

        private init(cores: Double, label: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Turbo: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine.Turbo.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = .turbo
        }

        private init(cores: Double, label: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine.Turbo.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.FunctionDefaultMemoryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "performance": .performance
            case "performance_xl": .performanceXl
            case "standard": .standard
            case "standard_legacy": .standardLegacy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .performance: "performance"
        case .performanceXl: "performance_xl"
        case .standard: "standard"
        case .standardLegacy: "standard_legacy"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildMachineType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "basic": .basic
            case "elastic": .elastic
            case "enhanced": .enhanced
            case "standard": .standard
            case "turbo": .turbo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basic: "basic"
        case .elastic: "elastic"
        case .enhanced: "enhanced"
        case .standard: "standard"
        case .turbo: "turbo"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildMachine: Hashable, Sendable, JSON.Coded {
        public var architecture: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildMachine.Architecture?

        public init(architecture: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildMachine.Architecture? = nil) {
            self.architecture = architecture
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig {
    public enum BuildMachineElasticReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicFloor
        case buildTimeoutFailure
        case enospcFailure
        case enterpriseFloor
        case highPeakDisk
        case highPeakMemory
        case longBuildDuration
        case lowUtilization
        case oomFailure
        case shortBuildDuration
        case sustainedHighCpu
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildMachineElasticTransition: Hashable, Sendable, JSON.Coded {
        @Named("algorithmVersion")
        public var algorithmVersion: String
        public var at: Double
        public var direction: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildMachineElasticTransition.Direction

        public init(
            algorithmVersion: String,
            at: Double,
            direction: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildMachineElasticTransition.Direction
        ) {
            self.algorithmVersion = algorithmVersion
            self.at = at
            self.direction = direction
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig {
    public enum BuildMachineSelection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elastic
        case fixed
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildQueue: Hashable, Sendable, JSON.Coded {
        public var configuration: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildQueue.Configuration?

        public init(configuration: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildQueue.Configuration? = nil) {
            self.configuration = configuration
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig {
    public enum ElasticBuildMachine: Hashable, Sendable, JSON.Coded {
        indirect case standard(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine.Standard)
        indirect case enhanced(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine.Enhanced)
        indirect case _14Cpu28Gb(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2)
        indirect case turbo(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine.Turbo)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig {
    public enum FunctionDefaultMemoryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case performance
        case performanceXl
        case standard
        case standardLegacy
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig {
    public enum BuildMachineType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basic
        case elastic
        case enhanced
        case standard
        case turbo
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments.System.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments.System.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments.System {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments.System {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments.Custom.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments.Custom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("system") {
                    return .system(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments.System.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("custom") {
                    return .custom(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments.Custom.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .system(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments.System.coder.json(value)
                case .custom(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments.Custom.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct System: Hashable, Sendable, JSON.Coded {
        public var target: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments.System.Target
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments.System.TypeValue

        public init(target: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments.System.Target) {
            self.target = target
            self.type = .system
        }

        private init(
            target: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments.System.Target,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments.System.TypeValue
        ) {
            self.target = target
            self.type = type
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        @Named("environmentId")
        public var environmentId: String
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments.Custom.TypeValue

        public init(environmentId: String) {
            self.environmentId = environmentId
            self.type = .custom
        }

        private init(environmentId: String, type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments.Custom.TypeValue) {
            self.environmentId = environmentId
            self.type = type
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Sources {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources {
    public enum Environments: Hashable, Sendable, JSON.Coded {
        indirect case system(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments.System)
        indirect case custom(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments.Custom)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments.System.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments.System.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments.System {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments.System {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments.Custom.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments.Custom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("system") {
                    return .system(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments.System.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("custom") {
                    return .custom(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments.Custom.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .system(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments.System.coder.json(value)
                case .custom(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments.Custom.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct System: Hashable, Sendable, JSON.Coded {
        public var target: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments.System.Target
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments.System.TypeValue

        public init(target: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments.System.Target) {
            self.target = target
            self.type = .system
        }

        private init(
            target: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments.System.Target,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments.System.TypeValue
        ) {
            self.target = target
            self.type = type
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        @Named("environmentId")
        public var environmentId: String
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments.Custom.TypeValue

        public init(environmentId: String) {
            self.environmentId = environmentId
            self.type = .custom
        }

        private init(environmentId: String, type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments.Custom.TypeValue) {
            self.environmentId = environmentId
            self.type = type
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Sources.Org.Provider {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Sources.Org {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Sources.Gitlab.Provider {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Sources.Gitlab {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Sources {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("gitlab") {
                    return .gitlab(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Sources.Gitlab.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["org", "provider"]) {
                    return .org(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Sources.Org.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .org(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Sources.Org.coder.json(value)
                case .gitlab(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Sources.Gitlab.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Sources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Org: Hashable, Sendable, JSON.Coded {
        public var org: String
        public var provider: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Sources.Org.Provider
        public var repo: String?

        public init(org: String, provider: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Sources.Org.Provider, repo: String? = nil) {
            self.org = org
            self.provider = provider
            self.repo = repo
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Sources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab: Hashable, Sendable, JSON.Coded {
        public var namespace: String
        public let provider: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Sources.Gitlab.Provider
        public var project: String?

        public init(namespace: String, project: String? = nil) {
            self.namespace = namespace
            self.project = project
            self.provider = .gitlab
        }

        private init(namespace: String, provider: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Sources.Gitlab.Provider, project: String?) {
            self.namespace = namespace
            self.provider = provider
            self.project = project
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources {
    public enum Environments: Hashable, Sendable, JSON.Coded {
        indirect case system(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments.System)
        indirect case custom(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments.Custom)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources {
    public enum Sources: Hashable, Sendable, JSON.Coded {
        indirect case org(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Sources.Org)
        indirect case gitlab(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Sources.Gitlab)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentSources: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var environments: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments]
        public var sources: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Sources]

        public init(
            enabled: Bool,
            environments: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Environments],
            sources: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources.Sources]
        ) {
            self.enabled = enabled
            self.environments = environments
            self.sources = sources
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitSources: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var environments: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments]
        public var sources: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Sources]

        public init(
            enabled: Bool,
            environments: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Environments],
            sources: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources.Sources]
        ) {
            self.enabled = enabled
            self.environments = environments
            self.sources = sources
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DismissedToasts.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accept": .accept
            case "cancel": .cancel
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accept: "accept"
        case .cancel: "cancel"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DismissedToasts.Value.Object.CurrentValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DismissedToasts.Value.Object.PreviousValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DismissedToasts.Value.Object {
    public enum CurrentValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DismissedToasts.Value.Object {
    public enum PreviousValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DismissedToasts.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["currentValue", "previousValue"]) {
                    return .object(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DismissedToasts.Value.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .object(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DismissedToasts.Value.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DismissedToasts.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("currentValue")
        public var currentValue: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DismissedToasts.Value.Object.CurrentValue
        @Named("previousValue")
        public var previousValue: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DismissedToasts.Value.Object.PreviousValue

        public init(
            currentValue: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DismissedToasts.Value.Object.CurrentValue,
            previousValue: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DismissedToasts.Value.Object.PreviousValue
        ) {
            self.currentValue = currentValue
            self.previousValue = previousValue
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DismissedToasts {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accept
        case cancel
        case delete
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DismissedToasts {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case object(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DismissedToasts.Value.Object)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Expiration {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["lockedAt", "lockedBy"]) {
                    return .lockedAt(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Expiration.LockedAt.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["expiresAt"]) {
                    return .expiresAt(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Expiration.ExpiresAt.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .expiresAt(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Expiration.ExpiresAt.coder.json(value)
                case .lockedAt(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Expiration.LockedAt.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Expiration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpiresAt: Hashable, Sendable, JSON.Coded {
        @Named("expiresAt")
        public var expiresAt: Double

        public init(expiresAt: Double) {
            self.expiresAt = expiresAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Expiration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LockedAt: Hashable, Sendable, JSON.Coded {
        @Named("lockedAt")
        public var lockedAt: Double
        @Named("lockedBy")
        public var lockedBy: String

        public init(lockedAt: Double, lockedBy: String) {
            self.lockedAt = lockedAt
            self.lockedBy = lockedBy
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Framework {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.GitProviderOptions.CreateDeployments {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.GitProviderOptions {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.GitProviderOptions {
    public enum CreateDeployments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Header.Key {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Header.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Header {
    public enum Key: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case xVercelIpCountry = "x-vercel-ip-country"
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Header {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case header
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Header {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var eq: String

        public init(eq: String) {
            self.eq = eq
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Host.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Host {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var eq: String

        public init(eq: String) {
            self.eq = eq
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["key"] == .string("x-vercel-ip-country") && json["type"] == .string("header") {
                    return .header(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Header.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("host") {
                    return .host(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Host.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .header(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Header.coder.json(value)
                case .host(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Host.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Header: Hashable, Sendable, JSON.Coded {
        public let key: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Header.Key
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Header.TypeValue
        public var value: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Header.Value

        public init(value: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Header.Value) {
            self.value = value
            self.key = .xVercelIpCountry
            self.type = .header
        }

        private init(
            key: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Header.Key,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Header.TypeValue,
            value: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Header.Value
        ) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Host.TypeValue
        public var value: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Host.Value

        public init(value: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Host.Value) {
            self.value = value
            self.type = .host
        }

        private init(
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Host.TypeValue,
            value: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Host.Value
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.Mitigate.Action {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.Mitigate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blockLegalCwc = "block_legal_cwc"
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has {
    public enum HasValue: Hashable, Sendable, JSON.Coded {
        indirect case header(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Header)
        indirect case host(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue.Host)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.Mitigate.Action

        public init() {
            self.action = .blockLegalCwc
        }

        private init(action: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.Mitigate.Action) {
            self.action = action
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["src", "status"]) {
                    return .status(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Status.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["has", "mitigate"]) {
                    return .has(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .status(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Status.coder.json(value)
                case .has(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        public var src: String
        public var status: Double
        public var expiry: Double?

        public init(src: String, status: Double, expiry: Double? = nil) {
            self.src = src
            self.status = status
            self.expiry = expiry
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Has: Hashable, Sendable, JSON.Coded {
        public var has: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue]
        public var mitigate: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.Mitigate
        public var src: String?

        public init(
            has: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.HasValue],
            mitigate: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has.Mitigate,
            src: String? = nil
        ) {
            self.has = has
            self.mitigate = mitigate
            self.src = src
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Jobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagDefinitionsPresent: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Jobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthCheck: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Jobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lint: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Jobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MfeConfigPresent: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Jobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Typecheck: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LastAliasRequest.JobStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "in-progress": .inProgress
            case "pending": .pending
            case "skipped": .skipped
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .inProgress: "in-progress"
        case .pending: "pending"
        case .skipped: "skipped"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LastAliasRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "promote": .promote
            case "rollback": .rollback
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .promote: "promote"
        case .rollback: "rollback"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LastAliasRequest {
    public enum JobStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case inProgress
        case pending
        case skipped
        case succeeded
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LastAliasRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promote
        case rollback
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.AliasAssigned {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.BranchMatcher.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "endsWith": .endsWith
            case "equals": .equals
            case "startsWith": .startsWith
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .endsWith: "endsWith"
        case .equals: "equals"
        case .startsWith: "startsWith"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.BranchMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endsWith
        case equals
        case startsWith
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.ChecksConclusion {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.ChecksState {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.Plan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enterprise": .enterprise
            case "hobby": .hobby
            case "pro": .pro
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enterprise: "enterprise"
        case .hobby: "hobby"
        case .pro: "pro"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.ReadyState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "BUILDING": .building
            case "CANCELED": .canceled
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
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .queued: "QUEUED"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.ReadySubstate {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments {
    public enum AliasAssigned: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchMatcher: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.BranchMatcher.TypeValue

        public init(pattern: String, type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.BranchMatcher.TypeValue) {
            self.pattern = pattern
            self.type = type
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Builds: Hashable, Sendable, JSON.Coded {
        public var use: String
        public var dest: String?
        public var src: String?

        public init(use: String, dest: String? = nil, src: String? = nil) {
            self.use = use
            self.dest = dest
            self.src = src
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments {
    public enum ChecksConclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case skipped
        case succeeded
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments {
    public enum ChecksState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case registered
        case running
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var uid: String
        public var username: String
        @Named("githubLogin")
        public var githubLogin: String?
        @Named("gitlabLogin")
        public var gitlabLogin: String?

        public init(email: String, uid: String, username: String, githubLogin: String? = nil, gitlabLogin: String? = nil) {
            self.email = email
            self.uid = uid
            self.username = username
            self.githubLogin = githubLogin
            self.gitlabLogin = gitlabLogin
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcTokenClaims: Hashable, Sendable, JSON.Coded {
        public var aud: String
        public var environment: String
        public var iss: String
        public var owner: String
        public var ownerId: String
        public var project: String
        public var projectId: String
        public var scope: String
        public var sub: String
        public var customEnvironmentId: String?
        public var deploymentId: String?
        public var mfeGroupIds: [String]?
        public var plan: String?
        public var projectTier: String?

        public init(
            aud: String,
            environment: String,
            iss: String,
            owner: String,
            ownerId: String,
            project: String,
            projectId: String,
            scope: String,
            sub: String,
            customEnvironmentId: String? = nil,
            deploymentId: String? = nil,
            mfeGroupIds: [String]? = nil,
            plan: String? = nil,
            projectTier: String? = nil
        ) {
            self.aud = aud
            self.environment = environment
            self.iss = iss
            self.owner = owner
            self.ownerId = ownerId
            self.project = project
            self.projectId = projectId
            self.scope = scope
            self.sub = sub
            self.customEnvironmentId = customEnvironmentId
            self.deploymentId = deploymentId
            self.mfeGroupIds = mfeGroupIds
            self.plan = plan
            self.projectTier = projectTier
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments {
    public enum Plan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case hobby
        case pro
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments {
    public enum ReadyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case building
        case canceled
        case error
        case initializing
        case queued
        case ready
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments {
    public enum ReadySubstate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promoted
        case rolling
        case staged
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lambdas = "LAMBDAS"
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Github.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Github {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var ref: String
        public var url: String
        @Named("createdAt")
        public var createdAt: Double?

        public init(id: String, name: String, ref: String, url: String, createdAt: Double? = nil) {
            self.id = id
            self.name = name
            self.ref = ref
            self.url = url
            self.createdAt = createdAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Github {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.GithubLimited.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.GithubLimited {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var ref: String
        public var url: String
        @Named("createdAt")
        public var createdAt: Double?

        public init(id: String, name: String, ref: String, url: String, createdAt: Double? = nil) {
            self.id = id
            self.name = name
            self.ref = ref
            self.url = url
            self.createdAt = createdAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.GithubLimited {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubLimited = "github-limited"
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.GithubCustomHost.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.GithubCustomHost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var ref: String
        public var url: String
        @Named("createdAt")
        public var createdAt: Double?

        public init(id: String, name: String, ref: String, url: String, createdAt: Double? = nil) {
            self.id = id
            self.name = name
            self.ref = ref
            self.url = url
            self.createdAt = createdAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.GithubCustomHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubCustomHost = "github-custom-host"
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Gitlab.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Gitlab {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var ref: String
        public var url: String
        @Named("createdAt")
        public var createdAt: Double?

        public init(id: String, name: String, ref: String, url: String, createdAt: Double? = nil) {
            self.id = id
            self.name = name
            self.ref = ref
            self.url = url
            self.createdAt = createdAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Gitlab {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Bitbucket.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Bitbucket {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var ref: String
        public var url: String
        @Named("createdAt")
        public var createdAt: Double?

        public init(id: String, name: String, ref: String, url: String, createdAt: Double? = nil) {
            self.id = id
            self.name = name
            self.ref = ref
            self.url = url
            self.createdAt = createdAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Bitbucket {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bitbucket
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.VercelValue.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.VercelValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var ref: String
        public var url: String
        @Named("createdAt")
        public var createdAt: Double?

        public init(id: String, name: String, ref: String, url: String, createdAt: Double? = nil) {
            self.id = id
            self.name = name
            self.ref = ref
            self.url = url
            self.createdAt = createdAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.VercelValue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercel
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.V0.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.V0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var ref: String
        public var url: String
        @Named("createdAt")
        public var createdAt: Double?

        public init(id: String, name: String, ref: String, url: String, createdAt: Double? = nil) {
            self.id = id
            self.name = name
            self.ref = ref
            self.url = url
            self.createdAt = createdAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.V0 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v0
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.CursorOrigin.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.CursorOrigin {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var ref: String
        public var url: String
        @Named("createdAt")
        public var createdAt: Double?

        public init(id: String, name: String, ref: String, url: String, createdAt: Double? = nil) {
            self.id = id
            self.name = name
            self.ref = ref
            self.url = url
            self.createdAt = createdAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.CursorOrigin {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cursorOrigin = "cursor-origin"
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Entire.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Entire {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var ref: String
        public var url: String
        @Named("createdAt")
        public var createdAt: Double?

        public init(id: String, name: String, ref: String, url: String, createdAt: Double? = nil) {
            self.id = id
            self.name = name
            self.ref = ref
            self.url = url
            self.createdAt = createdAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Entire {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entire
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("gitlab") {
                    return .gitlab(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Gitlab.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("bitbucket") {
                    return .bitbucket(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Bitbucket.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("cursor-origin") {
                    return .cursorOrigin(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.CursorOrigin.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("entire") {
                    return .entire(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Entire.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("vercel") {
                    return .vercel(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.VercelValue.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("v0") { return .v0(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.V0.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github-custom-host") {
                    return .githubCustomHost(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.GithubCustomHost.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("github") {
                    return .github(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Github.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("github-limited") {
                    return .githubLimited(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.GithubLimited.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .github(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Github.coder.json(value)
                case .githubLimited(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.GithubLimited.coder.json(value)
                case .githubCustomHost(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.GithubCustomHost.coder.json(value)
                case .gitlab(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Gitlab.coder.json(value)
                case .bitbucket(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Bitbucket.coder.json(value)
                case .vercel(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.VercelValue.coder.json(value)
                case .v0(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.V0.coder.json(value)
                case .cursorOrigin(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.CursorOrigin.coder.json(value)
                case .entire(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Entire.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Github.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Github.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        public var repo: String?
        @Named("repoId")
        public var repoId: Double?
        @Named("repoOwnerId")
        public var repoOwnerId: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Github.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            createdAt: Double? = nil,
            repo: String? = nil,
            repoId: Double? = nil,
            repoOwnerId: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.createdAt = createdAt
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .github
        }

        private init(
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Github.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Github.TypeValue,
            createdAt: Double?,
            repo: String?,
            repoId: Double?,
            repoOwnerId: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.type = type
            self.createdAt = createdAt
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubLimited: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.GithubLimited.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.GithubLimited.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        public var repo: String?
        @Named("repoId")
        public var repoId: Double?
        @Named("repoOwnerId")
        public var repoOwnerId: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.GithubLimited.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            createdAt: Double? = nil,
            repo: String? = nil,
            repoId: Double? = nil,
            repoOwnerId: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.createdAt = createdAt
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .githubLimited
        }

        private init(
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.GithubLimited.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.GithubLimited.TypeValue,
            createdAt: Double?,
            repo: String?,
            repoId: Double?,
            repoOwnerId: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.type = type
            self.createdAt = createdAt
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubCustomHost: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.GithubCustomHost.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var host: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.GithubCustomHost.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        public var repo: String?
        @Named("repoId")
        public var repoId: Double?
        @Named("repoOwnerId")
        public var repoOwnerId: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.GithubCustomHost.DeployHooks],
            gitCredentialId: String,
            host: String,
            org: String,
            productionBranch: String,
            createdAt: Double? = nil,
            repo: String? = nil,
            repoId: Double? = nil,
            repoOwnerId: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.host = host
            self.org = org
            self.productionBranch = productionBranch
            self.createdAt = createdAt
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .githubCustomHost
        }

        private init(
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.GithubCustomHost.DeployHooks],
            gitCredentialId: String,
            host: String,
            org: String,
            productionBranch: String,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.GithubCustomHost.TypeValue,
            createdAt: Double?,
            repo: String?,
            repoId: Double?,
            repoOwnerId: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.host = host
            self.org = org
            self.productionBranch = productionBranch
            self.type = type
            self.createdAt = createdAt
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Gitlab.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        @Named("productionBranch")
        public var productionBranch: String
        @Named("projectId")
        public var projectId: String
        @Named("projectName")
        public var projectName: String
        @Named("projectNamespace")
        public var projectNamespace: String
        @Named("projectNameWithNamespace")
        public var projectNameWithNamespace: String
        @Named("projectUrl")
        public var projectUrl: String
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Gitlab.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        @Named("projectOwnerId")
        public var projectOwnerId: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Gitlab.DeployHooks],
            gitCredentialId: String,
            productionBranch: String,
            projectId: String,
            projectName: String,
            projectNamespace: String,
            projectNameWithNamespace: String,
            projectUrl: String,
            createdAt: Double? = nil,
            projectOwnerId: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.productionBranch = productionBranch
            self.projectId = projectId
            self.projectName = projectName
            self.projectNamespace = projectNamespace
            self.projectNameWithNamespace = projectNameWithNamespace
            self.projectUrl = projectUrl
            self.createdAt = createdAt
            self.projectOwnerId = projectOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .gitlab
        }

        private init(
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Gitlab.DeployHooks],
            gitCredentialId: String,
            productionBranch: String,
            projectId: String,
            projectName: String,
            projectNamespace: String,
            projectNameWithNamespace: String,
            projectUrl: String,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Gitlab.TypeValue,
            createdAt: Double?,
            projectOwnerId: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.productionBranch = productionBranch
            self.projectId = projectId
            self.projectName = projectName
            self.projectNamespace = projectNamespace
            self.projectNameWithNamespace = projectNameWithNamespace
            self.projectUrl = projectUrl
            self.type = type
            self.createdAt = createdAt
            self.projectOwnerId = projectOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bitbucket: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Bitbucket.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var name: String
        public var owner: String
        @Named("productionBranch")
        public var productionBranch: String
        public var slug: String
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Bitbucket.TypeValue
        public var uuid: String
        @Named("workspaceUuid")
        public var workspaceUuid: String
        @Named("createdAt")
        public var createdAt: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Bitbucket.DeployHooks],
            gitCredentialId: String,
            name: String,
            owner: String,
            productionBranch: String,
            slug: String,
            uuid: String,
            workspaceUuid: String,
            createdAt: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.name = name
            self.owner = owner
            self.productionBranch = productionBranch
            self.slug = slug
            self.uuid = uuid
            self.workspaceUuid = workspaceUuid
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .bitbucket
        }

        private init(
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Bitbucket.DeployHooks],
            gitCredentialId: String,
            name: String,
            owner: String,
            productionBranch: String,
            slug: String,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Bitbucket.TypeValue,
            uuid: String,
            workspaceUuid: String,
            createdAt: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.name = name
            self.owner = owner
            self.productionBranch = productionBranch
            self.slug = slug
            self.type = type
            self.uuid = uuid
            self.workspaceUuid = workspaceUuid
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelValue: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.VercelValue.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.VercelValue.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.VercelValue.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            createdAt: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .vercel
        }

        private init(
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.VercelValue.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.VercelValue.TypeValue,
            createdAt: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.type = type
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V0: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.V0.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.V0.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.V0.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            createdAt: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .v0
        }

        private init(
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.V0.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.V0.TypeValue,
            createdAt: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.type = type
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CursorOrigin: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.CursorOrigin.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var owner: String
        @Named("ownerId")
        public var ownerId: String
        @Named("productionBranch")
        public var productionBranch: String
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.CursorOrigin.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.CursorOrigin.DeployHooks],
            gitCredentialId: String,
            owner: String,
            ownerId: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            createdAt: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.owner = owner
            self.ownerId = ownerId
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .cursorOrigin
        }

        private init(
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.CursorOrigin.DeployHooks],
            gitCredentialId: String,
            owner: String,
            ownerId: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.CursorOrigin.TypeValue,
            createdAt: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.owner = owner
            self.ownerId = ownerId
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.type = type
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entire: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Entire.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var owner: String
        @Named("ownerId")
        public var ownerId: String
        @Named("productionBranch")
        public var productionBranch: String
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Entire.TypeValue
        @Named("apiBaseUrl")
        public var apiBaseUrl: String?
        @Named("cloneUrl")
        public var cloneUrl: String?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("entireCloneUrl")
        public var entireCloneUrl: String?
        public var path: String?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Entire.DeployHooks],
            gitCredentialId: String,
            owner: String,
            ownerId: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            apiBaseUrl: String? = nil,
            cloneUrl: String? = nil,
            createdAt: Double? = nil,
            entireCloneUrl: String? = nil,
            path: String? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.owner = owner
            self.ownerId = ownerId
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.apiBaseUrl = apiBaseUrl
            self.cloneUrl = cloneUrl
            self.createdAt = createdAt
            self.entireCloneUrl = entireCloneUrl
            self.path = path
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .entire
        }

        private init(
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Entire.DeployHooks],
            gitCredentialId: String,
            owner: String,
            ownerId: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Entire.TypeValue,
            apiBaseUrl: String?,
            cloneUrl: String?,
            createdAt: Double?,
            entireCloneUrl: String?,
            path: String?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.owner = owner
            self.ownerId = ownerId
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.type = type
            self.apiBaseUrl = apiBaseUrl
            self.cloneUrl = cloneUrl
            self.createdAt = createdAt
            self.entireCloneUrl = entireCloneUrl
            self.path = path
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.Object.Enabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.Object.IsDefaultApp {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.Object {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.Object {
    public enum IsDefaultApp: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.DoNotInheritDefaultAppManagedRules.Enabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.DoNotInheritDefaultAppManagedRules {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.Object2.Enabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.Object2 {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["enabled"] == .bool(true) && json["isDefaultApp"] == .bool(true) {
                    return .object(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.Object.coder.parse(json: json))
                }
                if json.isObject && json["enabled"] == .bool(true) {
                    return .doNotInheritDefaultAppManagedRules(
                        try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.DoNotInheritDefaultAppManagedRules.coder.parse(json: json)
                    )
                }
                if json.isObject && json["enabled"] == .bool(false) {
                    return .object2(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.Object2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.Object.coder.json(value)

                case .doNotInheritDefaultAppManagedRules(let value):
                    try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.DoNotInheritDefaultAppManagedRules.coder.json(value)

                case .object2(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public let enabled: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.Object.Enabled
        @Named("groupIds")
        public var groupIds: [String]
        @Named("isDefaultApp")
        public let isDefaultApp: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.Object.IsDefaultApp
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("defaultRoute")
        public var defaultRoute: String?
        @Named("freeProjectForLegacyLimits")
        public var freeProjectForLegacyLimits: Bool?

        public init(groupIds: [String], updatedAt: Double, defaultRoute: String? = nil, freeProjectForLegacyLimits: Bool? = nil) {
            self.groupIds = groupIds
            self.updatedAt = updatedAt
            self.defaultRoute = defaultRoute
            self.freeProjectForLegacyLimits = freeProjectForLegacyLimits
            self.enabled = .`true`
            self.isDefaultApp = .`true`
        }

        private init(
            enabled: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.Object.Enabled,
            groupIds: [String],
            isDefaultApp: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.Object.IsDefaultApp,
            updatedAt: Double,
            defaultRoute: String?,
            freeProjectForLegacyLimits: Bool?
        ) {
            self.enabled = enabled
            self.groupIds = groupIds
            self.isDefaultApp = isDefaultApp
            self.updatedAt = updatedAt
            self.defaultRoute = defaultRoute
            self.freeProjectForLegacyLimits = freeProjectForLegacyLimits
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoNotInheritDefaultAppManagedRules: Hashable, Sendable, JSON.Coded {
        public let enabled: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.DoNotInheritDefaultAppManagedRules.Enabled
        @Named("groupIds")
        public var groupIds: [String]
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("defaultRoute")
        public var defaultRoute: String?
        @Named("doNotInheritDefaultAppManagedRules")
        public var doNotInheritDefaultAppManagedRules: Bool?
        @Named("doNotRouteWithMicrofrontendsRouting")
        public var doNotRouteWithMicrofrontendsRouting: Bool?
        @Named("freeProjectForLegacyLimits")
        public var freeProjectForLegacyLimits: Bool?
        @Named("inheritStandardProtectionAsAll")
        public var inheritStandardProtectionAsAll: Bool?
        @Named("isDefaultApp")
        public var isDefaultApp: Bool?
        @Named("routeObservabilityToThisProject")
        public var routeObservabilityToThisProject: Bool?

        public init(
            groupIds: [String],
            updatedAt: Double,
            defaultRoute: String? = nil,
            doNotInheritDefaultAppManagedRules: Bool? = nil,
            doNotRouteWithMicrofrontendsRouting: Bool? = nil,
            freeProjectForLegacyLimits: Bool? = nil,
            inheritStandardProtectionAsAll: Bool? = nil,
            isDefaultApp: Bool? = nil,
            routeObservabilityToThisProject: Bool? = nil
        ) {
            self.groupIds = groupIds
            self.updatedAt = updatedAt
            self.defaultRoute = defaultRoute
            self.doNotInheritDefaultAppManagedRules = doNotInheritDefaultAppManagedRules
            self.doNotRouteWithMicrofrontendsRouting = doNotRouteWithMicrofrontendsRouting
            self.freeProjectForLegacyLimits = freeProjectForLegacyLimits
            self.inheritStandardProtectionAsAll = inheritStandardProtectionAsAll
            self.isDefaultApp = isDefaultApp
            self.routeObservabilityToThisProject = routeObservabilityToThisProject
            self.enabled = .`true`
        }

        private init(
            enabled: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.DoNotInheritDefaultAppManagedRules.Enabled,
            groupIds: [String],
            updatedAt: Double,
            defaultRoute: String?,
            doNotInheritDefaultAppManagedRules: Bool?,
            doNotRouteWithMicrofrontendsRouting: Bool?,
            freeProjectForLegacyLimits: Bool?,
            inheritStandardProtectionAsAll: Bool?,
            isDefaultApp: Bool?,
            routeObservabilityToThisProject: Bool?
        ) {
            self.enabled = enabled
            self.groupIds = groupIds
            self.updatedAt = updatedAt
            self.defaultRoute = defaultRoute
            self.doNotInheritDefaultAppManagedRules = doNotInheritDefaultAppManagedRules
            self.doNotRouteWithMicrofrontendsRouting = doNotRouteWithMicrofrontendsRouting
            self.freeProjectForLegacyLimits = freeProjectForLegacyLimits
            self.inheritStandardProtectionAsAll = inheritStandardProtectionAsAll
            self.isDefaultApp = isDefaultApp
            self.routeObservabilityToThisProject = routeObservabilityToThisProject
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public let enabled: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.Object2.Enabled
        @Named("groupIds")
        public var groupIds: [JSON]
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("freeProjectForLegacyLimits")
        public var freeProjectForLegacyLimits: Bool?

        public init(groupIds: [JSON], updatedAt: Double, freeProjectForLegacyLimits: Bool? = nil) {
            self.groupIds = groupIds
            self.updatedAt = updatedAt
            self.freeProjectForLegacyLimits = freeProjectForLegacyLimits
            self.enabled = .`false`
        }

        private init(
            enabled: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.Object2.Enabled,
            groupIds: [JSON],
            updatedAt: Double,
            freeProjectForLegacyLimits: Bool?
        ) {
            self.enabled = enabled
            self.groupIds = groupIds
            self.updatedAt = updatedAt
            self.freeProjectForLegacyLimits = freeProjectForLegacyLimits
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.NodeVersion {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.OidcTokenConfig.IssuerMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "global": .global
            case "team": .team
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "global"
        case .team: "team"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.OidcTokenConfig {
    public enum IssuerMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case team
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.OptionsAllowlist {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Paths: Hashable, Sendable, JSON.Coded {
        public var value: String

        public init(value: String) {
            self.value = value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Passport.DeploymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "all_except_custom_domains": .allExceptCustomDomains
            case "preview": .preview
            case "prod_deployment_urls_and_all_previews": .prodDeploymentUrlsAndAllPreviews
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .allExceptCustomDomains: "all_except_custom_domains"
        case .preview: "preview"
        case .prodDeploymentUrlsAndAllPreviews: "prod_deployment_urls_and_all_previews"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Passport {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.PasswordProtection.DeploymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "all_except_custom_domains": .allExceptCustomDomains
            case "preview": .preview
            case "prod_deployment_urls_and_all_previews": .prodDeploymentUrlsAndAllPreviews
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .allExceptCustomDomains: "all_except_custom_domains"
        case .preview: "preview"
        case .prodDeploymentUrlsAndAllPreviews: "prod_deployment_urls_and_all_previews"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.PasswordProtection {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AccessGroup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Agent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayApiKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayApiKeyBypassAll {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayApiKeyOwnedBySelf {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayApiKeySpendAttribution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayApiKeyZdrExemption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayBudget {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayBudgetOwnedBySelf {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayByokCredentials {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayCredits {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayGuardrails {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayInferenceHooks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayPrivateModels {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayRules {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewaySettings {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayTranscripts {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayTranscriptsSettings {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayVirtualModelConfigs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiTranscriptsFromSelf {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiTranscriptsFromTeam {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AlertRules {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Alerts {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AliasGlobal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AliasProject {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AliasProtectionBypass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Analytics {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AnalyticsSampling {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AnalyticsUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ApiKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ApiKeyAiGateway {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ApiKeyOwnedBySelf {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AuditLog {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Automation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingAddress {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingInformation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingInvoice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingInvoiceEmailRecipient {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingInvoiceLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingPlan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingPurchaseOrder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingRefund {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingTaxId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Blob {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BlobStoreTokenSet {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Budget {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BuildMachine {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BuildMachineDefault {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BulkRedirects {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CacheArtifact {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CacheArtifactUsageEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CiInvocations {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CiLogs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CiRepository {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CodeChecks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CodeOwners {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConcurrentBuilds {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Connect {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnectConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnectConfigurationLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnectLogs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnexClient {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnexClientAccess {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnexClientProject {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnexContact {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnexInstallation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnexToken {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CursorOriginInstallation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DataCacheBillingSettings {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DataCacheNamespace {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DefaultDeploymentProtection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Deployment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentBuildLogs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentCheck {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentCheckPreview {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentCheckReRunFromProductionBranch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentPreview {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentPrivate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentProductionGit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentPromote {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentProtectionException {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentRollback {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentV0 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DesktopDevice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Domain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainAcceptDelegation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainAuthCodes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainCertificate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainCheckConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainMove {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainPurchase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainRecord {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainTransferIn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Drain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Drive {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.EdgeCacheNamespace {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.EdgeConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.EdgeConfigItem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.EdgeConfigSchema {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.EdgeConfigToken {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.EmaSetup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.EndpointVerification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Environments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Event {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.FileUpload {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.FlagsExplorerSubscription {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.GitCredentialGrant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.GithubUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.GitRepository {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ImageOptimizationNewPrice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Integration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationAccount {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationConfigurationProjects {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationConfigurationRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationConfigurationTransfer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationDeploymentAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationLog {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationPullRequest {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationResource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationResourceData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationResourceReplCommand {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationResourceSecrets {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationSSOSession {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationStoreTokenSet {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationStrict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationVercelConfigurationOverride {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IpBlocking {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Job {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.JobGlobal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.KmsIssuer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.KmsProjectGrant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.KmsSignature {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.LogDrain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Logs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.LogsPreset {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MarketplaceBillingData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MarketplaceExperimentationEdgeConfigData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MarketplaceExperimentationItem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MarketplaceFlexCommit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MarketplaceInstallationMember {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MarketplaceInvoice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MarketplaceSettings {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Messageboard {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MessageboardChannel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MessageboardMessage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MessageboardModeration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MessageboardReaction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MessageboardTask {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Monitoring {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MonitoringAlert {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MonitoringChart {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MonitoringQuery {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MonitoringSettings {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationCustomerBudget {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDeploymentFailed {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDomainConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDomainExpire {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDomainMoved {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDomainPurchase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDomainRenewal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDomainTransfer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDomainUnverified {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationMonitoringAlert {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationPaymentFailed {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationPreferences {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationStatementOfReasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationUsageAlert {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Oauth2Application {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Oauth2Connection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ObservabilityConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ObservabilityData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ObservabilityFunnel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ObservabilityNotebook {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OidcFederationPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OnDemandBuild {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OnDemandConcurrency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OpenTelemetryEndpoint {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OptionsAllowlist {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Organization {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OrganizationAdmin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OrganizationDomain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OrganizationMember {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OrganizationTeam {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OwnEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PageIntegrity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PasswordProtection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PasswordProtectionInvoiceItem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PaymentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Perimeter {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PerimeterLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PermissionsValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Postgres {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PostgresDatabase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PostgresDatabasePreview {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PostgresStoreTokenSet {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PreviewDeploymentSuffix {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PrivateCloudAccount {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PrivateLinkEndpoint {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PrivateNpmUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProductionAliasProtectionBypass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProductionShareableLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Project {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectAccessGroup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectAnalyticsSampling {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectAnalyticsUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectCheck {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectCheckRun {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectDeploymentExpiration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectDeploymentHook {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectDeploymentProtectionStrict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectDomain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectDomainCheckConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectDomainMove {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectDomainVerify {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectEnvVars {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectEnvVarsProduction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectEnvVarsUnownedByIntegration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectFlags {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectFlagsOverride {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectFlagsOverrideProduction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectFlagsProduction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectFlagsSdkKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectFromV0 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectIntegrationConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectMember {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectMonitoring {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectOIDCToken {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectPermissions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectProductionBranch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectProtectionBypass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectRollingRelease {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectRoutes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectSetting {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectSupportCase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectSupportCaseComment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectTransfer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectTransferIn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectTransferOut {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectTransferRequest {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProTrialOnboarding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.RateLimit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Redis {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.RedisStoreTokenSet {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.RemoteCaching {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Repository {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SamlConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Schedule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SchedulePayload {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SchedulePayloadPreview {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SchedulePreview {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SeawallConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Secret {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SecurityConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SecurityPlusConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SensitiveEnvironmentVariablePolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Setting {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ShareableLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ShareableLinkStrict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SharedEnvVarConnection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SharedEnvVars {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SharedEnvVarsProduction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SkewProtection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Space {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SpaceRun {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.StoreIsLocked {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.StoreTokenSetSensitive {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.StoreTransfer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SupportCase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SupportCaseComment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Team {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamAccessRequest {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamFellowMembership {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamGitExclusivity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamInvite {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamInviteCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamInviteLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamJoin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamMemberMfaStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamMicrofrontends {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamOwnMembership {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamOwnMembershipDisconnectSAML {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamSudo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamTokenInvalidation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Token {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ToolbarComment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TrustedIps {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TrustedSources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Usage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.UsageCycle {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.User {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.UserConnection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.UserMfaConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.UserPreference {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.UserSudo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.V0Chat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.VcrRepository {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.VercelAppInstallation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.VercelAppInstallationRequest {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.VercelAuth {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.VercelRun {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.VpcPeeringConnection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.WebAnalytics {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.WebAnalyticsPlan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.WebAuthn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Webhook {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.WebhookEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.WorkflowRunData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AccessGroup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Agent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AiGatewayApiKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AiGatewayApiKeyBypassAll: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AiGatewayApiKeyOwnedBySelf: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AiGatewayApiKeySpendAttribution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AiGatewayApiKeyZdrExemption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AiGatewayBudget: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AiGatewayBudgetOwnedBySelf: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AiGatewayByokCredentials: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AiGatewayCredits: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AiGatewayGuardrails: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AiGatewayInferenceHooks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AiGatewayPrivateModels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AiGatewayRules: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AiGatewaySettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AiGatewayTranscripts: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AiGatewayTranscriptsSettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AiGatewayUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AiGatewayVirtualModelConfigs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AiTranscriptsFromSelf: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AiTranscriptsFromTeam: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AlertRules: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Alerts: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AliasGlobal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AliasProject: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AliasProtectionBypass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Analytics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AnalyticsSampling: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AnalyticsUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ApiKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ApiKeyAiGateway: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ApiKeyOwnedBySelf: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum AuditLog: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Automation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum BillingAddress: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum BillingInformation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum BillingInvoice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum BillingInvoiceEmailRecipient: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum BillingInvoiceLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum BillingPlan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum BillingPurchaseOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum BillingRefund: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum BillingTaxId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Blob: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum BlobStoreTokenSet: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Budget: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum BuildMachine: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum BuildMachineDefault: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum BulkRedirects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum CacheArtifact: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum CacheArtifactUsageEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum CiInvocations: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum CiLogs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum CiRepository: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum CodeChecks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum CodeOwners: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ConcurrentBuilds: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Connect: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ConnectConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ConnectConfigurationLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ConnectLogs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ConnexClient: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ConnexClientAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ConnexClientProject: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ConnexContact: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ConnexInstallation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ConnexToken: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum CursorOriginInstallation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DataCacheBillingSettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DataCacheNamespace: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DefaultDeploymentProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Deployment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DeploymentBuildLogs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DeploymentCheck: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DeploymentCheckPreview: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DeploymentCheckReRunFromProductionBranch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DeploymentPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DeploymentPreview: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DeploymentPrivate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DeploymentProductionGit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DeploymentPromote: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DeploymentProtectionException: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DeploymentRollback: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DeploymentV0: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DesktopDevice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Domain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DomainAcceptDelegation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DomainAuthCodes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DomainCertificate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DomainCheckConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DomainMove: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DomainPurchase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DomainRecord: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum DomainTransferIn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Drain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Drive: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum EdgeCacheNamespace: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum EdgeConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum EdgeConfigItem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum EdgeConfigSchema: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum EdgeConfigToken: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum EmaSetup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum EndpointVerification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Event: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum FileUpload: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum FlagsExplorerSubscription: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum GitCredentialGrant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum GithubUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum GitRepository: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ImageOptimizationNewPrice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Integration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum IntegrationAccount: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum IntegrationConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum IntegrationConfigurationProjects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum IntegrationConfigurationRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum IntegrationConfigurationTransfer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum IntegrationDeploymentAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum IntegrationEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum IntegrationLog: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum IntegrationPullRequest: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum IntegrationResource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum IntegrationResourceData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum IntegrationResourceReplCommand: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum IntegrationResourceSecrets: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum IntegrationSSOSession: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum IntegrationStoreTokenSet: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum IntegrationStrict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum IntegrationVercelConfigurationOverride: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum IpBlocking: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Job: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum JobGlobal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum KmsIssuer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum KmsProjectGrant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum KmsSignature: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum LogDrain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Logs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum LogsPreset: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum MarketplaceBillingData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum MarketplaceExperimentationEdgeConfigData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum MarketplaceExperimentationItem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum MarketplaceFlexCommit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum MarketplaceInstallationMember: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum MarketplaceInvoice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum MarketplaceSettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Messageboard: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum MessageboardChannel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum MessageboardMessage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum MessageboardModeration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum MessageboardReaction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum MessageboardTask: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Monitoring: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum MonitoringAlert: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum MonitoringChart: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum MonitoringQuery: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum MonitoringSettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum NotificationCustomerBudget: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum NotificationDeploymentFailed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum NotificationDomainConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum NotificationDomainExpire: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum NotificationDomainMoved: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum NotificationDomainPurchase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum NotificationDomainRenewal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum NotificationDomainTransfer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum NotificationDomainUnverified: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum NotificationMonitoringAlert: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum NotificationPaymentFailed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum NotificationPreferences: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum NotificationStatementOfReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum NotificationUsageAlert: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Oauth2Application: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Oauth2Connection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ObservabilityConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ObservabilityData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ObservabilityFunnel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ObservabilityNotebook: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum OidcFederationPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum OnDemandBuild: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum OnDemandConcurrency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum OpenTelemetryEndpoint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum OptionsAllowlist: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Organization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum OrganizationAdmin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum OrganizationDomain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum OrganizationMember: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum OrganizationTeam: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum OwnEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum PageIntegrity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum PasswordProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum PasswordProtectionInvoiceItem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum PaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Perimeter: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum PerimeterLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum PermissionsValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Postgres: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum PostgresDatabase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum PostgresDatabasePreview: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum PostgresStoreTokenSet: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum PreviewDeploymentSuffix: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum PrivateCloudAccount: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum PrivateLinkEndpoint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum PrivateNpmUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProductionAliasProtectionBypass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProductionShareableLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Project: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectAccessGroup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectAnalyticsSampling: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectAnalyticsUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectCheck: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectCheckRun: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectDeploymentExpiration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectDeploymentHook: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectDeploymentProtectionStrict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectDomain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectDomainCheckConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectDomainMove: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectDomainVerify: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectEnvVars: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectEnvVarsProduction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectEnvVarsUnownedByIntegration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectFlags: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectFlagsOverride: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectFlagsOverrideProduction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectFlagsProduction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectFlagsSdkKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectFromV0: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectIntegrationConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectMember: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectMonitoring: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectOIDCToken: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectPermissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectProductionBranch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectProtectionBypass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectRollingRelease: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectRoutes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectSetting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectSupportCase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectSupportCaseComment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectTransfer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectTransferIn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectTransferOut: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectTransferRequest: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProjectUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ProTrialOnboarding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum RateLimit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Redis: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum RedisStoreTokenSet: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum RemoteCaching: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Repository: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum SamlConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Schedule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum SchedulePayload: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum SchedulePayloadPreview: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum SchedulePreview: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum SeawallConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Secret: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum SecurityConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum SecurityPlusConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum SensitiveEnvironmentVariablePolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Setting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ShareableLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ShareableLinkStrict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum SharedEnvVarConnection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum SharedEnvVars: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum SharedEnvVarsProduction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum SkewProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Space: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum SpaceRun: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum StoreIsLocked: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum StoreTokenSetSensitive: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum StoreTransfer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum SupportCase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum SupportCaseComment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Team: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum TeamAccessRequest: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum TeamFellowMembership: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum TeamGitExclusivity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum TeamInvite: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum TeamInviteCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum TeamInviteLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum TeamJoin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum TeamMemberMfaStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum TeamMicrofrontends: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum TeamOwnMembership: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum TeamOwnMembershipDisconnectSAML: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum TeamSudo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum TeamTokenInvalidation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Token: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum ToolbarComment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum TrustedIps: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum TrustedSources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Usage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum UsageCycle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum User: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum UserConnection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum UserMfaConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum UserPreference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum UserSudo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum V0Chat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum VcrRepository: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum VercelAppInstallation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum VercelAppInstallationRequest: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum VercelAuth: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum VercelRun: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum VpcPeeringConnection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum WebAnalytics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum WebAnalyticsPlan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum WebAuthn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum Webhook: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum WebhookEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions {
    public enum WorkflowRunData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass.IntegrationAutomationBypass.Scope {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass.IntegrationAutomationBypass {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAutomationBypass = "integration-automation-bypass"
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass.AppAutomationBypass.Scope {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass.AppAutomationBypass {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appAutomationBypass = "app-automation-bypass"
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass.AutomationBypass.Scope {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass.AutomationBypass {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case automationBypass = "automation-bypass"
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["scope"] == .string("integration-automation-bypass") {
                    return .integrationAutomationBypass(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass.IntegrationAutomationBypass.coder.parse(json: json))
                }
                if json.isObject && json["scope"] == .string("app-automation-bypass") {
                    return .appAutomationBypass(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass.AppAutomationBypass.coder.parse(json: json))
                }
                if json.isObject && json["scope"] == .string("automation-bypass") {
                    return .automationBypass(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass.AutomationBypass.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integrationAutomationBypass(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass.IntegrationAutomationBypass.coder.json(value)
                case .appAutomationBypass(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass.AppAutomationBypass.coder.json(value)
                case .automationBypass(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass.AutomationBypass.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationAutomationBypass: Hashable, Sendable, JSON.Coded {
        @Named("configurationId")
        public var configurationId: String
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        @Named("integrationId")
        public var integrationId: String
        public let scope: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass.IntegrationAutomationBypass.Scope

        public init(configurationId: String, createdAt: Double, createdBy: String, integrationId: String) {
            self.configurationId = configurationId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.integrationId = integrationId
            self.scope = .integrationAutomationBypass
        }

        private init(
            configurationId: String,
            createdAt: Double,
            createdBy: String,
            integrationId: String,
            scope: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass.IntegrationAutomationBypass.Scope
        ) {
            self.configurationId = configurationId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.integrationId = integrationId
            self.scope = scope
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppAutomationBypass: Hashable, Sendable, JSON.Coded {
        @Named("appId")
        public var appId: String
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public let scope: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass.AppAutomationBypass.Scope

        public init(appId: String, createdAt: Double, createdBy: String) {
            self.appId = appId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = .appAutomationBypass
        }

        private init(appId: String, createdAt: Double, createdBy: String, scope: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass.AppAutomationBypass.Scope) {
            self.appId = appId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = scope
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationBypass: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public let scope: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass.AutomationBypass.Scope
        @Named("isEnvVar")
        public var isEnvVar: Bool?
        public var note: String?

        public init(createdAt: Double, createdBy: String, isEnvVar: Bool? = nil, note: String? = nil) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.isEnvVar = isEnvVar
            self.note = note
            self.scope = .automationBypass
        }

        private init(
            createdAt: Double,
            createdBy: String,
            scope: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass.AutomationBypass.Scope,
            isEnvVar: Bool?,
            note: String?
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = scope
            self.isEnvVar = isEnvVar
            self.note = note
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxUrls: Hashable, Sendable, JSON.Coded {
        @Named("inheritDeploymentProtection")
        public var inheritDeploymentProtection: Bool?

        public init(inheritDeploymentProtection: Bool? = nil) {
            self.inheritDeploymentProtection = inheritDeploymentProtection
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildMachine.Architecture {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "arm64": .arm64
            case "x86_64": .x8664
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arm64: "arm64"
        case .x8664: "x86_64"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildMachine {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arm64
        case x8664
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildMachineElasticReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "basic-floor": .basicFloor
            case "build-timeout-failure": .buildTimeoutFailure
            case "enospc-failure": .enospcFailure
            case "enterprise-floor": .enterpriseFloor
            case "high-peak-disk": .highPeakDisk
            case "high-peak-memory": .highPeakMemory
            case "long-build-duration": .longBuildDuration
            case "low-utilization": .lowUtilization
            case "oom-failure": .oomFailure
            case "short-build-duration": .shortBuildDuration
            case "sustained-high-cpu": .sustainedHighCpu
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basicFloor: "basic-floor"
        case .buildTimeoutFailure: "build-timeout-failure"
        case .enospcFailure: "enospc-failure"
        case .enterpriseFloor: "enterprise-floor"
        case .highPeakDisk: "high-peak-disk"
        case .highPeakMemory: "high-peak-memory"
        case .longBuildDuration: "long-build-duration"
        case .lowUtilization: "low-utilization"
        case .oomFailure: "oom-failure"
        case .shortBuildDuration: "short-build-duration"
        case .sustainedHighCpu: "sustained-high-cpu"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildMachineElasticTransition.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "downgrade": .downgrade
            case "upgrade": .upgrade
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .downgrade: "downgrade"
        case .upgrade: "upgrade"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildMachineElasticTransition {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case downgrade
        case upgrade
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildMachineSelection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "elastic": .elastic
            case "fixed": .fixed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .elastic: "elastic"
        case .fixed: "fixed"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildQueue.Configuration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SKIP_NAMESPACE_QUEUE": .skipNamespaceQueue
            case "WAIT_FOR_NAMESPACE_QUEUE": .waitForNamespaceQueue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .skipNamespaceQueue: "SKIP_NAMESPACE_QUEUE"
        case .waitForNamespaceQueue: "WAIT_FOR_NAMESPACE_QUEUE"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildQueue {
    public enum Configuration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skipNamespaceQueue
        case waitForNamespaceQueue
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine.Standard.Label {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine.Standard {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case standard
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine.Enhanced.Label {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine.Enhanced {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enhanced
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine._14Cpu28Gb2.Label {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine._14Cpu28Gb2 {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _14Cpu28Gb = "14cpu-28gb"
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine.Turbo.Label {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine.Turbo {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case turbo
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["label"] == .string("standard") {
                    return .standard(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine.Standard.coder.parse(json: json))
                }
                if json.isObject && json["label"] == .string("enhanced") {
                    return .enhanced(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine.Enhanced.coder.parse(json: json))
                }
                if json.isObject && json["label"] == .string("14cpu-28gb") {
                    return ._14Cpu28Gb(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine._14Cpu28Gb2.coder.parse(json: json))
                }
                if json.isObject && json["label"] == .string("turbo") {
                    return .turbo(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine.Turbo.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .standard(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine.Standard.coder.json(value)
                case .enhanced(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine.Enhanced.coder.json(value)
                case ._14Cpu28Gb(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine._14Cpu28Gb2.coder.json(value)
                case .turbo(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine.Turbo.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Standard: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine.Standard.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = .standard
        }

        private init(cores: Double, label: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine.Standard.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enhanced: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine.Enhanced.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = .enhanced
        }

        private init(cores: Double, label: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine.Enhanced.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct _14Cpu28Gb2: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine._14Cpu28Gb2.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = ._14Cpu28Gb
        }

        private init(cores: Double, label: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine._14Cpu28Gb2.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Turbo: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine.Turbo.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = .turbo
        }

        private init(cores: Double, label: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine.Turbo.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.FunctionDefaultMemoryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "performance": .performance
            case "performance_xl": .performanceXl
            case "standard": .standard
            case "standard_legacy": .standardLegacy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .performance: "performance"
        case .performanceXl: "performance_xl"
        case .standard: "standard"
        case .standardLegacy: "standard_legacy"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildMachineType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "basic": .basic
            case "elastic": .elastic
            case "enhanced": .enhanced
            case "standard": .standard
            case "turbo": .turbo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basic: "basic"
        case .elastic: "elastic"
        case .enhanced: "enhanced"
        case .standard: "standard"
        case .turbo: "turbo"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildMachine: Hashable, Sendable, JSON.Coded {
        public var architecture: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildMachine.Architecture?

        public init(architecture: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildMachine.Architecture? = nil) {
            self.architecture = architecture
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig {
    public enum BuildMachineElasticReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicFloor
        case buildTimeoutFailure
        case enospcFailure
        case enterpriseFloor
        case highPeakDisk
        case highPeakMemory
        case longBuildDuration
        case lowUtilization
        case oomFailure
        case shortBuildDuration
        case sustainedHighCpu
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildMachineElasticTransition: Hashable, Sendable, JSON.Coded {
        @Named("algorithmVersion")
        public var algorithmVersion: String
        public var at: Double
        public var direction: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildMachineElasticTransition.Direction

        public init(algorithmVersion: String, at: Double, direction: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildMachineElasticTransition.Direction) {
            self.algorithmVersion = algorithmVersion
            self.at = at
            self.direction = direction
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig {
    public enum BuildMachineSelection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elastic
        case fixed
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildQueue: Hashable, Sendable, JSON.Coded {
        public var configuration: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildQueue.Configuration?

        public init(configuration: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildQueue.Configuration? = nil) {
            self.configuration = configuration
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig {
    public enum ElasticBuildMachine: Hashable, Sendable, JSON.Coded {
        indirect case standard(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine.Standard)
        indirect case enhanced(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine.Enhanced)
        indirect case _14Cpu28Gb(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine._14Cpu28Gb2)
        indirect case turbo(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine.Turbo)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig {
    public enum FunctionDefaultMemoryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case performance
        case performanceXl
        case standard
        case standardLegacy
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig {
    public enum BuildMachineType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basic
        case elastic
        case enhanced
        case standard
        case turbo
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via.App.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via.App {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppValue: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("clientId")
        public var clientId: String?

        public init(id: String, clientId: String? = nil) {
            self.id = id
            self.clientId = clientId
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via.App {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via.Integration.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via.Integration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationValue: Hashable, Sendable, JSON.Coded {
        @Named("configurationId")
        public var configurationId: String
        @Named("integrationId")
        public var integrationId: String

        public init(configurationId: String, integrationId: String) {
            self.configurationId = configurationId
            self.integrationId = integrationId
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via.Integration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("app") {
                    return .app(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via.App.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("integration") {
                    return .integration(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via.Integration.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .app(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via.App.coder.json(value)
                case .integration(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via.Integration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var app: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via.App.AppValue
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via.App.TypeValue

        public init(app: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via.App.AppValue) {
            self.app = app
            self.type = .app
        }

        private init(
            app: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via.App.AppValue,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via.App.TypeValue
        ) {
            self.app = app
            self.type = type
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        public var integration: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via.Integration.IntegrationValue
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via.Integration.TypeValue

        public init(integration: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via.Integration.IntegrationValue) {
            self.integration = integration
            self.type = .integration
        }

        private init(
            integration: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via.Integration.IntegrationValue,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via.Integration.TypeValue
        ) {
            self.integration = integration
            self.type = type
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User {
    public enum Via: Hashable, Sendable, JSON.Coded {
        indirect case app(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via.App)
        indirect case integration(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via.Integration)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserValue: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.Project.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.Project {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectValue: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.Project {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case project
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.App.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.App {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppValue: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("clientId")
        public var clientId: String?

        public init(id: String, clientId: String? = nil) {
            self.id = id
            self.clientId = clientId
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.App {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.Integration.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.Integration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationValue: Hashable, Sendable, JSON.Coded {
        @Named("configurationId")
        public var configurationId: String
        @Named("integrationId")
        public var integrationId: String

        public init(configurationId: String, integrationId: String) {
            self.configurationId = configurationId
            self.integrationId = integrationId
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.Integration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.System.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.System {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("user") {
                    return .user(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("project") {
                    return .project(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.Project.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("app") {
                    return .app(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.App.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("integration") {
                    return .integration(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.Integration.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("system") {
                    return .system(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.System.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.coder.json(value)
                case .project(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.Project.coder.json(value)
                case .app(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.App.coder.json(value)
                case .integration(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.Integration.coder.json(value)
                case .system(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.System.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal {
    @Coded(keys: .snake)
    public struct User: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.TypeValue
        public var user: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.UserValue
        public var via: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via?

        public init(
            user: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.UserValue,
            via: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via? = nil
        ) {
            self.user = user
            self.via = via
            self.type = .user
        }

        private init(
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.TypeValue,
            user: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.UserValue,
            via: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User.Via?
        ) {
            self.type = type
            self.user = user
            self.via = via
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var project: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.Project.ProjectValue
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.Project.TypeValue

        public init(project: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.Project.ProjectValue) {
            self.project = project
            self.type = .project
        }

        private init(
            project: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.Project.ProjectValue,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.Project.TypeValue
        ) {
            self.project = project
            self.type = type
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var app: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.App.AppValue
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.App.TypeValue

        public init(app: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.App.AppValue) {
            self.app = app
            self.type = .app
        }

        private init(
            app: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.App.AppValue,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.App.TypeValue
        ) {
            self.app = app
            self.type = type
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        public var integration: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.Integration.IntegrationValue
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.Integration.TypeValue

        public init(integration: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.Integration.IntegrationValue) {
            self.integration = integration
            self.type = .integration
        }

        private init(
            integration: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.Integration.IntegrationValue,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.Integration.TypeValue
        ) {
            self.integration = integration
            self.type = type
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct System: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.System.TypeValue

        public init() {
            self.type = .system
        }

        private init(type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.System.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription {
    public enum Principal: Hashable, Sendable, JSON.Coded {
        indirect case user(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.User)
        indirect case project(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.Project)
        indirect case app(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.App)
        indirect case integration(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.Integration)
        indirect case system(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal.System)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollingRelease {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stages: Hashable, Sendable, JSON.Coded {
        @Named("targetPercentage")
        public var targetPercentage: Double
        public var duration: Double?
        @Named("linearShift")
        public var linearShift: Bool?
        @Named("requireApproval")
        public var requireApproval: Bool?

        public init(targetPercentage: Double, duration: Double? = nil, linearShift: Bool? = nil, requireApproval: Bool? = nil) {
            self.targetPercentage = targetPercentage
            self.duration = duration
            self.linearShift = linearShift
            self.requireApproval = requireApproval
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Sandbox.FailoverRegions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "arn1": .arn1
            case "bom1": .bom1
            case "cdg1": .cdg1
            case "cle1": .cle1
            case "cpt1": .cpt1
            case "dub1": .dub1
            case "fra1": .fra1
            case "gru1": .gru1
            case "hkg1": .hkg1
            case "hnd1": .hnd1
            case "iad1": .iad1
            case "icn1": .icn1
            case "kix1": .kix1
            case "lhr1": .lhr1
            case "pdx1": .pdx1
            case "sfo1": .sfo1
            case "sin1": .sin1
            case "syd1": .syd1
            case "yul1": .yul1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arn1: "arn1"
        case .bom1: "bom1"
        case .cdg1: "cdg1"
        case .cle1: "cle1"
        case .cpt1: "cpt1"
        case .dub1: "dub1"
        case .fra1: "fra1"
        case .gru1: "gru1"
        case .hkg1: "hkg1"
        case .hnd1: "hnd1"
        case .iad1: "iad1"
        case .icn1: "icn1"
        case .kix1: "kix1"
        case .lhr1: "lhr1"
        case .pdx1: "pdx1"
        case .sfo1: "sfo1"
        case .sin1: "sin1"
        case .syd1: "syd1"
        case .yul1: "yul1"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Sandbox.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "arn1": .arn1
            case "bom1": .bom1
            case "cdg1": .cdg1
            case "cle1": .cle1
            case "cpt1": .cpt1
            case "dub1": .dub1
            case "fra1": .fra1
            case "gru1": .gru1
            case "hkg1": .hkg1
            case "hnd1": .hnd1
            case "iad1": .iad1
            case "icn1": .icn1
            case "kix1": .kix1
            case "lhr1": .lhr1
            case "pdx1": .pdx1
            case "sfo1": .sfo1
            case "sin1": .sin1
            case "syd1": .syd1
            case "yul1": .yul1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arn1: "arn1"
        case .bom1: "bom1"
        case .cdg1: "cdg1"
        case .cle1: "cle1"
        case .cpt1: "cpt1"
        case .dub1: "dub1"
        case .fra1: "fra1"
        case .gru1: "gru1"
        case .hkg1: "hkg1"
        case .hnd1: "hnd1"
        case .iad1: "iad1"
        case .icn1: "icn1"
        case .kix1: "kix1"
        case .lhr1: "lhr1"
        case .pdx1: "pdx1"
        case .sfo1: "sfo1"
        case .sin1: "sin1"
        case .syd1: "syd1"
        case .yul1: "yul1"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Sandbox {
    public enum FailoverRegions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arn1
        case bom1
        case cdg1
        case cle1
        case cpt1
        case dub1
        case fra1
        case gru1
        case hkg1
        case hnd1
        case iad1
        case icn1
        case kix1
        case lhr1
        case pdx1
        case sfo1
        case sin1
        case syd1
        case yul1
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Sandbox {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arn1
        case bom1
        case cdg1
        case cle1
        case cpt1
        case dub1
        case fra1
        case gru1
        case hkg1
        case hnd1
        case iad1
        case icn1
        case kix1
        case lhr1
        case pdx1
        case sfo1
        case sin1
        case syd1
        case yul1
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.LogHeaders {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("*")].contains(json) { return .empty(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .empty(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.AiBots.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.AiBots {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.BotFilter.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.BotFilter {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.Owasp.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.Owasp {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.TrafficSources.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.TrafficSources {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.VercelRuleset.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.VercelRuleset {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiBots: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.AiBots.Action?

        public init(active: Bool, action: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.AiBots.Action? = nil) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotFilter: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.BotFilter.Action?

        public init(active: Bool, action: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.BotFilter.Action? = nil) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owasp: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.Owasp.Action?

        public init(active: Bool, action: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.Owasp.Action? = nil) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrafficSources: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.TrafficSources.Action?

        public init(active: Bool, action: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.TrafficSources.Action? = nil) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelRuleset: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.VercelRuleset.Action?

        public init(active: Bool, action: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.VercelRuleset.Action? = nil) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets.LogHeaders {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("*")].contains(json) { return .empty(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .empty(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets.RateLimit.Algo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed_window": .fixedWindow
            case "token_bucket": .tokenBucket
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixedWindow: "fixed_window"
        case .tokenBucket: "token_bucket"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets.RateLimit.Action?

        public init(
            algo: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Redirect: Hashable, Sendable, JSON.Coded {
        public var location: String
        public var permanent: Bool

        public init(location: String, permanent: Bool) {
            self.location = location
            self.permanent = permanent
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotIdRoutes: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var path: String

        public init(method: String, path: String) {
            self.method = method
            self.path = path
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRules: Hashable, Sendable, JSON.Coded {
        public var aiBots: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.AiBots
        public var botFilter: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.BotFilter
        public var owasp: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.Owasp
        public var trafficSources: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.TrafficSources
        public var vercelRuleset: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.VercelRuleset

        public init(
            aiBots: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.AiBots,
            botFilter: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.BotFilter,
            owasp: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.Owasp,
            trafficSources: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.TrafficSources,
            vercelRuleset: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules.VercelRuleset
        ) {
            self.aiBots = aiBots
            self.botFilter = botFilter
            self.owasp = owasp
            self.trafficSources = trafficSources
            self.vercelRuleset = vercelRuleset
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rulesets: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets.RateLimit?
        public var redirect: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets.Redirect?

        public init(
            action: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets.LogHeaders? = nil,
            rateLimit: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets.RateLimit? = nil,
            redirect: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Services.Framework {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Services.ServiceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cron": .cron
            case "job": .job
            case "web": .web
            case "worker": .worker
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cron: "cron"
        case .job: "job"
        case .web: "web"
        case .worker: "worker"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Services {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Services {
    public enum ServiceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cron
        case job
        case web
        case worker
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.SsoProtection.April2026SecurityIncidentMigrationAppliedFrom {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "all_except_custom_domains": .allExceptCustomDomains
            case "preview": .preview
            case "prod_deployment_urls_and_all_previews": .prodDeploymentUrlsAndAllPreviews
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .allExceptCustomDomains: "all_except_custom_domains"
        case .preview: "preview"
        case .prodDeploymentUrlsAndAllPreviews: "prod_deployment_urls_and_all_previews"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.SsoProtection.Cve55182MigrationAppliedFrom {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "all_except_custom_domains": .allExceptCustomDomains
            case "preview": .preview
            case "prod_deployment_urls_and_all_previews": .prodDeploymentUrlsAndAllPreviews
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .allExceptCustomDomains: "all_except_custom_domains"
        case .preview: "preview"
        case .prodDeploymentUrlsAndAllPreviews: "prod_deployment_urls_and_all_previews"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.SsoProtection.DeploymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "all_except_custom_domains": .allExceptCustomDomains
            case "preview": .preview
            case "prod_deployment_urls_and_all_previews": .prodDeploymentUrlsAndAllPreviews
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .allExceptCustomDomains: "all_except_custom_domains"
        case .preview: "preview"
        case .prodDeploymentUrlsAndAllPreviews: "prod_deployment_urls_and_all_previews"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.SsoProtection {
    public enum April2026SecurityIncidentMigrationAppliedFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.SsoProtection {
    public enum Cve55182MigrationAppliedFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.SsoProtection {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.AliasAssigned {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.BranchMatcher.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "endsWith": .endsWith
            case "equals": .equals
            case "startsWith": .startsWith
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .endsWith: "endsWith"
        case .equals: "equals"
        case .startsWith: "startsWith"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.BranchMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endsWith
        case equals
        case startsWith
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.ChecksConclusion {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.ChecksState {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.Plan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enterprise": .enterprise
            case "hobby": .hobby
            case "pro": .pro
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enterprise: "enterprise"
        case .hobby: "hobby"
        case .pro: "pro"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.ReadyState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "BUILDING": .building
            case "CANCELED": .canceled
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
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .queued: "QUEUED"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.ReadySubstate {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets {
    public enum AliasAssigned: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchMatcher: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.BranchMatcher.TypeValue

        public init(pattern: String, type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.BranchMatcher.TypeValue) {
            self.pattern = pattern
            self.type = type
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Builds: Hashable, Sendable, JSON.Coded {
        public var use: String
        public var dest: String?
        public var src: String?

        public init(use: String, dest: String? = nil, src: String? = nil) {
            self.use = use
            self.dest = dest
            self.src = src
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets {
    public enum ChecksConclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case skipped
        case succeeded
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets {
    public enum ChecksState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case registered
        case running
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var uid: String
        public var username: String
        @Named("githubLogin")
        public var githubLogin: String?
        @Named("gitlabLogin")
        public var gitlabLogin: String?

        public init(email: String, uid: String, username: String, githubLogin: String? = nil, gitlabLogin: String? = nil) {
            self.email = email
            self.uid = uid
            self.username = username
            self.githubLogin = githubLogin
            self.gitlabLogin = gitlabLogin
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcTokenClaims: Hashable, Sendable, JSON.Coded {
        public var aud: String
        public var environment: String
        public var iss: String
        public var owner: String
        public var ownerId: String
        public var project: String
        public var projectId: String
        public var scope: String
        public var sub: String
        public var customEnvironmentId: String?
        public var deploymentId: String?
        public var mfeGroupIds: [String]?
        public var plan: String?
        public var projectTier: String?

        public init(
            aud: String,
            environment: String,
            iss: String,
            owner: String,
            ownerId: String,
            project: String,
            projectId: String,
            scope: String,
            sub: String,
            customEnvironmentId: String? = nil,
            deploymentId: String? = nil,
            mfeGroupIds: [String]? = nil,
            plan: String? = nil,
            projectTier: String? = nil
        ) {
            self.aud = aud
            self.environment = environment
            self.iss = iss
            self.owner = owner
            self.ownerId = ownerId
            self.project = project
            self.projectId = projectId
            self.scope = scope
            self.sub = sub
            self.customEnvironmentId = customEnvironmentId
            self.deploymentId = deploymentId
            self.mfeGroupIds = mfeGroupIds
            self.plan = plan
            self.projectTier = projectTier
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets {
    public enum Plan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case hobby
        case pro
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets {
    public enum ReadyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case building
        case canceled
        case error
        case initializing
        case queued
        case ready
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets {
    public enum ReadySubstate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promoted
        case rolling
        case staged
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lambdas = "LAMBDAS"
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Tier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "critical": .critical
            case "priority": .priority
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "critical"
        case .priority: "priority"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Tracing.SamplingRules.Destination {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "external": .external
            case "internal": .`internal`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .external: "external"
        case .`internal`: "internal"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Tracing.SamplingRules.Env {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Tracing.SamplingRules {
    public enum Destination: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case external
        case `internal`
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Tracing.SamplingRules {
    public enum Env: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Tracing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamplingRules: Hashable, Sendable, JSON.Coded {
        public var rate: Double
        public var destination: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Tracing.SamplingRules.Destination?
        public var env: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Tracing.SamplingRules.Env?
        @Named("requestPath")
        public var requestPath: String?

        public init(
            rate: Double,
            destination: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Tracing.SamplingRules.Destination? = nil,
            env: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Tracing.SamplingRules.Env? = nil,
            requestPath: String? = nil
        ) {
            self.rate = rate
            self.destination = destination
            self.env = env
            self.requestPath = requestPath
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps.Addresses.DeploymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "all_except_custom_domains": .allExceptCustomDomains
            case "preview": .preview
            case "prod_deployment_urls_and_all_previews": .prodDeploymentUrlsAndAllPreviews
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .allExceptCustomDomains: "all_except_custom_domains"
        case .preview: "preview"
        case .prodDeploymentUrlsAndAllPreviews: "prod_deployment_urls_and_all_previews"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps.Addresses.ProtectionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "additional": .additional
            case "exclusive": .exclusive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .additional: "additional"
        case .exclusive: "exclusive"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps.Addresses {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressesValue: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var note: String?

        public init(value: String, note: String? = nil) {
            self.value = value
            self.note = note
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps.Addresses {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case production
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps.Addresses {
    public enum ProtectionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case additional
        case exclusive
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps.Object.DeploymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "all_except_custom_domains": .allExceptCustomDomains
            case "preview": .preview
            case "prod_deployment_urls_and_all_previews": .prodDeploymentUrlsAndAllPreviews
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .allExceptCustomDomains: "all_except_custom_domains"
        case .preview: "preview"
        case .prodDeploymentUrlsAndAllPreviews: "prod_deployment_urls_and_all_previews"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps.Object {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case production
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["addresses", "deploymentType", "protectionMode"]) {
                    return .addresses(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps.Addresses.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["deploymentType"]) {
                    return .object(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .addresses(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps.Addresses.coder.json(value)
                case .object(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Addresses: Hashable, Sendable, JSON.Coded {
        public var addresses: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps.Addresses.AddressesValue]
        @Named("deploymentType")
        public var deploymentType: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps.Addresses.DeploymentType
        @Named("protectionMode")
        public var protectionMode: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps.Addresses.ProtectionMode

        public init(
            addresses: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps.Addresses.AddressesValue],
            deploymentType: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps.Addresses.DeploymentType,
            protectionMode: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps.Addresses.ProtectionMode
        ) {
            self.addresses = addresses
            self.deploymentType = deploymentType
            self.protectionMode = protectionMode
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("deploymentType")
        public var deploymentType: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps.Object.DeploymentType

        public init(deploymentType: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps.Object.DeploymentType) {
            self.deploymentType = deploymentType
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.OidcProviders.To.AllCustom2.Preset {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.OidcProviders.To.AllCustom2 {
    public enum Preset: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allCustom = "all-custom"
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.OidcProviders.To {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["preset"] == .string("all-custom") {
                    return .allCustom2(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.OidcProviders.To.AllCustom2.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["slugs"]) {
                    return .allCustom(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.OidcProviders.To.AllCustom.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allCustom(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.OidcProviders.To.AllCustom.coder.json(value)
                case .allCustom2(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.OidcProviders.To.AllCustom2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.OidcProviders.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom: Hashable, Sendable, JSON.Coded {
        public var slugs: [String]
        public var preset: String?

        public init(slugs: [String], preset: String? = nil) {
            self.slugs = slugs
            self.preset = preset
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.OidcProviders.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom2: Hashable, Sendable, JSON.Coded {
        public let preset: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.OidcProviders.To.AllCustom2.Preset
        public var slugs: [String]?

        public init(slugs: [String]? = nil) {
            self.slugs = slugs
            self.preset = .allCustom
        }

        private init(preset: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.OidcProviders.To.AllCustom2.Preset, slugs: [String]?) {
            self.preset = preset
            self.slugs = slugs
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.OidcProviders {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case allCustom(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.OidcProviders.To.AllCustom)
        indirect case allCustom2(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.OidcProviders.To.AllCustom2)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.From.AllCustom2.Preset {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.From.AllCustom2 {
    public enum Preset: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allCustom = "all-custom"
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.From {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["preset"] == .string("all-custom") {
                    return .allCustom2(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.From.AllCustom2.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["slugs"]) {
                    return .allCustom(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.From.AllCustom.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allCustom(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.From.AllCustom.coder.json(value)
                case .allCustom2(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.From.AllCustom2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.From {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom: Hashable, Sendable, JSON.Coded {
        public var slugs: [String]
        public var preset: String?

        public init(slugs: [String], preset: String? = nil) {
            self.slugs = slugs
            self.preset = preset
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.From {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom2: Hashable, Sendable, JSON.Coded {
        public let preset: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.From.AllCustom2.Preset
        public var slugs: [String]?

        public init(slugs: [String]? = nil) {
            self.slugs = slugs
            self.preset = .allCustom
        }

        private init(preset: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.From.AllCustom2.Preset, slugs: [String]?) {
            self.preset = preset
            self.slugs = slugs
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.To.AllCustom2.Preset {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.To.AllCustom2 {
    public enum Preset: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allCustom = "all-custom"
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.To {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["preset"] == .string("all-custom") {
                    return .allCustom2(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.To.AllCustom2.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["slugs"]) {
                    return .allCustom(try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.To.AllCustom.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allCustom(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.To.AllCustom.coder.json(value)
                case .allCustom2(let value): try VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.To.AllCustom2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom: Hashable, Sendable, JSON.Coded {
        public var slugs: [String]
        public var preset: String?

        public init(slugs: [String], preset: String? = nil) {
            self.slugs = slugs
            self.preset = preset
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom2: Hashable, Sendable, JSON.Coded {
        public let preset: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.To.AllCustom2.Preset
        public var slugs: [String]?

        public init(slugs: [String]? = nil) {
            self.slugs = slugs
            self.preset = .allCustom
        }

        private init(preset: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.To.AllCustom2.Preset, slugs: [String]?) {
            self.preset = preset
            self.slugs = slugs
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow {
    public enum From: Hashable, Sendable, JSON.Coded {
        indirect case allCustom(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.From.AllCustom)
        indirect case allCustom2(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.From.AllCustom2)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case allCustom(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.To.AllCustom)
        indirect case allCustom2(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.To.AllCustom2)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAllow: Hashable, Sendable, JSON.Coded {
        public var from: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.From
        public var to: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.To

        public init(
            from: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.From,
            to: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow.To
        ) {
            self.from = from
            self.to = to
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcProviders: Hashable, Sendable, JSON.Coded {
        public var to: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.OidcProviders.To
        public var claims: [String: [String]]
        public var label: String?

        public init(to: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.OidcProviders.To, claims: [String: [String]], label: String? = nil) {
            self.to = to
            self.claims = claims
            self.label = label
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        @Named("customAllow")
        public var customAllow: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow]?
        public var label: String?

        public init(customAllow: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects.CustomAllow]? = nil, label: String? = nil) {
            self.customAllow = customAllow
            self.label = label
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.UsageStatus.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.UsageStatus {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flat
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Alias: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var environment: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Environment
        public var target: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Target
        @Named("configuredBy")
        public var configuredBy: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.ConfiguredBy?
        @Named("configuredChangedAt")
        public var configuredChangedAt: Double?
        @Named("createdAt")
        public var createdAt: Double?
        public var deployment: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment?
        @Named("gitBranch")
        public var gitBranch: String?
        public var redirect: String?
        @Named("redirectStatusCode")
        public var redirectStatusCode: Double?

        @inline(never)
        public init(
            domain: String,
            environment: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Environment,
            target: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Target,
            configuredBy: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.ConfiguredBy? = nil,
            configuredChangedAt: Double? = nil,
            createdAt: Double? = nil,
            deployment: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias.Deployment? = nil,
            gitBranch: String? = nil,
            redirect: String? = nil,
            redirectStatusCode: Double? = nil
        ) {
            self.domain = domain
            self.environment = environment
            self.target = target
            self.configuredBy = configuredBy
            self.configuredChangedAt = configuredChangedAt
            self.createdAt = createdAt
            self.deployment = deployment
            self.gitBranch = gitBranch
            self.redirect = redirect
            self.redirectStatusCode = redirectStatusCode
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Analytics: Hashable, Sendable, JSON.Coded {
        @Named("disabledAt")
        public var disabledAt: Double
        @Named("enabledAt")
        public var enabledAt: Double
        public var id: String
        @Named("canceledAt")
        public var canceledAt: Double?
        @Named("paidAt")
        public var paidAt: Double?
        @Named("sampleRatePercent")
        public var sampleRatePercent: Double?
        @Named("spendLimitInDollars")
        public var spendLimitInDollars: Double?

        public init(disabledAt: Double, enabledAt: Double, id: String, canceledAt: Double? = nil, paidAt: Double? = nil, sampleRatePercent: Double? = nil, spendLimitInDollars: Double? = nil) {
            self.disabledAt = disabledAt
            self.enabledAt = enabledAt
            self.id = id
            self.canceledAt = canceledAt
            self.paidAt = paidAt
            self.sampleRatePercent = sampleRatePercent
            self.spendLimitInDollars = spendLimitInDollars
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Blobs: Hashable, Sendable, JSON.Coded {
        @Named("isDefaultApp")
        public var isDefaultApp: Bool?

        public init(isDefaultApp: Bool? = nil) {
            self.isDefaultApp = isDefaultApp
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectConfigurations: Hashable, Sendable, JSON.Coded {
        @Named("buildsEnabled")
        public var buildsEnabled: Bool
        @Named("connectConfigurationId")
        public var connectConfigurationId: String
        @Named("createdAt")
        public var createdAt: Double
        @Named("envId")
        public var envId: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ConnectConfigurations.EnvId
        public var passive: Bool
        @Named("updatedAt")
        public var updatedAt: Double
        public var aws: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ConnectConfigurations.Aws?
        public var dc: String?

        public init(
            buildsEnabled: Bool,
            connectConfigurationId: String,
            createdAt: Double,
            envId: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ConnectConfigurations.EnvId,
            passive: Bool,
            updatedAt: Double,
            aws: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ConnectConfigurations.Aws? = nil,
            dc: String? = nil
        ) {
            self.buildsEnabled = buildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.createdAt = createdAt
            self.envId = envId
            self.passive = passive
            self.updatedAt = updatedAt
            self.aws = aws
            self.dc = dc
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    public enum Creator: Hashable, Sendable, JSON.Coded {
        indirect case user(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.User)
        indirect case project(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.Project)
        indirect case app(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.App)
        indirect case integration(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.Integration)
        indirect case system(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator.System)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake)
    public struct Crons: Hashable, Sendable, JSON.Coded {
        public var definitions: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Crons.Definitions]
        @Named("enabledAt")
        public var enabledAt: Double
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("deploymentId")
        public var deploymentId: String?
        @Named("disabledAt")
        public var disabledAt: Double?

        public init(
            definitions: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Crons.Definitions],
            enabledAt: Double,
            updatedAt: Double,
            deploymentId: String? = nil,
            disabledAt: Double? = nil
        ) {
            self.definitions = definitions
            self.enabledAt = enabledAt
            self.updatedAt = updatedAt
            self.deploymentId = deploymentId
            self.disabledAt = disabledAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomEnvironments: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var slug: String
        public var type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.CustomEnvironments.TypeValue
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("branchMatcher")
        public var branchMatcher: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.CustomEnvironments.BranchMatcher?
        @Named("currentDeploymentAliases")
        public var currentDeploymentAliases: [String]?
        public var description: String?
        public var domains: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.CustomEnvironments.Domains]?

        public init(
            createdAt: Double,
            id: String,
            slug: String,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.CustomEnvironments.TypeValue,
            updatedAt: Double,
            branchMatcher: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.CustomEnvironments.BranchMatcher? = nil,
            currentDeploymentAliases: [String]? = nil,
            description: String? = nil,
            domains: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.CustomEnvironments.Domains]? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.slug = slug
            self.type = type
            self.updatedAt = updatedAt
            self.branchMatcher = branchMatcher
            self.currentDeploymentAliases = currentDeploymentAliases
            self.description = description
            self.domains = domains
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataCache: Hashable, Sendable, JSON.Coded {
        @Named("userDisabled")
        public var userDisabled: Bool
        @Named("storageSizeBytes")
        public var storageSizeBytes: Double?
        public var unlimited: Bool?

        public init(userDisabled: Bool, storageSizeBytes: Double? = nil, unlimited: Bool? = nil) {
            self.userDisabled = userDisabled
            self.storageSizeBytes = storageSizeBytes
            self.unlimited = unlimited
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultResourceConfig: Hashable, Sendable, JSON.Coded {
        @Named("functionDefaultRegions")
        public var functionDefaultRegions: [String]
        @Named("buildMachine")
        public var buildMachine: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildMachine?
        @Named("buildMachineElasticLastUpdated")
        public var buildMachineElasticLastUpdated: Double?
        @Named("buildMachineElasticReason")
        public var buildMachineElasticReason: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildMachineElasticReason?
        @Named("buildMachineElasticTransition")
        public var buildMachineElasticTransition: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildMachineElasticTransition?
        @Named("buildMachineSelection")
        public var buildMachineSelection: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildMachineSelection?
        @Named("buildQueue")
        public var buildQueue: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildQueue?
        @Named("elasticBuildMachine")
        public var elasticBuildMachine: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine?
        @Named("elasticConcurrencyEnabled")
        public var elasticConcurrencyEnabled: Bool?
        @Named("enableFunctionsBeta")
        public var enableFunctionsBeta: Bool?
        public var fluid: Bool?
        @Named("functionDefaultMemoryType")
        public var functionDefaultMemoryType: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.FunctionDefaultMemoryType?
        @Named("functionDefaultTimeout")
        public var functionDefaultTimeout: Double?
        @Named("functionZeroConfigFailover")
        public var functionZeroConfigFailover: Bool?
        @Named("isNSNBDisabled")
        public var isNsnbDisabled: Bool?
        @Named("buildMachineType")
        public var buildMachineType: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildMachineType?

        public init(
            functionDefaultRegions: [String],
            buildMachine: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildMachine? = nil,
            buildMachineElasticLastUpdated: Double? = nil,
            buildMachineElasticReason: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildMachineElasticReason? = nil,
            buildMachineElasticTransition: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildMachineElasticTransition? = nil,
            buildMachineSelection: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildMachineSelection? = nil,
            buildQueue: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildQueue? = nil,
            elasticBuildMachine: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.ElasticBuildMachine? = nil,
            elasticConcurrencyEnabled: Bool? = nil,
            enableFunctionsBeta: Bool? = nil,
            fluid: Bool? = nil,
            functionDefaultMemoryType: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.FunctionDefaultMemoryType? = nil,
            functionDefaultTimeout: Double? = nil,
            functionZeroConfigFailover: Bool? = nil,
            isNsnbDisabled: Bool? = nil,
            buildMachineType: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig.BuildMachineType? = nil
        ) {
            self.functionDefaultRegions = functionDefaultRegions
            self.buildMachine = buildMachine
            self.buildMachineElasticLastUpdated = buildMachineElasticLastUpdated
            self.buildMachineElasticReason = buildMachineElasticReason
            self.buildMachineElasticTransition = buildMachineElasticTransition
            self.buildMachineSelection = buildMachineSelection
            self.buildQueue = buildQueue
            self.elasticBuildMachine = elasticBuildMachine
            self.elasticConcurrencyEnabled = elasticConcurrencyEnabled
            self.enableFunctionsBeta = enableFunctionsBeta
            self.fluid = fluid
            self.functionDefaultMemoryType = functionDefaultMemoryType
            self.functionDefaultTimeout = functionDefaultTimeout
            self.functionZeroConfigFailover = functionZeroConfigFailover
            self.isNsnbDisabled = isNsnbDisabled
            self.buildMachineType = buildMachineType
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentExpiration: Hashable, Sendable, JSON.Coded {
        @Named("deploymentsToKeep")
        public var deploymentsToKeep: Double?
        @Named("expirationDays")
        public var expirationDays: Double?
        @Named("expirationDaysCanceled")
        public var expirationDaysCanceled: Double?
        @Named("expirationDaysErrored")
        public var expirationDaysErrored: Double?
        @Named("expirationDaysProduction")
        public var expirationDaysProduction: Double?

        public init(
            deploymentsToKeep: Double? = nil,
            expirationDays: Double? = nil,
            expirationDaysCanceled: Double? = nil,
            expirationDaysErrored: Double? = nil,
            expirationDaysProduction: Double? = nil
        ) {
            self.deploymentsToKeep = deploymentsToKeep
            self.expirationDays = expirationDays
            self.expirationDaysCanceled = expirationDaysCanceled
            self.expirationDaysErrored = expirationDaysErrored
            self.expirationDaysProduction = expirationDaysProduction
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentPolicy: Hashable, Sendable, JSON.Coded {
        @Named("deploymentSources")
        public var deploymentSources: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources]?
        @Named("gitSources")
        public var gitSources: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources]?

        public init(
            deploymentSources: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.DeploymentSources]? = nil,
            gitSources: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy.GitSources]? = nil
        ) {
            self.deploymentSources = deploymentSources
            self.gitSources = gitSources
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake)
    public struct DismissedToasts: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DismissedToasts.Action
        @Named("dismissedAt")
        public var dismissedAt: Double
        public var key: String
        public var value: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DismissedToasts.Value?

        public init(
            action: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DismissedToasts.Action,
            dismissedAt: Double,
            key: String,
            value: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DismissedToasts.Value? = nil
        ) {
            self.action = action
            self.dismissedAt = dismissedAt
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    public enum Expiration: Hashable, Sendable, JSON.Coded {
        indirect case expiresAt(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Expiration.ExpiresAt)
        indirect case lockedAt(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Expiration.LockedAt)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Features: Hashable, Sendable, JSON.Coded {
        @Named("webAnalytics")
        public var webAnalytics: Bool?

        public init(webAnalytics: Bool? = nil) {
            self.webAnalytics = webAnalytics
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitProviderOptions: Hashable, Sendable, JSON.Coded {
        @Named("createDeployments")
        public var createDeployments: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.GitProviderOptions.CreateDeployments
        @Named("consolidatedGitCommitStatus")
        public var consolidatedGitCommitStatus: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.GitProviderOptions.ConsolidatedGitCommitStatus?
        @Named("disableRepositoryDispatchEvents")
        public var disableRepositoryDispatchEvents: Bool?
        @Named("gitCommitStatus")
        public var gitCommitStatus: Bool?
        @Named("requireVerifiedCommits")
        public var requireVerifiedCommits: Bool?

        public init(
            createDeployments: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.GitProviderOptions.CreateDeployments,
            consolidatedGitCommitStatus: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.GitProviderOptions.ConsolidatedGitCommitStatus? = nil,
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    public enum InternalRoutes: Hashable, Sendable, JSON.Coded {
        indirect case status(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Status)
        indirect case has(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes.Has)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpBuckets: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var `default`: Bool?
        @Named("supportUntil")
        public var supportUntil: Double?

        public init(bucket: String, default: Bool? = nil, supportUntil: Double? = nil) {
            self.bucket = bucket
            self.`default` = `default`
            self.supportUntil = supportUntil
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Jobs: Hashable, Sendable, JSON.Coded {
        @Named("flag-definitions-present")
        public var flagDefinitionsPresent: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Jobs.FlagDefinitionsPresent?
        @Named("health-check")
        public var healthCheck: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Jobs.HealthCheck?
        public var lint: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Jobs.Lint?
        @Named("mfe-config-present")
        public var mfeConfigPresent: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Jobs.MfeConfigPresent?
        public var typecheck: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Jobs.Typecheck?

        public init(
            flagDefinitionsPresent: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Jobs.FlagDefinitionsPresent? = nil,
            healthCheck: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Jobs.HealthCheck? = nil,
            lint: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Jobs.Lint? = nil,
            mfeConfigPresent: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Jobs.MfeConfigPresent? = nil,
            typecheck: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Jobs.Typecheck? = nil
        ) {
            self.flagDefinitionsPresent = flagDefinitionsPresent
            self.healthCheck = healthCheck
            self.lint = lint
            self.mfeConfigPresent = mfeConfigPresent
            self.typecheck = typecheck
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LastAliasRequest: Hashable, Sendable, JSON.Coded {
        @Named("jobStatus")
        public var jobStatus: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LastAliasRequest.JobStatus
        @Named("requestedAt")
        public var requestedAt: Double
        @Named("toDeploymentId")
        public var toDeploymentId: String
        public var type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LastAliasRequest.TypeValue
        @Named("fromDeploymentId")
        public var fromDeploymentId: String?
        @Named("fromRollingReleaseId")
        public var fromRollingReleaseId: String?

        public init(
            jobStatus: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LastAliasRequest.JobStatus,
            requestedAt: Double,
            toDeploymentId: String,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LastAliasRequest.TypeValue,
            fromDeploymentId: String? = nil,
            fromRollingReleaseId: String? = nil
        ) {
            self.jobStatus = jobStatus
            self.requestedAt = requestedAt
            self.toDeploymentId = toDeploymentId
            self.type = type
            self.fromDeploymentId = fromDeploymentId
            self.fromRollingReleaseId = fromRollingReleaseId
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LatestDeployments: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdIn")
        public var createdIn: String
        @Named("deploymentHostname")
        public var deploymentHostname: String
        public var id: String
        public var name: String
        public var plan: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.Plan
        public var `private`: Bool
        @Named("readyState")
        public var readyState: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.ReadyState
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.TypeValue
        public var url: String
        public var alias: [String]?
        @Named("aliasAssigned")
        public var aliasAssigned: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.AliasAssigned?
        @Named("aliasError")
        public var aliasError: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.AliasError?
        @Named("aliasFinal")
        public var aliasFinal: String?
        @Named("automaticAliases")
        public var automaticAliases: [String]?
        @Named("branchMatcher")
        public var branchMatcher: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.BranchMatcher?
        @Named("buildingAt")
        public var buildingAt: Double?
        public var builds: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.Builds]?
        @Named("checksConclusion")
        public var checksConclusion: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.ChecksConclusion?
        @Named("checksState")
        public var checksState: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.ChecksState?
        @Named("connectBuildsEnabled")
        public var connectBuildsEnabled: Bool?
        @Named("connectConfigurationId")
        public var connectConfigurationId: String?
        public var creator: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.Creator?
        @Named("deletedAt")
        public var deletedAt: Double?
        public var forced: Bool?
        public var meta: [String: String]?
        @Named("monorepoManager")
        public var monorepoManager: String?
        @Named("oidcTokenClaims")
        public var oidcTokenClaims: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.OidcTokenClaims?
        @Named("previewCommentsEnabled")
        public var previewCommentsEnabled: Bool?
        @Named("readyAt")
        public var readyAt: Double?
        @Named("readySubstate")
        public var readySubstate: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.ReadySubstate?
        @Named("requestedAt")
        public var requestedAt: Double?
        public var target: String?
        @Named("teamId")
        public var teamId: String?
        @Named("userId")
        public var userId: String?
        @Named("withCache")
        public var withCache: Bool?

        @inline(never)
        public init(
            createdAt: Double,
            createdIn: String,
            deploymentHostname: String,
            id: String,
            name: String,
            plan: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.Plan,
            private: Bool,
            readyState: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.ReadyState,
            url: String,
            alias: [String]? = nil,
            aliasAssigned: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.AliasAssigned? = nil,
            aliasError: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.AliasError? = nil,
            aliasFinal: String? = nil,
            automaticAliases: [String]? = nil,
            branchMatcher: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.BranchMatcher? = nil,
            buildingAt: Double? = nil,
            builds: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.Builds]? = nil,
            checksConclusion: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.ChecksConclusion? = nil,
            checksState: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.ChecksState? = nil,
            connectBuildsEnabled: Bool? = nil,
            connectConfigurationId: String? = nil,
            creator: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.Creator? = nil,
            deletedAt: Double? = nil,
            forced: Bool? = nil,
            meta: [String: String]? = nil,
            monorepoManager: String? = nil,
            oidcTokenClaims: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.OidcTokenClaims? = nil,
            previewCommentsEnabled: Bool? = nil,
            readyAt: Double? = nil,
            readySubstate: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.ReadySubstate? = nil,
            requestedAt: Double? = nil,
            target: String? = nil,
            teamId: String? = nil,
            userId: String? = nil,
            withCache: Bool? = nil
        ) {
            self.createdAt = createdAt
            self.createdIn = createdIn
            self.deploymentHostname = deploymentHostname
            self.id = id
            self.name = name
            self.plan = plan
            self.`private` = `private`
            self.readyState = readyState
            self.url = url
            self.alias = alias
            self.aliasAssigned = aliasAssigned
            self.aliasError = aliasError
            self.aliasFinal = aliasFinal
            self.automaticAliases = automaticAliases
            self.branchMatcher = branchMatcher
            self.buildingAt = buildingAt
            self.builds = builds
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.creator = creator
            self.deletedAt = deletedAt
            self.forced = forced
            self.meta = meta
            self.monorepoManager = monorepoManager
            self.oidcTokenClaims = oidcTokenClaims
            self.previewCommentsEnabled = previewCommentsEnabled
            self.readyAt = readyAt
            self.readySubstate = readySubstate
            self.requestedAt = requestedAt
            self.target = target
            self.teamId = teamId
            self.userId = userId
            self.withCache = withCache
            self.type = .lambdas
        }

        private init(
            createdAt: Double,
            createdIn: String,
            deploymentHostname: String,
            id: String,
            name: String,
            plan: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.Plan,
            private: Bool,
            readyState: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.ReadyState,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.TypeValue,
            url: String,
            alias: [String]?,
            aliasAssigned: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.AliasAssigned?,
            aliasError: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.AliasError?,
            aliasFinal: String?,
            automaticAliases: [String]?,
            branchMatcher: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.BranchMatcher?,
            buildingAt: Double?,
            builds: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.Builds]?,
            checksConclusion: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.ChecksConclusion?,
            checksState: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.ChecksState?,
            connectBuildsEnabled: Bool?,
            connectConfigurationId: String?,
            creator: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.Creator?,
            deletedAt: Double?,
            forced: Bool?,
            meta: [String: String]?,
            monorepoManager: String?,
            oidcTokenClaims: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.OidcTokenClaims?,
            previewCommentsEnabled: Bool?,
            readyAt: Double?,
            readySubstate: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments.ReadySubstate?,
            requestedAt: Double?,
            target: String?,
            teamId: String?,
            userId: String?,
            withCache: Bool?
        ) {
            self.createdAt = createdAt
            self.createdIn = createdIn
            self.deploymentHostname = deploymentHostname
            self.id = id
            self.name = name
            self.plan = plan
            self.`private` = `private`
            self.readyState = readyState
            self.type = type
            self.url = url
            self.alias = alias
            self.aliasAssigned = aliasAssigned
            self.aliasError = aliasError
            self.aliasFinal = aliasFinal
            self.automaticAliases = automaticAliases
            self.branchMatcher = branchMatcher
            self.buildingAt = buildingAt
            self.builds = builds
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.creator = creator
            self.deletedAt = deletedAt
            self.forced = forced
            self.meta = meta
            self.monorepoManager = monorepoManager
            self.oidcTokenClaims = oidcTokenClaims
            self.previewCommentsEnabled = previewCommentsEnabled
            self.readyAt = readyAt
            self.readySubstate = readySubstate
            self.requestedAt = requestedAt
            self.target = target
            self.teamId = teamId
            self.userId = userId
            self.withCache = withCache
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    public enum Link: Hashable, Sendable, JSON.Coded {
        indirect case github(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Github)
        indirect case githubLimited(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.GithubLimited)
        indirect case githubCustomHost(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.GithubCustomHost)
        indirect case gitlab(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Gitlab)
        indirect case bitbucket(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Bitbucket)
        indirect case vercel(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.VercelValue)
        indirect case v0(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.V0)
        indirect case cursorOrigin(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.CursorOrigin)
        indirect case entire(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link.Entire)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    public enum Microfrontends: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.Object)
        indirect case doNotInheritDefaultAppManagedRules(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.DoNotInheritDefaultAppManagedRules)
        indirect case object2(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends.Object2)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcTokenConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        @Named("issuerMode")
        public var issuerMode: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.OidcTokenConfig.IssuerMode?

        public init(enabled: Bool? = nil, issuerMode: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.OidcTokenConfig.IssuerMode? = nil) {
            self.enabled = enabled
            self.issuerMode = issuerMode
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptionsAllowlist: Hashable, Sendable, JSON.Coded {
        public var paths: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.OptionsAllowlist.Paths]

        public init(paths: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.OptionsAllowlist.Paths]) {
            self.paths = paths
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Passport: Hashable, Sendable, JSON.Coded {
        @Named("connectorId")
        public var connectorId: String
        @Named("deploymentType")
        public var deploymentType: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Passport.DeploymentType

        public init(connectorId: String, deploymentType: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Passport.DeploymentType) {
            self.connectorId = connectorId
            self.deploymentType = deploymentType
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordProtection: Hashable, Sendable, JSON.Coded {
        @Named("deploymentType")
        public var deploymentType: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.PasswordProtection.DeploymentType

        public init(deploymentType: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.PasswordProtection.DeploymentType) {
            self.deploymentType = deploymentType
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        @Named("accessGroup")
        public var accessGroup: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AccessGroup]?
        public var agent: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Agent]?
        @Named("aiGatewayApiKey")
        public var aiGatewayApiKey: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayApiKey]?
        @Named("aiGatewayApiKeyBypassAll")
        public var aiGatewayApiKeyBypassAll: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayApiKeyBypassAll]?
        @Named("aiGatewayApiKeyOwnedBySelf")
        public var aiGatewayApiKeyOwnedBySelf: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayApiKeyOwnedBySelf]?
        @Named("aiGatewayApiKeySpendAttribution")
        public var aiGatewayApiKeySpendAttribution: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayApiKeySpendAttribution]?
        @Named("aiGatewayApiKeyZdrExemption")
        public var aiGatewayApiKeyZdrExemption: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayApiKeyZdrExemption]?
        @Named("aiGatewayBudget")
        public var aiGatewayBudget: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayBudget]?
        @Named("aiGatewayBudgetOwnedBySelf")
        public var aiGatewayBudgetOwnedBySelf: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayBudgetOwnedBySelf]?
        @Named("aiGatewayByokCredentials")
        public var aiGatewayByokCredentials: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayByokCredentials]?
        @Named("aiGatewayCredits")
        public var aiGatewayCredits: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayCredits]?
        @Named("aiGatewayGuardrails")
        public var aiGatewayGuardrails: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayGuardrails]?
        @Named("aiGatewayInferenceHooks")
        public var aiGatewayInferenceHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayInferenceHooks]?
        @Named("aiGatewayPrivateModels")
        public var aiGatewayPrivateModels: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayPrivateModels]?
        @Named("aiGatewayRules")
        public var aiGatewayRules: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayRules]?
        @Named("aiGatewaySettings")
        public var aiGatewaySettings: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewaySettings]?
        @Named("aiGatewayTranscripts")
        public var aiGatewayTranscripts: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayTranscripts]?
        @Named("aiGatewayTranscriptsSettings")
        public var aiGatewayTranscriptsSettings: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayTranscriptsSettings]?
        @Named("aiGatewayUsage")
        public var aiGatewayUsage: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayUsage]?
        @Named("aiGatewayVirtualModelConfigs")
        public var aiGatewayVirtualModelConfigs: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayVirtualModelConfigs]?
        @Named("aiTranscriptsFromSelf")
        public var aiTranscriptsFromSelf: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiTranscriptsFromSelf]?
        @Named("aiTranscriptsFromTeam")
        public var aiTranscriptsFromTeam: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiTranscriptsFromTeam]?
        @Named("alertRules")
        public var alertRules: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AlertRules]?
        public var alerts: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Alerts]?
        @Named("aliasGlobal")
        public var aliasGlobal: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AliasGlobal]?
        @Named("aliasProject")
        public var aliasProject: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AliasProject]?
        @Named("aliasProtectionBypass")
        public var aliasProtectionBypass: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AliasProtectionBypass]?
        public var analytics: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Analytics]?
        @Named("analyticsSampling")
        public var analyticsSampling: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AnalyticsSampling]?
        @Named("analyticsUsage")
        public var analyticsUsage: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AnalyticsUsage]?
        @Named("apiKey")
        public var apiKey: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ApiKey]?
        @Named("apiKeyAiGateway")
        public var apiKeyAiGateway: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ApiKeyAiGateway]?
        @Named("apiKeyOwnedBySelf")
        public var apiKeyOwnedBySelf: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ApiKeyOwnedBySelf]?
        @Named("auditLog")
        public var auditLog: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AuditLog]?
        public var automation: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Automation]?
        @Named("billingAddress")
        public var billingAddress: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingAddress]?
        @Named("billingInformation")
        public var billingInformation: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingInformation]?
        @Named("billingInvoice")
        public var billingInvoice: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingInvoice]?
        @Named("billingInvoiceEmailRecipient")
        public var billingInvoiceEmailRecipient: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingInvoiceEmailRecipient]?
        @Named("billingInvoiceLanguage")
        public var billingInvoiceLanguage: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingInvoiceLanguage]?
        @Named("billingPlan")
        public var billingPlan: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingPlan]?
        @Named("billingPurchaseOrder")
        public var billingPurchaseOrder: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingPurchaseOrder]?
        @Named("billingRefund")
        public var billingRefund: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingRefund]?
        @Named("billingTaxId")
        public var billingTaxId: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingTaxId]?
        public var blob: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Blob]?
        @Named("blobStoreTokenSet")
        public var blobStoreTokenSet: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BlobStoreTokenSet]?
        public var budget: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Budget]?
        @Named("buildMachine")
        public var buildMachine: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BuildMachine]?
        @Named("buildMachineDefault")
        public var buildMachineDefault: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BuildMachineDefault]?
        @Named("bulkRedirects")
        public var bulkRedirects: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BulkRedirects]?
        @Named("cacheArtifact")
        public var cacheArtifact: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CacheArtifact]?
        @Named("cacheArtifactUsageEvent")
        public var cacheArtifactUsageEvent: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CacheArtifactUsageEvent]?
        @Named("ciInvocations")
        public var ciInvocations: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CiInvocations]?
        @Named("ciLogs")
        public var ciLogs: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CiLogs]?
        @Named("ciRepository")
        public var ciRepository: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CiRepository]?
        @Named("codeChecks")
        public var codeChecks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CodeChecks]?
        @Named("codeOwners")
        public var codeOwners: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CodeOwners]?
        @Named("concurrentBuilds")
        public var concurrentBuilds: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConcurrentBuilds]?
        public var connect: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Connect]?
        @Named("connectConfiguration")
        public var connectConfiguration: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnectConfiguration]?
        @Named("connectConfigurationLink")
        public var connectConfigurationLink: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnectConfigurationLink]?
        @Named("connectLogs")
        public var connectLogs: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnectLogs]?
        @Named("connexClient")
        public var connexClient: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnexClient]?
        @Named("connexClientAccess")
        public var connexClientAccess: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnexClientAccess]?
        @Named("connexClientProject")
        public var connexClientProject: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnexClientProject]?
        @Named("connexContact")
        public var connexContact: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnexContact]?
        @Named("connexInstallation")
        public var connexInstallation: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnexInstallation]?
        @Named("connexToken")
        public var connexToken: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnexToken]?
        @Named("cursorOriginInstallation")
        public var cursorOriginInstallation: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CursorOriginInstallation]?
        @Named("dataCacheBillingSettings")
        public var dataCacheBillingSettings: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DataCacheBillingSettings]?
        @Named("dataCacheNamespace")
        public var dataCacheNamespace: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DataCacheNamespace]?
        @Named("defaultDeploymentProtection")
        public var defaultDeploymentProtection: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DefaultDeploymentProtection]?
        public var deployment: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Deployment]?
        @Named("deploymentBuildLogs")
        public var deploymentBuildLogs: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentBuildLogs]?
        @Named("deploymentCheck")
        public var deploymentCheck: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentCheck]?
        @Named("deploymentCheckPreview")
        public var deploymentCheckPreview: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentCheckPreview]?
        @Named("deploymentCheckReRunFromProductionBranch")
        public var deploymentCheckReRunFromProductionBranch: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentCheckReRunFromProductionBranch]?
        @Named("deploymentPolicy")
        public var deploymentPolicy: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentPolicy]?
        @Named("deploymentPreview")
        public var deploymentPreview: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentPreview]?
        @Named("deploymentPrivate")
        public var deploymentPrivate: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentPrivate]?
        @Named("deploymentProductionGit")
        public var deploymentProductionGit: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentProductionGit]?
        @Named("deploymentPromote")
        public var deploymentPromote: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentPromote]?
        @Named("deploymentProtectionException")
        public var deploymentProtectionException: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentProtectionException]?
        @Named("deploymentRollback")
        public var deploymentRollback: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentRollback]?
        @Named("deploymentV0")
        public var deploymentV0: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentV0]?
        @Named("desktopDevice")
        public var desktopDevice: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DesktopDevice]?
        public var domain: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Domain]?
        @Named("domainAcceptDelegation")
        public var domainAcceptDelegation: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainAcceptDelegation]?
        @Named("domainAuthCodes")
        public var domainAuthCodes: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainAuthCodes]?
        @Named("domainCertificate")
        public var domainCertificate: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainCertificate]?
        @Named("domainCheckConfig")
        public var domainCheckConfig: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainCheckConfig]?
        @Named("domainMove")
        public var domainMove: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainMove]?
        @Named("domainPurchase")
        public var domainPurchase: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainPurchase]?
        @Named("domainRecord")
        public var domainRecord: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainRecord]?
        @Named("domainTransferIn")
        public var domainTransferIn: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainTransferIn]?
        public var drain: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Drain]?
        public var drive: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Drive]?
        @Named("edgeCacheNamespace")
        public var edgeCacheNamespace: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.EdgeCacheNamespace]?
        @Named("edgeConfig")
        public var edgeConfig: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.EdgeConfig]?
        @Named("edgeConfigItem")
        public var edgeConfigItem: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.EdgeConfigItem]?
        @Named("edgeConfigSchema")
        public var edgeConfigSchema: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.EdgeConfigSchema]?
        @Named("edgeConfigToken")
        public var edgeConfigToken: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.EdgeConfigToken]?
        @Named("emaSetup")
        public var emaSetup: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.EmaSetup]?
        @Named("endpointVerification")
        public var endpointVerification: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.EndpointVerification]?
        public var environments: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Environments]?
        public var event: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Event]?
        @Named("fileUpload")
        public var fileUpload: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.FileUpload]?
        @Named("flagsExplorerSubscription")
        public var flagsExplorerSubscription: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.FlagsExplorerSubscription]?
        @Named("gitCredentialGrant")
        public var gitCredentialGrant: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.GitCredentialGrant]?
        @Named("githubUsage")
        public var githubUsage: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.GithubUsage]?
        @Named("gitRepository")
        public var gitRepository: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.GitRepository]?
        @Named("imageOptimizationNewPrice")
        public var imageOptimizationNewPrice: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ImageOptimizationNewPrice]?
        public var integration: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Integration]?
        @Named("integrationAccount")
        public var integrationAccount: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationAccount]?
        @Named("integrationConfiguration")
        public var integrationConfiguration: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationConfiguration]?
        @Named("integrationConfigurationProjects")
        public var integrationConfigurationProjects: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationConfigurationProjects]?
        @Named("integrationConfigurationRole")
        public var integrationConfigurationRole: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationConfigurationRole]?
        @Named("integrationConfigurationTransfer")
        public var integrationConfigurationTransfer: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationConfigurationTransfer]?
        @Named("integrationDeploymentAction")
        public var integrationDeploymentAction: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationDeploymentAction]?
        @Named("integrationEvent")
        public var integrationEvent: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationEvent]?
        @Named("integrationLog")
        public var integrationLog: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationLog]?
        @Named("integrationPullRequest")
        public var integrationPullRequest: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationPullRequest]?
        @Named("integrationResource")
        public var integrationResource: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationResource]?
        @Named("integrationResourceData")
        public var integrationResourceData: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationResourceData]?
        @Named("integrationResourceReplCommand")
        public var integrationResourceReplCommand: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationResourceReplCommand]?
        @Named("integrationResourceSecrets")
        public var integrationResourceSecrets: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationResourceSecrets]?
        @Named("integrationSSOSession")
        public var integrationSsoSession: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationSSOSession]?
        @Named("integrationStoreTokenSet")
        public var integrationStoreTokenSet: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationStoreTokenSet]?
        @Named("integrationStrict")
        public var integrationStrict: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationStrict]?
        @Named("integrationVercelConfigurationOverride")
        public var integrationVercelConfigurationOverride: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationVercelConfigurationOverride]?
        @Named("ipBlocking")
        public var ipBlocking: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IpBlocking]?
        public var job: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Job]?
        @Named("jobGlobal")
        public var jobGlobal: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.JobGlobal]?
        @Named("kmsIssuer")
        public var kmsIssuer: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.KmsIssuer]?
        @Named("kmsProjectGrant")
        public var kmsProjectGrant: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.KmsProjectGrant]?
        @Named("kmsSignature")
        public var kmsSignature: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.KmsSignature]?
        @Named("logDrain")
        public var logDrain: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.LogDrain]?
        public var logs: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Logs]?
        @Named("logsPreset")
        public var logsPreset: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.LogsPreset]?
        @Named("marketplaceBillingData")
        public var marketplaceBillingData: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MarketplaceBillingData]?
        @Named("marketplaceExperimentationEdgeConfigData")
        public var marketplaceExperimentationEdgeConfigData: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MarketplaceExperimentationEdgeConfigData]?
        @Named("marketplaceExperimentationItem")
        public var marketplaceExperimentationItem: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MarketplaceExperimentationItem]?
        @Named("marketplaceFlexCommit")
        public var marketplaceFlexCommit: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MarketplaceFlexCommit]?
        @Named("marketplaceInstallationMember")
        public var marketplaceInstallationMember: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MarketplaceInstallationMember]?
        @Named("marketplaceInvoice")
        public var marketplaceInvoice: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MarketplaceInvoice]?
        @Named("marketplaceSettings")
        public var marketplaceSettings: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MarketplaceSettings]?
        public var messageboard: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Messageboard]?
        @Named("messageboardChannel")
        public var messageboardChannel: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MessageboardChannel]?
        @Named("messageboardMessage")
        public var messageboardMessage: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MessageboardMessage]?
        @Named("messageboardModeration")
        public var messageboardModeration: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MessageboardModeration]?
        @Named("messageboardReaction")
        public var messageboardReaction: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MessageboardReaction]?
        @Named("messageboardTask")
        public var messageboardTask: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MessageboardTask]?
        @Named("Monitoring")
        public var monitoring: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Monitoring]?
        @Named("monitoringAlert")
        public var monitoringAlert: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MonitoringAlert]?
        @Named("monitoringChart")
        public var monitoringChart: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MonitoringChart]?
        @Named("monitoringQuery")
        public var monitoringQuery: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MonitoringQuery]?
        @Named("monitoringSettings")
        public var monitoringSettings: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MonitoringSettings]?
        @Named("notificationCustomerBudget")
        public var notificationCustomerBudget: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationCustomerBudget]?
        @Named("notificationDeploymentFailed")
        public var notificationDeploymentFailed: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDeploymentFailed]?
        @Named("notificationDomainConfiguration")
        public var notificationDomainConfiguration: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDomainConfiguration]?
        @Named("notificationDomainExpire")
        public var notificationDomainExpire: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDomainExpire]?
        @Named("notificationDomainMoved")
        public var notificationDomainMoved: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDomainMoved]?
        @Named("notificationDomainPurchase")
        public var notificationDomainPurchase: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDomainPurchase]?
        @Named("notificationDomainRenewal")
        public var notificationDomainRenewal: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDomainRenewal]?
        @Named("notificationDomainTransfer")
        public var notificationDomainTransfer: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDomainTransfer]?
        @Named("notificationDomainUnverified")
        public var notificationDomainUnverified: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDomainUnverified]?
        @Named("NotificationMonitoringAlert")
        public var notificationMonitoringAlert: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationMonitoringAlert]?
        @Named("notificationPaymentFailed")
        public var notificationPaymentFailed: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationPaymentFailed]?
        @Named("notificationPreferences")
        public var notificationPreferences: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationPreferences]?
        @Named("notificationStatementOfReasons")
        public var notificationStatementOfReasons: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationStatementOfReasons]?
        @Named("notificationUsageAlert")
        public var notificationUsageAlert: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationUsageAlert]?
        @Named("oauth2Application")
        public var oauth2Application: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Oauth2Application]?
        @Named("oauth2Connection")
        public var oauth2Connection: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Oauth2Connection]?
        @Named("observabilityConfiguration")
        public var observabilityConfiguration: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ObservabilityConfiguration]?
        @Named("observabilityData")
        public var observabilityData: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ObservabilityData]?
        @Named("observabilityFunnel")
        public var observabilityFunnel: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ObservabilityFunnel]?
        @Named("observabilityNotebook")
        public var observabilityNotebook: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ObservabilityNotebook]?
        @Named("oidcFederationPolicy")
        public var oidcFederationPolicy: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OidcFederationPolicy]?
        @Named("onDemandBuild")
        public var onDemandBuild: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OnDemandBuild]?
        @Named("onDemandConcurrency")
        public var onDemandConcurrency: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OnDemandConcurrency]?
        @Named("openTelemetryEndpoint")
        public var openTelemetryEndpoint: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OpenTelemetryEndpoint]?
        @Named("optionsAllowlist")
        public var optionsAllowlist: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OptionsAllowlist]?
        public var organization: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Organization]?
        @Named("organizationAdmin")
        public var organizationAdmin: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OrganizationAdmin]?
        @Named("organizationDomain")
        public var organizationDomain: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OrganizationDomain]?
        @Named("organizationMember")
        public var organizationMember: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OrganizationMember]?
        @Named("organizationTeam")
        public var organizationTeam: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OrganizationTeam]?
        @Named("ownEvent")
        public var ownEvent: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OwnEvent]?
        @Named("pageIntegrity")
        public var pageIntegrity: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PageIntegrity]?
        @Named("passwordProtection")
        public var passwordProtection: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PasswordProtection]?
        @Named("passwordProtectionInvoiceItem")
        public var passwordProtectionInvoiceItem: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PasswordProtectionInvoiceItem]?
        @Named("paymentMethod")
        public var paymentMethod: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PaymentMethod]?
        public var perimeter: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Perimeter]?
        @Named("perimeterLink")
        public var perimeterLink: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PerimeterLink]?
        public var permissions: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PermissionsValue]?
        public var postgres: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Postgres]?
        @Named("postgresDatabase")
        public var postgresDatabase: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PostgresDatabase]?
        @Named("postgresDatabasePreview")
        public var postgresDatabasePreview: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PostgresDatabasePreview]?
        @Named("postgresStoreTokenSet")
        public var postgresStoreTokenSet: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PostgresStoreTokenSet]?
        @Named("previewDeploymentSuffix")
        public var previewDeploymentSuffix: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PreviewDeploymentSuffix]?
        @Named("privateCloudAccount")
        public var privateCloudAccount: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PrivateCloudAccount]?
        @Named("privateLinkEndpoint")
        public var privateLinkEndpoint: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PrivateLinkEndpoint]?
        @Named("privateNpmUsage")
        public var privateNpmUsage: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PrivateNpmUsage]?
        @Named("productionAliasProtectionBypass")
        public var productionAliasProtectionBypass: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProductionAliasProtectionBypass]?
        @Named("productionShareableLink")
        public var productionShareableLink: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProductionShareableLink]?
        public var project: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Project]?
        @Named("projectAccessGroup")
        public var projectAccessGroup: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectAccessGroup]?
        @Named("projectAnalyticsSampling")
        public var projectAnalyticsSampling: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectAnalyticsSampling]?
        @Named("projectAnalyticsUsage")
        public var projectAnalyticsUsage: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectAnalyticsUsage]?
        @Named("projectCheck")
        public var projectCheck: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectCheck]?
        @Named("projectCheckRun")
        public var projectCheckRun: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectCheckRun]?
        @Named("projectDeploymentExpiration")
        public var projectDeploymentExpiration: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectDeploymentExpiration]?
        @Named("projectDeploymentHook")
        public var projectDeploymentHook: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectDeploymentHook]?
        @Named("projectDeploymentProtectionStrict")
        public var projectDeploymentProtectionStrict: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectDeploymentProtectionStrict]?
        @Named("projectDomain")
        public var projectDomain: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectDomain]?
        @Named("projectDomainCheckConfig")
        public var projectDomainCheckConfig: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectDomainCheckConfig]?
        @Named("projectDomainMove")
        public var projectDomainMove: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectDomainMove]?
        @Named("projectDomainVerify")
        public var projectDomainVerify: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectDomainVerify]?
        @Named("projectEnvVars")
        public var projectEnvVars: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectEnvVars]?
        @Named("projectEnvVarsProduction")
        public var projectEnvVarsProduction: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectEnvVarsProduction]?
        @Named("projectEnvVarsUnownedByIntegration")
        public var projectEnvVarsUnownedByIntegration: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectEnvVarsUnownedByIntegration]?
        @Named("projectEvent")
        public var projectEvent: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectEvent]?
        @Named("projectFlags")
        public var projectFlags: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectFlags]?
        @Named("projectFlagsOverride")
        public var projectFlagsOverride: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectFlagsOverride]?
        @Named("projectFlagsOverrideProduction")
        public var projectFlagsOverrideProduction: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectFlagsOverrideProduction]?
        @Named("projectFlagsProduction")
        public var projectFlagsProduction: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectFlagsProduction]?
        @Named("projectFlagsSdkKey")
        public var projectFlagsSdkKey: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectFlagsSdkKey]?
        @Named("projectFromV0")
        public var projectFromV0: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectFromV0]?
        @Named("projectId")
        public var projectId: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectId]?
        @Named("projectIntegrationConfiguration")
        public var projectIntegrationConfiguration: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectIntegrationConfiguration]?
        @Named("projectLink")
        public var projectLink: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectLink]?
        @Named("projectMember")
        public var projectMember: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectMember]?
        @Named("projectMonitoring")
        public var projectMonitoring: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectMonitoring]?
        @Named("projectOIDCToken")
        public var projectOidcToken: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectOIDCToken]?
        @Named("projectPermissions")
        public var projectPermissions: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectPermissions]?
        @Named("projectProductionBranch")
        public var projectProductionBranch: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectProductionBranch]?
        @Named("projectProtectionBypass")
        public var projectProtectionBypass: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectProtectionBypass]?
        @Named("projectRollingRelease")
        public var projectRollingRelease: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectRollingRelease]?
        @Named("projectRoutes")
        public var projectRoutes: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectRoutes]?
        @Named("projectSetting")
        public var projectSetting: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectSetting]?
        @Named("projectSupportCase")
        public var projectSupportCase: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectSupportCase]?
        @Named("projectSupportCaseComment")
        public var projectSupportCaseComment: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectSupportCaseComment]?
        @Named("projectTier")
        public var projectTier: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectTier]?
        @Named("projectTransfer")
        public var projectTransfer: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectTransfer]?
        @Named("projectTransferIn")
        public var projectTransferIn: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectTransferIn]?
        @Named("projectTransferOut")
        public var projectTransferOut: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectTransferOut]?
        @Named("projectTransferRequest")
        public var projectTransferRequest: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectTransferRequest]?
        @Named("projectUsage")
        public var projectUsage: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectUsage]?
        @Named("proTrialOnboarding")
        public var proTrialOnboarding: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProTrialOnboarding]?
        @Named("rateLimit")
        public var rateLimit: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.RateLimit]?
        public var redis: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Redis]?
        @Named("redisStoreTokenSet")
        public var redisStoreTokenSet: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.RedisStoreTokenSet]?
        @Named("remoteCaching")
        public var remoteCaching: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.RemoteCaching]?
        public var repository: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Repository]?
        @Named("samlConfig")
        public var samlConfig: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SamlConfig]?
        public var schedule: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Schedule]?
        @Named("schedulePayload")
        public var schedulePayload: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SchedulePayload]?
        @Named("schedulePayloadPreview")
        public var schedulePayloadPreview: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SchedulePayloadPreview]?
        @Named("schedulePreview")
        public var schedulePreview: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SchedulePreview]?
        @Named("seawallConfig")
        public var seawallConfig: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SeawallConfig]?
        public var secret: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Secret]?
        @Named("securityConfig")
        public var securityConfig: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SecurityConfig]?
        @Named("securityPlusConfiguration")
        public var securityPlusConfiguration: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SecurityPlusConfiguration]?
        @Named("sensitiveEnvironmentVariablePolicy")
        public var sensitiveEnvironmentVariablePolicy: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SensitiveEnvironmentVariablePolicy]?
        public var setting: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Setting]?
        @Named("shareableLink")
        public var shareableLink: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ShareableLink]?
        @Named("shareableLinkStrict")
        public var shareableLinkStrict: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ShareableLinkStrict]?
        @Named("sharedEnvVarConnection")
        public var sharedEnvVarConnection: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SharedEnvVarConnection]?
        @Named("sharedEnvVars")
        public var sharedEnvVars: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SharedEnvVars]?
        @Named("sharedEnvVarsProduction")
        public var sharedEnvVarsProduction: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SharedEnvVarsProduction]?
        @Named("skewProtection")
        public var skewProtection: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SkewProtection]?
        public var space: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Space]?
        @Named("spaceRun")
        public var spaceRun: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SpaceRun]?
        @Named("storeIsLocked")
        public var storeIsLocked: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.StoreIsLocked]?
        @Named("storeTokenSetSensitive")
        public var storeTokenSetSensitive: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.StoreTokenSetSensitive]?
        @Named("storeTransfer")
        public var storeTransfer: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.StoreTransfer]?
        @Named("supportCase")
        public var supportCase: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SupportCase]?
        @Named("supportCaseComment")
        public var supportCaseComment: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SupportCaseComment]?
        public var team: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Team]?
        @Named("teamAccessRequest")
        public var teamAccessRequest: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamAccessRequest]?
        @Named("teamFellowMembership")
        public var teamFellowMembership: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamFellowMembership]?
        @Named("teamGitExclusivity")
        public var teamGitExclusivity: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamGitExclusivity]?
        @Named("teamInvite")
        public var teamInvite: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamInvite]?
        @Named("teamInviteCode")
        public var teamInviteCode: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamInviteCode]?
        @Named("teamInviteLink")
        public var teamInviteLink: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamInviteLink]?
        @Named("teamJoin")
        public var teamJoin: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamJoin]?
        @Named("teamMemberMfaStatus")
        public var teamMemberMfaStatus: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamMemberMfaStatus]?
        @Named("teamMicrofrontends")
        public var teamMicrofrontends: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamMicrofrontends]?
        @Named("teamOwnMembership")
        public var teamOwnMembership: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamOwnMembership]?
        @Named("teamOwnMembershipDisconnectSAML")
        public var teamOwnMembershipDisconnectSaml: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamOwnMembershipDisconnectSAML]?
        @Named("teamSudo")
        public var teamSudo: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamSudo]?
        @Named("teamTokenInvalidation")
        public var teamTokenInvalidation: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamTokenInvalidation]?
        public var token: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Token]?
        @Named("toolbarComment")
        public var toolbarComment: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ToolbarComment]?
        @Named("trustedIps")
        public var trustedIps: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TrustedIps]?
        @Named("trustedSources")
        public var trustedSources: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TrustedSources]?
        public var usage: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Usage]?
        @Named("usageCycle")
        public var usageCycle: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.UsageCycle]?
        public var user: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.User]?
        @Named("userConnection")
        public var userConnection: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.UserConnection]?
        @Named("userMfaConfiguration")
        public var userMfaConfiguration: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.UserMfaConfiguration]?
        @Named("userPreference")
        public var userPreference: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.UserPreference]?
        @Named("userSudo")
        public var userSudo: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.UserSudo]?
        @Named("v0Chat")
        public var v0Chat: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.V0Chat]?
        @Named("vcrRepository")
        public var vcrRepository: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.VcrRepository]?
        @Named("vercelAppInstallation")
        public var vercelAppInstallation: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.VercelAppInstallation]?
        @Named("vercelAppInstallationRequest")
        public var vercelAppInstallationRequest: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.VercelAppInstallationRequest]?
        @Named("vercelAuth")
        public var vercelAuth: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.VercelAuth]?
        @Named("vercelRun")
        public var vercelRun: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.VercelRun]?
        @Named("vpcPeeringConnection")
        public var vpcPeeringConnection: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.VpcPeeringConnection]?
        @Named("webAnalytics")
        public var webAnalytics: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.WebAnalytics]?
        @Named("webAnalyticsPlan")
        public var webAnalyticsPlan: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.WebAnalyticsPlan]?
        @Named("webAuthn")
        public var webAuthn: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.WebAuthn]?
        public var webhook: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Webhook]?
        @Named("webhook-event")
        public var webhookEvent: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.WebhookEvent]?
        @Named("workflowRunData")
        public var workflowRunData: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.WorkflowRunData]?

        @inline(never)
        public init(
            accessGroup: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AccessGroup]? = nil,
            agent: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Agent]? = nil,
            aiGatewayApiKey: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayApiKey]? = nil,
            aiGatewayApiKeyBypassAll: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayApiKeyBypassAll]? = nil,
            aiGatewayApiKeyOwnedBySelf: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayApiKeyOwnedBySelf]? = nil,
            aiGatewayApiKeySpendAttribution: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayApiKeySpendAttribution]? = nil,
            aiGatewayApiKeyZdrExemption: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayApiKeyZdrExemption]? = nil,
            aiGatewayBudget: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayBudget]? = nil,
            aiGatewayBudgetOwnedBySelf: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayBudgetOwnedBySelf]? = nil,
            aiGatewayByokCredentials: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayByokCredentials]? = nil,
            aiGatewayCredits: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayCredits]? = nil,
            aiGatewayGuardrails: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayGuardrails]? = nil,
            aiGatewayInferenceHooks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayInferenceHooks]? = nil,
            aiGatewayPrivateModels: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayPrivateModels]? = nil,
            aiGatewayRules: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayRules]? = nil,
            aiGatewaySettings: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewaySettings]? = nil,
            aiGatewayTranscripts: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayTranscripts]? = nil,
            aiGatewayTranscriptsSettings: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayTranscriptsSettings]? = nil,
            aiGatewayUsage: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayUsage]? = nil,
            aiGatewayVirtualModelConfigs: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiGatewayVirtualModelConfigs]? = nil,
            aiTranscriptsFromSelf: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiTranscriptsFromSelf]? = nil,
            aiTranscriptsFromTeam: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AiTranscriptsFromTeam]? = nil,
            alertRules: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AlertRules]? = nil,
            alerts: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Alerts]? = nil,
            aliasGlobal: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AliasGlobal]? = nil,
            aliasProject: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AliasProject]? = nil,
            aliasProtectionBypass: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AliasProtectionBypass]? = nil,
            analytics: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Analytics]? = nil,
            analyticsSampling: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AnalyticsSampling]? = nil,
            analyticsUsage: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AnalyticsUsage]? = nil,
            apiKey: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ApiKey]? = nil,
            apiKeyAiGateway: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ApiKeyAiGateway]? = nil,
            apiKeyOwnedBySelf: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ApiKeyOwnedBySelf]? = nil,
            auditLog: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.AuditLog]? = nil,
            automation: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Automation]? = nil,
            billingAddress: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingAddress]? = nil,
            billingInformation: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingInformation]? = nil,
            billingInvoice: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingInvoice]? = nil,
            billingInvoiceEmailRecipient: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingInvoiceEmailRecipient]? = nil,
            billingInvoiceLanguage: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingInvoiceLanguage]? = nil,
            billingPlan: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingPlan]? = nil,
            billingPurchaseOrder: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingPurchaseOrder]? = nil,
            billingRefund: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingRefund]? = nil,
            billingTaxId: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BillingTaxId]? = nil,
            blob: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Blob]? = nil,
            blobStoreTokenSet: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BlobStoreTokenSet]? = nil,
            budget: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Budget]? = nil,
            buildMachine: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BuildMachine]? = nil,
            buildMachineDefault: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BuildMachineDefault]? = nil,
            bulkRedirects: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.BulkRedirects]? = nil,
            cacheArtifact: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CacheArtifact]? = nil,
            cacheArtifactUsageEvent: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CacheArtifactUsageEvent]? = nil,
            ciInvocations: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CiInvocations]? = nil,
            ciLogs: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CiLogs]? = nil,
            ciRepository: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CiRepository]? = nil,
            codeChecks: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CodeChecks]? = nil,
            codeOwners: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CodeOwners]? = nil,
            concurrentBuilds: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConcurrentBuilds]? = nil,
            connect: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Connect]? = nil,
            connectConfiguration: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnectConfiguration]? = nil,
            connectConfigurationLink: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnectConfigurationLink]? = nil,
            connectLogs: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnectLogs]? = nil,
            connexClient: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnexClient]? = nil,
            connexClientAccess: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnexClientAccess]? = nil,
            connexClientProject: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnexClientProject]? = nil,
            connexContact: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnexContact]? = nil,
            connexInstallation: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnexInstallation]? = nil,
            connexToken: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ConnexToken]? = nil,
            cursorOriginInstallation: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.CursorOriginInstallation]? = nil,
            dataCacheBillingSettings: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DataCacheBillingSettings]? = nil,
            dataCacheNamespace: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DataCacheNamespace]? = nil,
            defaultDeploymentProtection: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DefaultDeploymentProtection]? = nil,
            deployment: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Deployment]? = nil,
            deploymentBuildLogs: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentBuildLogs]? = nil,
            deploymentCheck: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentCheck]? = nil,
            deploymentCheckPreview: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentCheckPreview]? = nil,
            deploymentCheckReRunFromProductionBranch: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentCheckReRunFromProductionBranch]? = nil,
            deploymentPolicy: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentPolicy]? = nil,
            deploymentPreview: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentPreview]? = nil,
            deploymentPrivate: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentPrivate]? = nil,
            deploymentProductionGit: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentProductionGit]? = nil,
            deploymentPromote: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentPromote]? = nil,
            deploymentProtectionException: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentProtectionException]? = nil,
            deploymentRollback: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentRollback]? = nil,
            deploymentV0: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DeploymentV0]? = nil,
            desktopDevice: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DesktopDevice]? = nil,
            domain: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Domain]? = nil,
            domainAcceptDelegation: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainAcceptDelegation]? = nil,
            domainAuthCodes: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainAuthCodes]? = nil,
            domainCertificate: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainCertificate]? = nil,
            domainCheckConfig: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainCheckConfig]? = nil,
            domainMove: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainMove]? = nil,
            domainPurchase: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainPurchase]? = nil,
            domainRecord: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainRecord]? = nil,
            domainTransferIn: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.DomainTransferIn]? = nil,
            drain: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Drain]? = nil,
            drive: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Drive]? = nil,
            edgeCacheNamespace: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.EdgeCacheNamespace]? = nil,
            edgeConfig: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.EdgeConfig]? = nil,
            edgeConfigItem: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.EdgeConfigItem]? = nil,
            edgeConfigSchema: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.EdgeConfigSchema]? = nil,
            edgeConfigToken: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.EdgeConfigToken]? = nil,
            emaSetup: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.EmaSetup]? = nil,
            endpointVerification: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.EndpointVerification]? = nil,
            environments: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Environments]? = nil,
            event: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Event]? = nil,
            fileUpload: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.FileUpload]? = nil,
            flagsExplorerSubscription: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.FlagsExplorerSubscription]? = nil,
            gitCredentialGrant: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.GitCredentialGrant]? = nil,
            githubUsage: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.GithubUsage]? = nil,
            gitRepository: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.GitRepository]? = nil,
            imageOptimizationNewPrice: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ImageOptimizationNewPrice]? = nil,
            integration: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Integration]? = nil,
            integrationAccount: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationAccount]? = nil,
            integrationConfiguration: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationConfiguration]? = nil,
            integrationConfigurationProjects: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationConfigurationProjects]? = nil,
            integrationConfigurationRole: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationConfigurationRole]? = nil,
            integrationConfigurationTransfer: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationConfigurationTransfer]? = nil,
            integrationDeploymentAction: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationDeploymentAction]? = nil,
            integrationEvent: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationEvent]? = nil,
            integrationLog: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationLog]? = nil,
            integrationPullRequest: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationPullRequest]? = nil,
            integrationResource: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationResource]? = nil,
            integrationResourceData: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationResourceData]? = nil,
            integrationResourceReplCommand: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationResourceReplCommand]? = nil,
            integrationResourceSecrets: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationResourceSecrets]? = nil,
            integrationSsoSession: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationSSOSession]? = nil,
            integrationStoreTokenSet: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationStoreTokenSet]? = nil,
            integrationStrict: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationStrict]? = nil,
            integrationVercelConfigurationOverride: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IntegrationVercelConfigurationOverride]? = nil,
            ipBlocking: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.IpBlocking]? = nil,
            job: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Job]? = nil,
            jobGlobal: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.JobGlobal]? = nil,
            kmsIssuer: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.KmsIssuer]? = nil,
            kmsProjectGrant: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.KmsProjectGrant]? = nil,
            kmsSignature: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.KmsSignature]? = nil,
            logDrain: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.LogDrain]? = nil,
            logs: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Logs]? = nil,
            logsPreset: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.LogsPreset]? = nil,
            marketplaceBillingData: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MarketplaceBillingData]? = nil,
            marketplaceExperimentationEdgeConfigData: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MarketplaceExperimentationEdgeConfigData]? = nil,
            marketplaceExperimentationItem: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MarketplaceExperimentationItem]? = nil,
            marketplaceFlexCommit: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MarketplaceFlexCommit]? = nil,
            marketplaceInstallationMember: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MarketplaceInstallationMember]? = nil,
            marketplaceInvoice: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MarketplaceInvoice]? = nil,
            marketplaceSettings: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MarketplaceSettings]? = nil,
            messageboard: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Messageboard]? = nil,
            messageboardChannel: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MessageboardChannel]? = nil,
            messageboardMessage: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MessageboardMessage]? = nil,
            messageboardModeration: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MessageboardModeration]? = nil,
            messageboardReaction: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MessageboardReaction]? = nil,
            messageboardTask: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MessageboardTask]? = nil,
            monitoring: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Monitoring]? = nil,
            monitoringAlert: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MonitoringAlert]? = nil,
            monitoringChart: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MonitoringChart]? = nil,
            monitoringQuery: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MonitoringQuery]? = nil,
            monitoringSettings: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.MonitoringSettings]? = nil,
            notificationCustomerBudget: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationCustomerBudget]? = nil,
            notificationDeploymentFailed: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDeploymentFailed]? = nil,
            notificationDomainConfiguration: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDomainConfiguration]? = nil,
            notificationDomainExpire: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDomainExpire]? = nil,
            notificationDomainMoved: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDomainMoved]? = nil,
            notificationDomainPurchase: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDomainPurchase]? = nil,
            notificationDomainRenewal: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDomainRenewal]? = nil,
            notificationDomainTransfer: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDomainTransfer]? = nil,
            notificationDomainUnverified: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationDomainUnverified]? = nil,
            notificationMonitoringAlert: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationMonitoringAlert]? = nil,
            notificationPaymentFailed: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationPaymentFailed]? = nil,
            notificationPreferences: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationPreferences]? = nil,
            notificationStatementOfReasons: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationStatementOfReasons]? = nil,
            notificationUsageAlert: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.NotificationUsageAlert]? = nil,
            oauth2Application: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Oauth2Application]? = nil,
            oauth2Connection: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Oauth2Connection]? = nil,
            observabilityConfiguration: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ObservabilityConfiguration]? = nil,
            observabilityData: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ObservabilityData]? = nil,
            observabilityFunnel: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ObservabilityFunnel]? = nil,
            observabilityNotebook: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ObservabilityNotebook]? = nil,
            oidcFederationPolicy: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OidcFederationPolicy]? = nil,
            onDemandBuild: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OnDemandBuild]? = nil,
            onDemandConcurrency: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OnDemandConcurrency]? = nil,
            openTelemetryEndpoint: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OpenTelemetryEndpoint]? = nil,
            optionsAllowlist: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OptionsAllowlist]? = nil,
            organization: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Organization]? = nil,
            organizationAdmin: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OrganizationAdmin]? = nil,
            organizationDomain: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OrganizationDomain]? = nil,
            organizationMember: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OrganizationMember]? = nil,
            organizationTeam: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OrganizationTeam]? = nil,
            ownEvent: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.OwnEvent]? = nil,
            pageIntegrity: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PageIntegrity]? = nil,
            passwordProtection: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PasswordProtection]? = nil,
            passwordProtectionInvoiceItem: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PasswordProtectionInvoiceItem]? = nil,
            paymentMethod: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PaymentMethod]? = nil,
            perimeter: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Perimeter]? = nil,
            perimeterLink: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PerimeterLink]? = nil,
            permissions: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PermissionsValue]? = nil,
            postgres: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Postgres]? = nil,
            postgresDatabase: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PostgresDatabase]? = nil,
            postgresDatabasePreview: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PostgresDatabasePreview]? = nil,
            postgresStoreTokenSet: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PostgresStoreTokenSet]? = nil,
            previewDeploymentSuffix: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PreviewDeploymentSuffix]? = nil,
            privateCloudAccount: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PrivateCloudAccount]? = nil,
            privateLinkEndpoint: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PrivateLinkEndpoint]? = nil,
            privateNpmUsage: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.PrivateNpmUsage]? = nil,
            productionAliasProtectionBypass: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProductionAliasProtectionBypass]? = nil,
            productionShareableLink: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProductionShareableLink]? = nil,
            project: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Project]? = nil,
            projectAccessGroup: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectAccessGroup]? = nil,
            projectAnalyticsSampling: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectAnalyticsSampling]? = nil,
            projectAnalyticsUsage: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectAnalyticsUsage]? = nil,
            projectCheck: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectCheck]? = nil,
            projectCheckRun: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectCheckRun]? = nil,
            projectDeploymentExpiration: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectDeploymentExpiration]? = nil,
            projectDeploymentHook: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectDeploymentHook]? = nil,
            projectDeploymentProtectionStrict: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectDeploymentProtectionStrict]? = nil,
            projectDomain: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectDomain]? = nil,
            projectDomainCheckConfig: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectDomainCheckConfig]? = nil,
            projectDomainMove: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectDomainMove]? = nil,
            projectDomainVerify: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectDomainVerify]? = nil,
            projectEnvVars: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectEnvVars]? = nil,
            projectEnvVarsProduction: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectEnvVarsProduction]? = nil,
            projectEnvVarsUnownedByIntegration: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectEnvVarsUnownedByIntegration]? = nil,
            projectEvent: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectEvent]? = nil,
            projectFlags: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectFlags]? = nil,
            projectFlagsOverride: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectFlagsOverride]? = nil,
            projectFlagsOverrideProduction: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectFlagsOverrideProduction]? = nil,
            projectFlagsProduction: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectFlagsProduction]? = nil,
            projectFlagsSdkKey: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectFlagsSdkKey]? = nil,
            projectFromV0: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectFromV0]? = nil,
            projectId: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectId]? = nil,
            projectIntegrationConfiguration: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectIntegrationConfiguration]? = nil,
            projectLink: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectLink]? = nil,
            projectMember: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectMember]? = nil,
            projectMonitoring: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectMonitoring]? = nil,
            projectOidcToken: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectOIDCToken]? = nil,
            projectPermissions: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectPermissions]? = nil,
            projectProductionBranch: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectProductionBranch]? = nil,
            projectProtectionBypass: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectProtectionBypass]? = nil,
            projectRollingRelease: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectRollingRelease]? = nil,
            projectRoutes: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectRoutes]? = nil,
            projectSetting: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectSetting]? = nil,
            projectSupportCase: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectSupportCase]? = nil,
            projectSupportCaseComment: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectSupportCaseComment]? = nil,
            projectTier: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectTier]? = nil,
            projectTransfer: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectTransfer]? = nil,
            projectTransferIn: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectTransferIn]? = nil,
            projectTransferOut: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectTransferOut]? = nil,
            projectTransferRequest: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectTransferRequest]? = nil,
            projectUsage: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProjectUsage]? = nil,
            proTrialOnboarding: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ProTrialOnboarding]? = nil,
            rateLimit: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.RateLimit]? = nil,
            redis: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Redis]? = nil,
            redisStoreTokenSet: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.RedisStoreTokenSet]? = nil,
            remoteCaching: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.RemoteCaching]? = nil,
            repository: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Repository]? = nil,
            samlConfig: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SamlConfig]? = nil,
            schedule: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Schedule]? = nil,
            schedulePayload: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SchedulePayload]? = nil,
            schedulePayloadPreview: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SchedulePayloadPreview]? = nil,
            schedulePreview: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SchedulePreview]? = nil,
            seawallConfig: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SeawallConfig]? = nil,
            secret: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Secret]? = nil,
            securityConfig: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SecurityConfig]? = nil,
            securityPlusConfiguration: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SecurityPlusConfiguration]? = nil,
            sensitiveEnvironmentVariablePolicy: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SensitiveEnvironmentVariablePolicy]? = nil,
            setting: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Setting]? = nil,
            shareableLink: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ShareableLink]? = nil,
            shareableLinkStrict: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ShareableLinkStrict]? = nil,
            sharedEnvVarConnection: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SharedEnvVarConnection]? = nil,
            sharedEnvVars: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SharedEnvVars]? = nil,
            sharedEnvVarsProduction: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SharedEnvVarsProduction]? = nil,
            skewProtection: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SkewProtection]? = nil,
            space: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Space]? = nil,
            spaceRun: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SpaceRun]? = nil,
            storeIsLocked: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.StoreIsLocked]? = nil,
            storeTokenSetSensitive: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.StoreTokenSetSensitive]? = nil,
            storeTransfer: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.StoreTransfer]? = nil,
            supportCase: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SupportCase]? = nil,
            supportCaseComment: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.SupportCaseComment]? = nil,
            team: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Team]? = nil,
            teamAccessRequest: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamAccessRequest]? = nil,
            teamFellowMembership: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamFellowMembership]? = nil,
            teamGitExclusivity: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamGitExclusivity]? = nil,
            teamInvite: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamInvite]? = nil,
            teamInviteCode: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamInviteCode]? = nil,
            teamInviteLink: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamInviteLink]? = nil,
            teamJoin: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamJoin]? = nil,
            teamMemberMfaStatus: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamMemberMfaStatus]? = nil,
            teamMicrofrontends: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamMicrofrontends]? = nil,
            teamOwnMembership: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamOwnMembership]? = nil,
            teamOwnMembershipDisconnectSaml: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamOwnMembershipDisconnectSAML]? = nil,
            teamSudo: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamSudo]? = nil,
            teamTokenInvalidation: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TeamTokenInvalidation]? = nil,
            token: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Token]? = nil,
            toolbarComment: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.ToolbarComment]? = nil,
            trustedIps: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TrustedIps]? = nil,
            trustedSources: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.TrustedSources]? = nil,
            usage: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Usage]? = nil,
            usageCycle: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.UsageCycle]? = nil,
            user: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.User]? = nil,
            userConnection: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.UserConnection]? = nil,
            userMfaConfiguration: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.UserMfaConfiguration]? = nil,
            userPreference: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.UserPreference]? = nil,
            userSudo: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.UserSudo]? = nil,
            v0Chat: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.V0Chat]? = nil,
            vcrRepository: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.VcrRepository]? = nil,
            vercelAppInstallation: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.VercelAppInstallation]? = nil,
            vercelAppInstallationRequest: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.VercelAppInstallationRequest]? = nil,
            vercelAuth: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.VercelAuth]? = nil,
            vercelRun: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.VercelRun]? = nil,
            vpcPeeringConnection: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.VpcPeeringConnection]? = nil,
            webAnalytics: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.WebAnalytics]? = nil,
            webAnalyticsPlan: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.WebAnalyticsPlan]? = nil,
            webAuthn: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.WebAuthn]? = nil,
            webhook: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.Webhook]? = nil,
            webhookEvent: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.WebhookEvent]? = nil,
            workflowRunData: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions.WorkflowRunData]? = nil
        ) {
            self.accessGroup = accessGroup
            self.agent = agent
            self.aiGatewayApiKey = aiGatewayApiKey
            self.aiGatewayApiKeyBypassAll = aiGatewayApiKeyBypassAll
            self.aiGatewayApiKeyOwnedBySelf = aiGatewayApiKeyOwnedBySelf
            self.aiGatewayApiKeySpendAttribution = aiGatewayApiKeySpendAttribution
            self.aiGatewayApiKeyZdrExemption = aiGatewayApiKeyZdrExemption
            self.aiGatewayBudget = aiGatewayBudget
            self.aiGatewayBudgetOwnedBySelf = aiGatewayBudgetOwnedBySelf
            self.aiGatewayByokCredentials = aiGatewayByokCredentials
            self.aiGatewayCredits = aiGatewayCredits
            self.aiGatewayGuardrails = aiGatewayGuardrails
            self.aiGatewayInferenceHooks = aiGatewayInferenceHooks
            self.aiGatewayPrivateModels = aiGatewayPrivateModels
            self.aiGatewayRules = aiGatewayRules
            self.aiGatewaySettings = aiGatewaySettings
            self.aiGatewayTranscripts = aiGatewayTranscripts
            self.aiGatewayTranscriptsSettings = aiGatewayTranscriptsSettings
            self.aiGatewayUsage = aiGatewayUsage
            self.aiGatewayVirtualModelConfigs = aiGatewayVirtualModelConfigs
            self.aiTranscriptsFromSelf = aiTranscriptsFromSelf
            self.aiTranscriptsFromTeam = aiTranscriptsFromTeam
            self.alertRules = alertRules
            self.alerts = alerts
            self.aliasGlobal = aliasGlobal
            self.aliasProject = aliasProject
            self.aliasProtectionBypass = aliasProtectionBypass
            self.analytics = analytics
            self.analyticsSampling = analyticsSampling
            self.analyticsUsage = analyticsUsage
            self.apiKey = apiKey
            self.apiKeyAiGateway = apiKeyAiGateway
            self.apiKeyOwnedBySelf = apiKeyOwnedBySelf
            self.auditLog = auditLog
            self.automation = automation
            self.billingAddress = billingAddress
            self.billingInformation = billingInformation
            self.billingInvoice = billingInvoice
            self.billingInvoiceEmailRecipient = billingInvoiceEmailRecipient
            self.billingInvoiceLanguage = billingInvoiceLanguage
            self.billingPlan = billingPlan
            self.billingPurchaseOrder = billingPurchaseOrder
            self.billingRefund = billingRefund
            self.billingTaxId = billingTaxId
            self.blob = blob
            self.blobStoreTokenSet = blobStoreTokenSet
            self.budget = budget
            self.buildMachine = buildMachine
            self.buildMachineDefault = buildMachineDefault
            self.bulkRedirects = bulkRedirects
            self.cacheArtifact = cacheArtifact
            self.cacheArtifactUsageEvent = cacheArtifactUsageEvent
            self.ciInvocations = ciInvocations
            self.ciLogs = ciLogs
            self.ciRepository = ciRepository
            self.codeChecks = codeChecks
            self.codeOwners = codeOwners
            self.concurrentBuilds = concurrentBuilds
            self.connect = connect
            self.connectConfiguration = connectConfiguration
            self.connectConfigurationLink = connectConfigurationLink
            self.connectLogs = connectLogs
            self.connexClient = connexClient
            self.connexClientAccess = connexClientAccess
            self.connexClientProject = connexClientProject
            self.connexContact = connexContact
            self.connexInstallation = connexInstallation
            self.connexToken = connexToken
            self.cursorOriginInstallation = cursorOriginInstallation
            self.dataCacheBillingSettings = dataCacheBillingSettings
            self.dataCacheNamespace = dataCacheNamespace
            self.defaultDeploymentProtection = defaultDeploymentProtection
            self.deployment = deployment
            self.deploymentBuildLogs = deploymentBuildLogs
            self.deploymentCheck = deploymentCheck
            self.deploymentCheckPreview = deploymentCheckPreview
            self.deploymentCheckReRunFromProductionBranch = deploymentCheckReRunFromProductionBranch
            self.deploymentPolicy = deploymentPolicy
            self.deploymentPreview = deploymentPreview
            self.deploymentPrivate = deploymentPrivate
            self.deploymentProductionGit = deploymentProductionGit
            self.deploymentPromote = deploymentPromote
            self.deploymentProtectionException = deploymentProtectionException
            self.deploymentRollback = deploymentRollback
            self.deploymentV0 = deploymentV0
            self.desktopDevice = desktopDevice
            self.domain = domain
            self.domainAcceptDelegation = domainAcceptDelegation
            self.domainAuthCodes = domainAuthCodes
            self.domainCertificate = domainCertificate
            self.domainCheckConfig = domainCheckConfig
            self.domainMove = domainMove
            self.domainPurchase = domainPurchase
            self.domainRecord = domainRecord
            self.domainTransferIn = domainTransferIn
            self.drain = drain
            self.drive = drive
            self.edgeCacheNamespace = edgeCacheNamespace
            self.edgeConfig = edgeConfig
            self.edgeConfigItem = edgeConfigItem
            self.edgeConfigSchema = edgeConfigSchema
            self.edgeConfigToken = edgeConfigToken
            self.emaSetup = emaSetup
            self.endpointVerification = endpointVerification
            self.environments = environments
            self.event = event
            self.fileUpload = fileUpload
            self.flagsExplorerSubscription = flagsExplorerSubscription
            self.gitCredentialGrant = gitCredentialGrant
            self.githubUsage = githubUsage
            self.gitRepository = gitRepository
            self.imageOptimizationNewPrice = imageOptimizationNewPrice
            self.integration = integration
            self.integrationAccount = integrationAccount
            self.integrationConfiguration = integrationConfiguration
            self.integrationConfigurationProjects = integrationConfigurationProjects
            self.integrationConfigurationRole = integrationConfigurationRole
            self.integrationConfigurationTransfer = integrationConfigurationTransfer
            self.integrationDeploymentAction = integrationDeploymentAction
            self.integrationEvent = integrationEvent
            self.integrationLog = integrationLog
            self.integrationPullRequest = integrationPullRequest
            self.integrationResource = integrationResource
            self.integrationResourceData = integrationResourceData
            self.integrationResourceReplCommand = integrationResourceReplCommand
            self.integrationResourceSecrets = integrationResourceSecrets
            self.integrationSsoSession = integrationSsoSession
            self.integrationStoreTokenSet = integrationStoreTokenSet
            self.integrationStrict = integrationStrict
            self.integrationVercelConfigurationOverride = integrationVercelConfigurationOverride
            self.ipBlocking = ipBlocking
            self.job = job
            self.jobGlobal = jobGlobal
            self.kmsIssuer = kmsIssuer
            self.kmsProjectGrant = kmsProjectGrant
            self.kmsSignature = kmsSignature
            self.logDrain = logDrain
            self.logs = logs
            self.logsPreset = logsPreset
            self.marketplaceBillingData = marketplaceBillingData
            self.marketplaceExperimentationEdgeConfigData = marketplaceExperimentationEdgeConfigData
            self.marketplaceExperimentationItem = marketplaceExperimentationItem
            self.marketplaceFlexCommit = marketplaceFlexCommit
            self.marketplaceInstallationMember = marketplaceInstallationMember
            self.marketplaceInvoice = marketplaceInvoice
            self.marketplaceSettings = marketplaceSettings
            self.messageboard = messageboard
            self.messageboardChannel = messageboardChannel
            self.messageboardMessage = messageboardMessage
            self.messageboardModeration = messageboardModeration
            self.messageboardReaction = messageboardReaction
            self.messageboardTask = messageboardTask
            self.monitoring = monitoring
            self.monitoringAlert = monitoringAlert
            self.monitoringChart = monitoringChart
            self.monitoringQuery = monitoringQuery
            self.monitoringSettings = monitoringSettings
            self.notificationCustomerBudget = notificationCustomerBudget
            self.notificationDeploymentFailed = notificationDeploymentFailed
            self.notificationDomainConfiguration = notificationDomainConfiguration
            self.notificationDomainExpire = notificationDomainExpire
            self.notificationDomainMoved = notificationDomainMoved
            self.notificationDomainPurchase = notificationDomainPurchase
            self.notificationDomainRenewal = notificationDomainRenewal
            self.notificationDomainTransfer = notificationDomainTransfer
            self.notificationDomainUnverified = notificationDomainUnverified
            self.notificationMonitoringAlert = notificationMonitoringAlert
            self.notificationPaymentFailed = notificationPaymentFailed
            self.notificationPreferences = notificationPreferences
            self.notificationStatementOfReasons = notificationStatementOfReasons
            self.notificationUsageAlert = notificationUsageAlert
            self.oauth2Application = oauth2Application
            self.oauth2Connection = oauth2Connection
            self.observabilityConfiguration = observabilityConfiguration
            self.observabilityData = observabilityData
            self.observabilityFunnel = observabilityFunnel
            self.observabilityNotebook = observabilityNotebook
            self.oidcFederationPolicy = oidcFederationPolicy
            self.onDemandBuild = onDemandBuild
            self.onDemandConcurrency = onDemandConcurrency
            self.openTelemetryEndpoint = openTelemetryEndpoint
            self.optionsAllowlist = optionsAllowlist
            self.organization = organization
            self.organizationAdmin = organizationAdmin
            self.organizationDomain = organizationDomain
            self.organizationMember = organizationMember
            self.organizationTeam = organizationTeam
            self.ownEvent = ownEvent
            self.pageIntegrity = pageIntegrity
            self.passwordProtection = passwordProtection
            self.passwordProtectionInvoiceItem = passwordProtectionInvoiceItem
            self.paymentMethod = paymentMethod
            self.perimeter = perimeter
            self.perimeterLink = perimeterLink
            self.permissions = permissions
            self.postgres = postgres
            self.postgresDatabase = postgresDatabase
            self.postgresDatabasePreview = postgresDatabasePreview
            self.postgresStoreTokenSet = postgresStoreTokenSet
            self.previewDeploymentSuffix = previewDeploymentSuffix
            self.privateCloudAccount = privateCloudAccount
            self.privateLinkEndpoint = privateLinkEndpoint
            self.privateNpmUsage = privateNpmUsage
            self.productionAliasProtectionBypass = productionAliasProtectionBypass
            self.productionShareableLink = productionShareableLink
            self.project = project
            self.projectAccessGroup = projectAccessGroup
            self.projectAnalyticsSampling = projectAnalyticsSampling
            self.projectAnalyticsUsage = projectAnalyticsUsage
            self.projectCheck = projectCheck
            self.projectCheckRun = projectCheckRun
            self.projectDeploymentExpiration = projectDeploymentExpiration
            self.projectDeploymentHook = projectDeploymentHook
            self.projectDeploymentProtectionStrict = projectDeploymentProtectionStrict
            self.projectDomain = projectDomain
            self.projectDomainCheckConfig = projectDomainCheckConfig
            self.projectDomainMove = projectDomainMove
            self.projectDomainVerify = projectDomainVerify
            self.projectEnvVars = projectEnvVars
            self.projectEnvVarsProduction = projectEnvVarsProduction
            self.projectEnvVarsUnownedByIntegration = projectEnvVarsUnownedByIntegration
            self.projectEvent = projectEvent
            self.projectFlags = projectFlags
            self.projectFlagsOverride = projectFlagsOverride
            self.projectFlagsOverrideProduction = projectFlagsOverrideProduction
            self.projectFlagsProduction = projectFlagsProduction
            self.projectFlagsSdkKey = projectFlagsSdkKey
            self.projectFromV0 = projectFromV0
            self.projectId = projectId
            self.projectIntegrationConfiguration = projectIntegrationConfiguration
            self.projectLink = projectLink
            self.projectMember = projectMember
            self.projectMonitoring = projectMonitoring
            self.projectOidcToken = projectOidcToken
            self.projectPermissions = projectPermissions
            self.projectProductionBranch = projectProductionBranch
            self.projectProtectionBypass = projectProtectionBypass
            self.projectRollingRelease = projectRollingRelease
            self.projectRoutes = projectRoutes
            self.projectSetting = projectSetting
            self.projectSupportCase = projectSupportCase
            self.projectSupportCaseComment = projectSupportCaseComment
            self.projectTier = projectTier
            self.projectTransfer = projectTransfer
            self.projectTransferIn = projectTransferIn
            self.projectTransferOut = projectTransferOut
            self.projectTransferRequest = projectTransferRequest
            self.projectUsage = projectUsage
            self.proTrialOnboarding = proTrialOnboarding
            self.rateLimit = rateLimit
            self.redis = redis
            self.redisStoreTokenSet = redisStoreTokenSet
            self.remoteCaching = remoteCaching
            self.repository = repository
            self.samlConfig = samlConfig
            self.schedule = schedule
            self.schedulePayload = schedulePayload
            self.schedulePayloadPreview = schedulePayloadPreview
            self.schedulePreview = schedulePreview
            self.seawallConfig = seawallConfig
            self.secret = secret
            self.securityConfig = securityConfig
            self.securityPlusConfiguration = securityPlusConfiguration
            self.sensitiveEnvironmentVariablePolicy = sensitiveEnvironmentVariablePolicy
            self.setting = setting
            self.shareableLink = shareableLink
            self.shareableLinkStrict = shareableLinkStrict
            self.sharedEnvVarConnection = sharedEnvVarConnection
            self.sharedEnvVars = sharedEnvVars
            self.sharedEnvVarsProduction = sharedEnvVarsProduction
            self.skewProtection = skewProtection
            self.space = space
            self.spaceRun = spaceRun
            self.storeIsLocked = storeIsLocked
            self.storeTokenSetSensitive = storeTokenSetSensitive
            self.storeTransfer = storeTransfer
            self.supportCase = supportCase
            self.supportCaseComment = supportCaseComment
            self.team = team
            self.teamAccessRequest = teamAccessRequest
            self.teamFellowMembership = teamFellowMembership
            self.teamGitExclusivity = teamGitExclusivity
            self.teamInvite = teamInvite
            self.teamInviteCode = teamInviteCode
            self.teamInviteLink = teamInviteLink
            self.teamJoin = teamJoin
            self.teamMemberMfaStatus = teamMemberMfaStatus
            self.teamMicrofrontends = teamMicrofrontends
            self.teamOwnMembership = teamOwnMembership
            self.teamOwnMembershipDisconnectSaml = teamOwnMembershipDisconnectSaml
            self.teamSudo = teamSudo
            self.teamTokenInvalidation = teamTokenInvalidation
            self.token = token
            self.toolbarComment = toolbarComment
            self.trustedIps = trustedIps
            self.trustedSources = trustedSources
            self.usage = usage
            self.usageCycle = usageCycle
            self.user = user
            self.userConnection = userConnection
            self.userMfaConfiguration = userMfaConfiguration
            self.userPreference = userPreference
            self.userSudo = userSudo
            self.v0Chat = v0Chat
            self.vcrRepository = vcrRepository
            self.vercelAppInstallation = vercelAppInstallation
            self.vercelAppInstallationRequest = vercelAppInstallationRequest
            self.vercelAuth = vercelAuth
            self.vercelRun = vercelRun
            self.vpcPeeringConnection = vpcPeeringConnection
            self.webAnalytics = webAnalytics
            self.webAnalyticsPlan = webAnalyticsPlan
            self.webAuthn = webAuthn
            self.webhook = webhook
            self.webhookEvent = webhookEvent
            self.workflowRunData = workflowRunData
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    public enum ProtectionBypass: Hashable, Sendable, JSON.Coded {
        indirect case integrationAutomationBypass(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass.IntegrationAutomationBypass)
        indirect case appAutomationBypass(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass.AppAutomationBypass)
        indirect case automationBypass(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass.AutomationBypass)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtectionConfig: Hashable, Sendable, JSON.Coded {
        @Named("sandboxUrls")
        public var sandboxUrls: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionConfig.SandboxUrls?

        public init(sandboxUrls: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionConfig.SandboxUrls? = nil) {
            self.sandboxUrls = sandboxUrls
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceConfig: Hashable, Sendable, JSON.Coded {
        @Named("functionDefaultRegions")
        public var functionDefaultRegions: [String]
        @Named("buildMachine")
        public var buildMachine: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildMachine?
        @Named("buildMachineElasticLastUpdated")
        public var buildMachineElasticLastUpdated: Double?
        @Named("buildMachineElasticReason")
        public var buildMachineElasticReason: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildMachineElasticReason?
        @Named("buildMachineElasticTransition")
        public var buildMachineElasticTransition: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildMachineElasticTransition?
        @Named("buildMachineSelection")
        public var buildMachineSelection: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildMachineSelection?
        @Named("buildQueue")
        public var buildQueue: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildQueue?
        @Named("elasticBuildMachine")
        public var elasticBuildMachine: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine?
        @Named("elasticConcurrencyEnabled")
        public var elasticConcurrencyEnabled: Bool?
        @Named("enableFunctionsBeta")
        public var enableFunctionsBeta: Bool?
        public var fluid: Bool?
        @Named("functionDefaultMemoryType")
        public var functionDefaultMemoryType: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.FunctionDefaultMemoryType?
        @Named("functionDefaultTimeout")
        public var functionDefaultTimeout: Double?
        @Named("functionZeroConfigFailover")
        public var functionZeroConfigFailover: Bool?
        @Named("isNSNBDisabled")
        public var isNsnbDisabled: Bool?
        @Named("buildMachineType")
        public var buildMachineType: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildMachineType?

        public init(
            functionDefaultRegions: [String],
            buildMachine: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildMachine? = nil,
            buildMachineElasticLastUpdated: Double? = nil,
            buildMachineElasticReason: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildMachineElasticReason? = nil,
            buildMachineElasticTransition: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildMachineElasticTransition? = nil,
            buildMachineSelection: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildMachineSelection? = nil,
            buildQueue: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildQueue? = nil,
            elasticBuildMachine: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.ElasticBuildMachine? = nil,
            elasticConcurrencyEnabled: Bool? = nil,
            enableFunctionsBeta: Bool? = nil,
            fluid: Bool? = nil,
            functionDefaultMemoryType: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.FunctionDefaultMemoryType? = nil,
            functionDefaultTimeout: Double? = nil,
            functionZeroConfigFailover: Bool? = nil,
            isNsnbDisabled: Bool? = nil,
            buildMachineType: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig.BuildMachineType? = nil
        ) {
            self.functionDefaultRegions = functionDefaultRegions
            self.buildMachine = buildMachine
            self.buildMachineElasticLastUpdated = buildMachineElasticLastUpdated
            self.buildMachineElasticReason = buildMachineElasticReason
            self.buildMachineElasticTransition = buildMachineElasticTransition
            self.buildMachineSelection = buildMachineSelection
            self.buildQueue = buildQueue
            self.elasticBuildMachine = elasticBuildMachine
            self.elasticConcurrencyEnabled = elasticConcurrencyEnabled
            self.enableFunctionsBeta = enableFunctionsBeta
            self.fluid = fluid
            self.functionDefaultMemoryType = functionDefaultMemoryType
            self.functionDefaultTimeout = functionDefaultTimeout
            self.functionZeroConfigFailover = functionZeroConfigFailover
            self.isNsnbDisabled = isNsnbDisabled
            self.buildMachineType = buildMachineType
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollbackDescription: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var description: String
        public var principal: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            createdAt: Double,
            description: String,
            principal: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription.Principal? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.createdAt = createdAt
            self.description = description
            self.principal = principal
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollingRelease: Hashable, Sendable, JSON.Coded {
        public var target: String
        @Named("canaryResponseHeader")
        public var canaryResponseHeader: Bool?
        public var stages: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollingRelease.Stages]?

        public init(target: String, canaryResponseHeader: Bool? = nil, stages: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollingRelease.Stages]? = nil) {
            self.target = target
            self.canaryResponseHeader = canaryResponseHeader
            self.stages = stages
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sandbox: Hashable, Sendable, JSON.Coded {
        @Named("failoverRegions")
        public var failoverRegions: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Sandbox.FailoverRegions]?
        public var region: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Sandbox.Region?

        public init(
            failoverRegions: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Sandbox.FailoverRegions]? = nil,
            region: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Sandbox.Region? = nil
        ) {
            self.failoverRegions = failoverRegions
            self.region = region
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Security: Hashable, Sendable, JSON.Coded {
        @Named("attackModeActiveUntil")
        public var attackModeActiveUntil: Double?
        @Named("attackModeEnabled")
        public var attackModeEnabled: Bool?
        @Named("attackModeUpdatedAt")
        public var attackModeUpdatedAt: Double?
        @Named("botIdEnabled")
        public var botIdEnabled: Bool?
        @Named("botIdRoutes")
        public var botIdRoutes: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.BotIdRoutes]?
        @Named("firewallBypassIps")
        public var firewallBypassIps: [String]?
        @Named("firewallConfigVersion")
        public var firewallConfigVersion: Double?
        @Named("firewallEnabled")
        public var firewallEnabled: Bool?
        @Named("firewallSeawallEnabled")
        public var firewallSeawallEnabled: Bool?
        @Named("firewallUpdatedAt")
        public var firewallUpdatedAt: Double?
        @Named("ja3Enabled")
        public var ja3Enabled: Bool?
        @Named("ja4Enabled")
        public var ja4Enabled: Bool?
        public var logHeaders: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.LogHeaders?
        @Named("managedRules")
        public var managedRules: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules?
        @Named("pageIntegrityEnabled")
        public var pageIntegrityEnabled: Bool?
        public var rulesets: [String: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets]?

        public init(
            attackModeActiveUntil: Double? = nil,
            attackModeEnabled: Bool? = nil,
            attackModeUpdatedAt: Double? = nil,
            botIdEnabled: Bool? = nil,
            botIdRoutes: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.BotIdRoutes]? = nil,
            firewallBypassIps: [String]? = nil,
            firewallConfigVersion: Double? = nil,
            firewallEnabled: Bool? = nil,
            firewallSeawallEnabled: Bool? = nil,
            firewallUpdatedAt: Double? = nil,
            ja3Enabled: Bool? = nil,
            ja4Enabled: Bool? = nil,
            logHeaders: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.LogHeaders? = nil,
            managedRules: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.ManagedRules? = nil,
            pageIntegrityEnabled: Bool? = nil,
            rulesets: [String: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security.Rulesets]? = nil
        ) {
            self.attackModeActiveUntil = attackModeActiveUntil
            self.attackModeEnabled = attackModeEnabled
            self.attackModeUpdatedAt = attackModeUpdatedAt
            self.botIdEnabled = botIdEnabled
            self.botIdRoutes = botIdRoutes
            self.firewallBypassIps = firewallBypassIps
            self.firewallConfigVersion = firewallConfigVersion
            self.firewallEnabled = firewallEnabled
            self.firewallSeawallEnabled = firewallSeawallEnabled
            self.firewallUpdatedAt = firewallUpdatedAt
            self.ja3Enabled = ja3Enabled
            self.ja4Enabled = ja4Enabled
            self.logHeaders = logHeaders
            self.managedRules = managedRules
            self.pageIntegrityEnabled = pageIntegrityEnabled
            self.rulesets = rulesets
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Services: Hashable, Sendable, JSON.Coded {
        @Named("serviceName")
        public var serviceName: String
        public var framework: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Services.Framework?
        public var runtime: String?
        @Named("serviceType")
        public var serviceType: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Services.ServiceType?

        public init(
            serviceName: String,
            framework: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Services.Framework? = nil,
            runtime: String? = nil,
            serviceType: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Services.ServiceType? = nil
        ) {
            self.serviceName = serviceName
            self.framework = framework
            self.runtime = runtime
            self.serviceType = serviceType
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SsoProtection: Hashable, Sendable, JSON.Coded {
        @Named("deploymentType")
        public var deploymentType: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.SsoProtection.DeploymentType
        @Named("april2026SecurityIncidentMigrationAppliedFrom")
        public var april2026SecurityIncidentMigrationAppliedFrom: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.SsoProtection.April2026SecurityIncidentMigrationAppliedFrom?
        @Named("cve55182MigrationAppliedFrom")
        public var cve55182MigrationAppliedFrom: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.SsoProtection.Cve55182MigrationAppliedFrom?

        public init(
            deploymentType: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.SsoProtection.DeploymentType,
            april2026SecurityIncidentMigrationAppliedFrom: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.SsoProtection.April2026SecurityIncidentMigrationAppliedFrom? = nil,
            cve55182MigrationAppliedFrom: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.SsoProtection.Cve55182MigrationAppliedFrom? = nil
        ) {
            self.deploymentType = deploymentType
            self.april2026SecurityIncidentMigrationAppliedFrom = april2026SecurityIncidentMigrationAppliedFrom
            self.cve55182MigrationAppliedFrom = cve55182MigrationAppliedFrom
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticIps: Hashable, Sendable, JSON.Coded {
        public var builds: Bool
        public var enabled: Bool
        public var regions: [String]

        public init(builds: Bool, enabled: Bool, regions: [String]) {
            self.builds = builds
            self.enabled = enabled
            self.regions = regions
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Targets: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdIn")
        public var createdIn: String
        @Named("deploymentHostname")
        public var deploymentHostname: String
        public var id: String
        public var name: String
        public var plan: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.Plan
        public var `private`: Bool
        @Named("readyState")
        public var readyState: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.ReadyState
        public let type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.TypeValue
        public var url: String
        public var alias: [String]?
        @Named("aliasAssigned")
        public var aliasAssigned: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.AliasAssigned?
        @Named("aliasError")
        public var aliasError: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.AliasError?
        @Named("aliasFinal")
        public var aliasFinal: String?
        @Named("automaticAliases")
        public var automaticAliases: [String]?
        @Named("branchMatcher")
        public var branchMatcher: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.BranchMatcher?
        @Named("buildingAt")
        public var buildingAt: Double?
        public var builds: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.Builds]?
        @Named("checksConclusion")
        public var checksConclusion: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.ChecksConclusion?
        @Named("checksState")
        public var checksState: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.ChecksState?
        @Named("connectBuildsEnabled")
        public var connectBuildsEnabled: Bool?
        @Named("connectConfigurationId")
        public var connectConfigurationId: String?
        public var creator: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.Creator?
        @Named("deletedAt")
        public var deletedAt: Double?
        public var forced: Bool?
        public var meta: [String: String]?
        @Named("monorepoManager")
        public var monorepoManager: String?
        @Named("oidcTokenClaims")
        public var oidcTokenClaims: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.OidcTokenClaims?
        @Named("previewCommentsEnabled")
        public var previewCommentsEnabled: Bool?
        @Named("readyAt")
        public var readyAt: Double?
        @Named("readySubstate")
        public var readySubstate: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.ReadySubstate?
        @Named("requestedAt")
        public var requestedAt: Double?
        public var target: String?
        @Named("teamId")
        public var teamId: String?
        @Named("userId")
        public var userId: String?
        @Named("withCache")
        public var withCache: Bool?

        @inline(never)
        public init(
            createdAt: Double,
            createdIn: String,
            deploymentHostname: String,
            id: String,
            name: String,
            plan: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.Plan,
            private: Bool,
            readyState: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.ReadyState,
            url: String,
            alias: [String]? = nil,
            aliasAssigned: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.AliasAssigned? = nil,
            aliasError: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.AliasError? = nil,
            aliasFinal: String? = nil,
            automaticAliases: [String]? = nil,
            branchMatcher: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.BranchMatcher? = nil,
            buildingAt: Double? = nil,
            builds: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.Builds]? = nil,
            checksConclusion: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.ChecksConclusion? = nil,
            checksState: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.ChecksState? = nil,
            connectBuildsEnabled: Bool? = nil,
            connectConfigurationId: String? = nil,
            creator: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.Creator? = nil,
            deletedAt: Double? = nil,
            forced: Bool? = nil,
            meta: [String: String]? = nil,
            monorepoManager: String? = nil,
            oidcTokenClaims: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.OidcTokenClaims? = nil,
            previewCommentsEnabled: Bool? = nil,
            readyAt: Double? = nil,
            readySubstate: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.ReadySubstate? = nil,
            requestedAt: Double? = nil,
            target: String? = nil,
            teamId: String? = nil,
            userId: String? = nil,
            withCache: Bool? = nil
        ) {
            self.createdAt = createdAt
            self.createdIn = createdIn
            self.deploymentHostname = deploymentHostname
            self.id = id
            self.name = name
            self.plan = plan
            self.`private` = `private`
            self.readyState = readyState
            self.url = url
            self.alias = alias
            self.aliasAssigned = aliasAssigned
            self.aliasError = aliasError
            self.aliasFinal = aliasFinal
            self.automaticAliases = automaticAliases
            self.branchMatcher = branchMatcher
            self.buildingAt = buildingAt
            self.builds = builds
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.creator = creator
            self.deletedAt = deletedAt
            self.forced = forced
            self.meta = meta
            self.monorepoManager = monorepoManager
            self.oidcTokenClaims = oidcTokenClaims
            self.previewCommentsEnabled = previewCommentsEnabled
            self.readyAt = readyAt
            self.readySubstate = readySubstate
            self.requestedAt = requestedAt
            self.target = target
            self.teamId = teamId
            self.userId = userId
            self.withCache = withCache
            self.type = .lambdas
        }

        private init(
            createdAt: Double,
            createdIn: String,
            deploymentHostname: String,
            id: String,
            name: String,
            plan: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.Plan,
            private: Bool,
            readyState: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.ReadyState,
            type: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.TypeValue,
            url: String,
            alias: [String]?,
            aliasAssigned: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.AliasAssigned?,
            aliasError: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.AliasError?,
            aliasFinal: String?,
            automaticAliases: [String]?,
            branchMatcher: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.BranchMatcher?,
            buildingAt: Double?,
            builds: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.Builds]?,
            checksConclusion: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.ChecksConclusion?,
            checksState: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.ChecksState?,
            connectBuildsEnabled: Bool?,
            connectConfigurationId: String?,
            creator: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.Creator?,
            deletedAt: Double?,
            forced: Bool?,
            meta: [String: String]?,
            monorepoManager: String?,
            oidcTokenClaims: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.OidcTokenClaims?,
            previewCommentsEnabled: Bool?,
            readyAt: Double?,
            readySubstate: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets.ReadySubstate?,
            requestedAt: Double?,
            target: String?,
            teamId: String?,
            userId: String?,
            withCache: Bool?
        ) {
            self.createdAt = createdAt
            self.createdIn = createdIn
            self.deploymentHostname = deploymentHostname
            self.id = id
            self.name = name
            self.plan = plan
            self.`private` = `private`
            self.readyState = readyState
            self.type = type
            self.url = url
            self.alias = alias
            self.aliasAssigned = aliasAssigned
            self.aliasError = aliasError
            self.aliasFinal = aliasFinal
            self.automaticAliases = automaticAliases
            self.branchMatcher = branchMatcher
            self.buildingAt = buildingAt
            self.builds = builds
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.creator = creator
            self.deletedAt = deletedAt
            self.forced = forced
            self.meta = meta
            self.monorepoManager = monorepoManager
            self.oidcTokenClaims = oidcTokenClaims
            self.previewCommentsEnabled = previewCommentsEnabled
            self.readyAt = readyAt
            self.readySubstate = readySubstate
            self.requestedAt = requestedAt
            self.target = target
            self.teamId = teamId
            self.userId = userId
            self.withCache = withCache
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    public enum Tier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case priority
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tracing: Hashable, Sendable, JSON.Coded {
        public var domains: String?
        @Named("ignorePaths")
        public var ignorePaths: [String]?
        @Named("samplingRules")
        public var samplingRules: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Tracing.SamplingRules]?

        public init(domains: String? = nil, ignorePaths: [String]? = nil, samplingRules: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Tracing.SamplingRules]? = nil) {
            self.domains = domains
            self.ignorePaths = ignorePaths
            self.samplingRules = samplingRules
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    public enum TrustedIps: Hashable, Sendable, JSON.Coded {
        indirect case addresses(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps.Addresses)
        indirect case object(VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps.Object)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrustedSources: Hashable, Sendable, JSON.Coded {
        @Named("enableVercelCiSameRepository")
        public var enableVercelCiSameRepository: Bool?
        @Named("oidcProviders")
        public var oidcProviders: [String: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.OidcProviders]]?
        public var projects: [String: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects]?

        public init(
            enableVercelCiSameRepository: Bool? = nil,
            oidcProviders: [String: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.OidcProviders]]? = nil,
            projects: [String: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources.Projects]? = nil
        ) {
            self.enableVercelCiSameRepository = enableVercelCiSameRepository
            self.oidcProviders = oidcProviders
            self.projects = projects
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageStatus: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.UsageStatus.Kind
        @Named("bypassThrottleUntil")
        public var bypassThrottleUntil: Double?
        @Named("exceededAllowanceUntil")
        public var exceededAllowanceUntil: Double?
        @Named("teamThrottled")
        public var teamThrottled: Bool?
        public var throttled: Bool?

        public init(bypassThrottleUntil: Double? = nil, exceededAllowanceUntil: Double? = nil, teamThrottled: Bool? = nil, throttled: Bool? = nil) {
            self.bypassThrottleUntil = bypassThrottleUntil
            self.exceededAllowanceUntil = exceededAllowanceUntil
            self.teamThrottled = teamThrottled
            self.throttled = throttled
            self.kind = .flat
        }

        private init(
            kind: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.UsageStatus.Kind,
            bypassThrottleUntil: Double?,
            exceededAllowanceUntil: Double?,
            teamThrottled: Bool?,
            throttled: Bool?
        ) {
            self.kind = kind
            self.bypassThrottleUntil = bypassThrottleUntil
            self.exceededAllowanceUntil = exceededAllowanceUntil
            self.teamThrottled = teamThrottled
            self.throttled = throttled
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelFlags: Hashable, Sendable, JSON.Coded {
        @Named("enabledAt")
        public var enabledAt: Double?

        public init(enabledAt: Double? = nil) {
            self.enabledAt = enabledAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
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

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        public var alias: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias]
        @Named("defaultResourceConfig")
        public var defaultResourceConfig: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig
        @Named("deploymentExpiration")
        public var deploymentExpiration: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentExpiration
        @Named("directoryListing")
        public var directoryListing: Bool
        public var id: String
        public var name: String
        @Named("nodeVersion")
        public var nodeVersion: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.NodeVersion
        @Named("resourceConfig")
        public var resourceConfig: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig
        public var analytics: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Analytics?
        @Named("appliedCve55182Migration")
        public var appliedCve55182Migration: Bool?
        @Named("autoAssignCustomDomains")
        public var autoAssignCustomDomains: Bool?
        @Named("autoAssignCustomDomainsUpdatedBy")
        public var autoAssignCustomDomainsUpdatedBy: String?
        @Named("autoExposeSystemEnvs")
        public var autoExposeSystemEnvs: Bool?
        public var avatar: String?
        @Named("avatarDarkMode")
        public var avatarDarkMode: String?
        public var blobs: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Blobs?
        @Named("buildCommand")
        public var buildCommand: String?
        @Named("commandForIgnoringBuildStep")
        public var commandForIgnoringBuildStep: String?
        @Named("concurrencyBucketName")
        public var concurrencyBucketName: String?
        @Named("connectBuildsEnabled")
        public var connectBuildsEnabled: Bool?
        @Named("connectConfigurationId")
        public var connectConfigurationId: String?
        @Named("connectConfigurations")
        public var connectConfigurations: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ConnectConfigurations]?
        @Named("createdAt")
        public var createdAt: Double?
        public var creator: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator?
        public var crons: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Crons?
        @Named("customEnvironments")
        public var customEnvironments: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.CustomEnvironments]?
        @Named("customerSupportCodeVisibility")
        public var customerSupportCodeVisibility: Bool?
        @Named("dataCache")
        public var dataCache: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DataCache?
        @Named("deploymentPolicy")
        public var deploymentPolicy: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy?
        @Named("devCommand")
        public var devCommand: String?
        @Named("dismissedToasts")
        public var dismissedToasts: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DismissedToasts]?
        @Named("enableAffectedProjectsDeployments")
        public var enableAffectedProjectsDeployments: Bool?
        @Named("enableExternalRewriteCaching")
        public var enableExternalRewriteCaching: Bool?
        @Named("enablePreviewFeedback")
        public var enablePreviewFeedback: Bool?
        @Named("enableProductionFeedback")
        public var enableProductionFeedback: Bool?
        public var expiration: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Expiration?
        public var features: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Features?
        public var framework: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Framework?
        @Named("gitComments")
        public var gitComments: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.GitComments?
        @Named("gitForkProtection")
        public var gitForkProtection: Bool?
        @Named("gitLFS")
        public var gitLfs: Bool?
        @Named("gitProviderOptions")
        public var gitProviderOptions: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.GitProviderOptions?
        @Named("hasActiveBranches")
        public var hasActiveBranches: Bool?
        @Named("hasDeployments")
        public var hasDeployments: Bool?
        @Named("installCommand")
        public var installCommand: String?
        @Named("internalRoutes")
        public var internalRoutes: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes]?
        @Named("ipBuckets")
        public var ipBuckets: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.IpBuckets]?
        public var jobs: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Jobs?
        @Named("lastAliasRequest")
        public var lastAliasRequest: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LastAliasRequest?
        @Named("lastRollbackTarget")
        public var lastRollbackTarget: JSON?
        @Named("latestDeployments")
        public var latestDeployments: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments]?
        public var link: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link?
        public var live: Bool?
        public var microfrontends: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends?
        @Named("oidcTokenConfig")
        public var oidcTokenConfig: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.OidcTokenConfig?
        @Named("optionsAllowlist")
        public var optionsAllowlist: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.OptionsAllowlist?
        @Named("outputDirectory")
        public var outputDirectory: String?
        @Named("passiveConnectConfigurationId")
        public var passiveConnectConfigurationId: String?
        public var passport: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Passport?
        @Named("passwordProtection")
        public var passwordProtection: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.PasswordProtection?
        public var paused: Bool?
        public var permissions: Vercel.Indirect<VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions>?
        @Named("previewDeploymentsDisabled")
        public var previewDeploymentsDisabled: Bool?
        @Named("previewDeploymentSuffix")
        public var previewDeploymentSuffix: String?
        @Named("productionDeploymentsFastLane")
        public var productionDeploymentsFastLane: Bool?
        @Named("protectedSourcemaps")
        public var protectedSourcemaps: Bool?
        @Named("protectionBypass")
        public var protectionBypass: [String: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass]?
        @Named("protectionConfig")
        public var protectionConfig: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionConfig?
        @Named("rollbackDescription")
        public var rollbackDescription: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription?
        @Named("rollingRelease")
        public var rollingRelease: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollingRelease?
        @Named("rootDirectory")
        public var rootDirectory: String?
        public var sandbox: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Sandbox?
        public var security: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security?
        @Named("serverlessFunctionRegion")
        public var serverlessFunctionRegion: String?
        @Named("serverlessFunctionZeroConfigFailover")
        public var serverlessFunctionZeroConfigFailover: Bool?
        public var services: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Services]?
        @Named("skewProtectionAllowedDomains")
        public var skewProtectionAllowedDomains: [String]?
        @Named("skewProtectionBoundaryAt")
        public var skewProtectionBoundaryAt: Double?
        @Named("skewProtectionMaxAge")
        public var skewProtectionMaxAge: Double?
        @Named("skipGitConnectDuringLink")
        public var skipGitConnectDuringLink: Bool?
        @Named("sourceFilesOutsideRootDirectory")
        public var sourceFilesOutsideRootDirectory: Bool?
        @Named("speedInsights")
        public var speedInsights: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.SpeedInsights?
        @Named("ssoProtection")
        public var ssoProtection: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.SsoProtection?
        @Named("staticIps")
        public var staticIps: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.StaticIps?
        public var targets: [String: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets]?
        public var tier: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Tier?
        public var tracing: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Tracing?
        @Named("transferCompletedAt")
        public var transferCompletedAt: Double?
        @Named("transferredFromAccountId")
        public var transferredFromAccountId: String?
        @Named("transferStartedAt")
        public var transferStartedAt: Double?
        @Named("transferToAccountId")
        public var transferToAccountId: String?
        @Named("trustedIps")
        public var trustedIps: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps?
        @Named("trustedSources")
        public var trustedSources: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("usageStatus")
        public var usageStatus: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.UsageStatus?
        public var v0: Bool?
        @Named("v0Created")
        public var v0Created: Bool?
        @Named("vercelFlags")
        public var vercelFlags: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.VercelFlags?
        @Named("webAnalytics")
        public var webAnalytics: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.WebAnalytics?

        @inline(never)
        public init(
            accountId: String,
            alias: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Alias],
            defaultResourceConfig: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DefaultResourceConfig,
            deploymentExpiration: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentExpiration,
            directoryListing: Bool,
            id: String,
            name: String,
            nodeVersion: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.NodeVersion,
            resourceConfig: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ResourceConfig,
            analytics: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Analytics? = nil,
            appliedCve55182Migration: Bool? = nil,
            autoAssignCustomDomains: Bool? = nil,
            autoAssignCustomDomainsUpdatedBy: String? = nil,
            autoExposeSystemEnvs: Bool? = nil,
            avatar: String? = nil,
            avatarDarkMode: String? = nil,
            blobs: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Blobs? = nil,
            buildCommand: String? = nil,
            commandForIgnoringBuildStep: String? = nil,
            concurrencyBucketName: String? = nil,
            connectBuildsEnabled: Bool? = nil,
            connectConfigurationId: String? = nil,
            connectConfigurations: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ConnectConfigurations]? = nil,
            createdAt: Double? = nil,
            creator: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Creator? = nil,
            crons: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Crons? = nil,
            customEnvironments: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.CustomEnvironments]? = nil,
            customerSupportCodeVisibility: Bool? = nil,
            dataCache: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DataCache? = nil,
            deploymentPolicy: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DeploymentPolicy? = nil,
            devCommand: String? = nil,
            dismissedToasts: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.DismissedToasts]? = nil,
            enableAffectedProjectsDeployments: Bool? = nil,
            enableExternalRewriteCaching: Bool? = nil,
            enablePreviewFeedback: Bool? = nil,
            enableProductionFeedback: Bool? = nil,
            expiration: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Expiration? = nil,
            features: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Features? = nil,
            framework: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Framework? = nil,
            gitComments: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.GitComments? = nil,
            gitForkProtection: Bool? = nil,
            gitLfs: Bool? = nil,
            gitProviderOptions: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.GitProviderOptions? = nil,
            hasActiveBranches: Bool? = nil,
            hasDeployments: Bool? = nil,
            installCommand: String? = nil,
            internalRoutes: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.InternalRoutes]? = nil,
            ipBuckets: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.IpBuckets]? = nil,
            jobs: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Jobs? = nil,
            lastAliasRequest: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LastAliasRequest? = nil,
            lastRollbackTarget: JSON? = nil,
            latestDeployments: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.LatestDeployments]? = nil,
            link: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Link? = nil,
            live: Bool? = nil,
            microfrontends: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Microfrontends? = nil,
            oidcTokenConfig: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.OidcTokenConfig? = nil,
            optionsAllowlist: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.OptionsAllowlist? = nil,
            outputDirectory: String? = nil,
            passiveConnectConfigurationId: String? = nil,
            passport: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Passport? = nil,
            passwordProtection: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.PasswordProtection? = nil,
            paused: Bool? = nil,
            permissions: Vercel.Indirect<VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Permissions>? = nil,
            previewDeploymentsDisabled: Bool? = nil,
            previewDeploymentSuffix: String? = nil,
            productionDeploymentsFastLane: Bool? = nil,
            protectedSourcemaps: Bool? = nil,
            protectionBypass: [String: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionBypass]? = nil,
            protectionConfig: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.ProtectionConfig? = nil,
            rollbackDescription: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollbackDescription? = nil,
            rollingRelease: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.RollingRelease? = nil,
            rootDirectory: String? = nil,
            sandbox: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Sandbox? = nil,
            security: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Security? = nil,
            serverlessFunctionRegion: String? = nil,
            serverlessFunctionZeroConfigFailover: Bool? = nil,
            services: [VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Services]? = nil,
            skewProtectionAllowedDomains: [String]? = nil,
            skewProtectionBoundaryAt: Double? = nil,
            skewProtectionMaxAge: Double? = nil,
            skipGitConnectDuringLink: Bool? = nil,
            sourceFilesOutsideRootDirectory: Bool? = nil,
            speedInsights: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.SpeedInsights? = nil,
            ssoProtection: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.SsoProtection? = nil,
            staticIps: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.StaticIps? = nil,
            targets: [String: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Targets]? = nil,
            tier: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Tier? = nil,
            tracing: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Tracing? = nil,
            transferCompletedAt: Double? = nil,
            transferredFromAccountId: String? = nil,
            transferStartedAt: Double? = nil,
            transferToAccountId: String? = nil,
            trustedIps: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedIps? = nil,
            trustedSources: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.TrustedSources? = nil,
            updatedAt: Double? = nil,
            usageStatus: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.UsageStatus? = nil,
            v0: Bool? = nil,
            v0Created: Bool? = nil,
            vercelFlags: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.VercelFlags? = nil,
            webAnalytics: VercelContracts7.V1.Microfrontends.Groups.Projects.Reply.List.Projects.WebAnalytics? = nil
        ) {
            self.accountId = accountId
            self.alias = alias
            self.defaultResourceConfig = defaultResourceConfig
            self.deploymentExpiration = deploymentExpiration
            self.directoryListing = directoryListing
            self.id = id
            self.name = name
            self.nodeVersion = nodeVersion
            self.resourceConfig = resourceConfig
            self.analytics = analytics
            self.appliedCve55182Migration = appliedCve55182Migration
            self.autoAssignCustomDomains = autoAssignCustomDomains
            self.autoAssignCustomDomainsUpdatedBy = autoAssignCustomDomainsUpdatedBy
            self.autoExposeSystemEnvs = autoExposeSystemEnvs
            self.avatar = avatar
            self.avatarDarkMode = avatarDarkMode
            self.blobs = blobs
            self.buildCommand = buildCommand
            self.commandForIgnoringBuildStep = commandForIgnoringBuildStep
            self.concurrencyBucketName = concurrencyBucketName
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.connectConfigurations = connectConfigurations
            self.createdAt = createdAt
            self.creator = creator
            self.crons = crons
            self.customEnvironments = customEnvironments
            self.customerSupportCodeVisibility = customerSupportCodeVisibility
            self.dataCache = dataCache
            self.deploymentPolicy = deploymentPolicy
            self.devCommand = devCommand
            self.dismissedToasts = dismissedToasts
            self.enableAffectedProjectsDeployments = enableAffectedProjectsDeployments
            self.enableExternalRewriteCaching = enableExternalRewriteCaching
            self.enablePreviewFeedback = enablePreviewFeedback
            self.enableProductionFeedback = enableProductionFeedback
            self.expiration = expiration
            self.features = features
            self.framework = framework
            self.gitComments = gitComments
            self.gitForkProtection = gitForkProtection
            self.gitLfs = gitLfs
            self.gitProviderOptions = gitProviderOptions
            self.hasActiveBranches = hasActiveBranches
            self.hasDeployments = hasDeployments
            self.installCommand = installCommand
            self.internalRoutes = internalRoutes
            self.ipBuckets = ipBuckets
            self.jobs = jobs
            self.lastAliasRequest = lastAliasRequest
            self.lastRollbackTarget = lastRollbackTarget
            self.latestDeployments = latestDeployments
            self.link = link
            self.live = live
            self.microfrontends = microfrontends
            self.oidcTokenConfig = oidcTokenConfig
            self.optionsAllowlist = optionsAllowlist
            self.outputDirectory = outputDirectory
            self.passiveConnectConfigurationId = passiveConnectConfigurationId
            self.passport = passport
            self.passwordProtection = passwordProtection
            self.paused = paused
            self.permissions = permissions
            self.previewDeploymentsDisabled = previewDeploymentsDisabled
            self.previewDeploymentSuffix = previewDeploymentSuffix
            self.productionDeploymentsFastLane = productionDeploymentsFastLane
            self.protectedSourcemaps = protectedSourcemaps
            self.protectionBypass = protectionBypass
            self.protectionConfig = protectionConfig
            self.rollbackDescription = rollbackDescription
            self.rollingRelease = rollingRelease
            self.rootDirectory = rootDirectory
            self.sandbox = sandbox
            self.security = security
            self.serverlessFunctionRegion = serverlessFunctionRegion
            self.serverlessFunctionZeroConfigFailover = serverlessFunctionZeroConfigFailover
            self.services = services
            self.skewProtectionAllowedDomains = skewProtectionAllowedDomains
            self.skewProtectionBoundaryAt = skewProtectionBoundaryAt
            self.skewProtectionMaxAge = skewProtectionMaxAge
            self.skipGitConnectDuringLink = skipGitConnectDuringLink
            self.sourceFilesOutsideRootDirectory = sourceFilesOutsideRootDirectory
            self.speedInsights = speedInsights
            self.ssoProtection = ssoProtection
            self.staticIps = staticIps
            self.targets = targets
            self.tier = tier
            self.tracing = tracing
            self.transferCompletedAt = transferCompletedAt
            self.transferredFromAccountId = transferredFromAccountId
            self.transferStartedAt = transferStartedAt
            self.transferToAccountId = transferToAccountId
            self.trustedIps = trustedIps
            self.trustedSources = trustedSources
            self.updatedAt = updatedAt
            self.usageStatus = usageStatus
            self.v0 = v0
            self.v0Created = v0Created
            self.vercelFlags = vercelFlags
            self.webAnalytics = webAnalytics
        }
    }
}
