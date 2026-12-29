import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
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
        public var plan: Vercel.LatestDeployments.Plan
        public var `private`: Bool
        @Named("readyState")
        public var readyState: Vercel.LatestDeployments.ReadyState
        public let type: Vercel.LatestDeployments.TypeValue
        public var url: String
        public var alias: [String]?
        @Named("aliasAssigned")
        public var aliasAssigned: Vercel.LatestDeployments.AliasAssigned?
        @Named("aliasError")
        public var aliasError: Vercel.AliasError?
        @Named("aliasFinal")
        public var aliasFinal: String?
        @Named("automaticAliases")
        public var automaticAliases: [String]?
        @Named("branchMatcher")
        public var branchMatcher: Vercel.BranchMatcher?
        @Named("buildingAt")
        public var buildingAt: Double?
        public var builds: [Vercel.Builds2]?
        @Named("checksConclusion")
        public var checksConclusion: Vercel.LatestDeployments.ChecksConclusion?
        @Named("checksState")
        public var checksState: Vercel.LatestDeployments.ChecksState?
        @Named("connectBuildsEnabled")
        public var connectBuildsEnabled: Bool?
        @Named("connectConfigurationId")
        public var connectConfigurationId: String?
        public var creator: Vercel.Creator3?
        @Named("deletedAt")
        public var deletedAt: Double?
        public var forced: Bool?
        public var meta: [String: String]?
        @Named("monorepoManager")
        public var monorepoManager: String?
        @Named("oidcTokenClaims")
        public var oidcTokenClaims: Vercel.OidcTokenClaims?
        @Named("previewCommentsEnabled")
        public var previewCommentsEnabled: Bool?
        @Named("readyAt")
        public var readyAt: Double?
        @Named("readySubstate")
        public var readySubstate: Vercel.LatestDeployments.ReadySubstate?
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
            plan: Vercel.LatestDeployments.Plan,
            private: Bool,
            readyState: Vercel.LatestDeployments.ReadyState,
            url: String,
            alias: [String]? = nil,
            aliasAssigned: Vercel.LatestDeployments.AliasAssigned? = nil,
            aliasError: Vercel.AliasError? = nil,
            aliasFinal: String? = nil,
            automaticAliases: [String]? = nil,
            branchMatcher: Vercel.BranchMatcher? = nil,
            buildingAt: Double? = nil,
            builds: [Vercel.Builds2]? = nil,
            checksConclusion: Vercel.LatestDeployments.ChecksConclusion? = nil,
            checksState: Vercel.LatestDeployments.ChecksState? = nil,
            connectBuildsEnabled: Bool? = nil,
            connectConfigurationId: String? = nil,
            creator: Vercel.Creator3? = nil,
            deletedAt: Double? = nil,
            forced: Bool? = nil,
            meta: [String: String]? = nil,
            monorepoManager: String? = nil,
            oidcTokenClaims: Vercel.OidcTokenClaims? = nil,
            previewCommentsEnabled: Bool? = nil,
            readyAt: Double? = nil,
            readySubstate: Vercel.LatestDeployments.ReadySubstate? = nil,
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
            plan: Vercel.LatestDeployments.Plan,
            private: Bool,
            readyState: Vercel.LatestDeployments.ReadyState,
            type: Vercel.LatestDeployments.TypeValue,
            url: String,
            alias: [String]?,
            aliasAssigned: Vercel.LatestDeployments.AliasAssigned?,
            aliasError: Vercel.AliasError?,
            aliasFinal: String?,
            automaticAliases: [String]?,
            branchMatcher: Vercel.BranchMatcher?,
            buildingAt: Double?,
            builds: [Vercel.Builds2]?,
            checksConclusion: Vercel.LatestDeployments.ChecksConclusion?,
            checksState: Vercel.LatestDeployments.ChecksState?,
            connectBuildsEnabled: Bool?,
            connectConfigurationId: String?,
            creator: Vercel.Creator3?,
            deletedAt: Double?,
            forced: Bool?,
            meta: [String: String]?,
            monorepoManager: String?,
            oidcTokenClaims: Vercel.OidcTokenClaims?,
            previewCommentsEnabled: Bool?,
            readyAt: Double?,
            readySubstate: Vercel.LatestDeployments.ReadySubstate?,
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

extension Vercel.LatestDeployments.AliasAssigned {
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

extension Vercel.LatestDeployments.ChecksConclusion {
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

extension Vercel.LatestDeployments.ChecksState {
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

extension Vercel.LatestDeployments.Plan {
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

extension Vercel.LatestDeployments.ReadyState {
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

extension Vercel.LatestDeployments.ReadySubstate {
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

extension Vercel.LatestDeployments.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.LatestDeployments {
    public enum AliasAssigned: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Vercel.LatestDeployments {
    public enum ChecksConclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case skipped
        case succeeded
        case other(String)
    }
}

extension Vercel.LatestDeployments {
    public enum ChecksState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case registered
        case running
        case other(String)
    }
}

extension Vercel.LatestDeployments {
    public enum Plan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case hobby
        case pro
        case other(String)
    }
}

extension Vercel.LatestDeployments {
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

extension Vercel.LatestDeployments {
    public enum ReadySubstate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promoted
        case rolling
        case staged
        case other(String)
    }
}

extension Vercel.LatestDeployments {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lambdas = "LAMBDAS"
    }
}
