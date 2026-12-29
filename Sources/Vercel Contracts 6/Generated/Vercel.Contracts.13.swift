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
public import Vercel_Types_1
public import Vercel_Types_2
public import Vercel_Types_3
public import Vercel_Types_4

extension VercelContracts6.V12.Deployments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            func update(id: String, _ query: VercelContracts6.V12.Deployments.Cancel.Request.UpdateQuery) async throws(Vercel.Failure) -> VercelContracts6.V12.Deployments.Cancel.Reply.Update
        }
    }
}

extension VercelContracts6.V12.Deployments.Cancel: HTTP.Interface {}

extension VercelContracts6.V12.Deployments.Cancel.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v12/deployments"
        \.id
        "cancel"
        HTTP.Query.form(VercelContracts6.V12.Deployments.Cancel.Request.UpdateQuery.self)
    }
}

extension VercelContracts6.V12.Deployments.Cancel {
    public enum Request {}
}

extension VercelContracts6.V12.Deployments.Cancel.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V12.Deployments.Cancel {
    public enum Reply {}
}

extension VercelContracts6.V12.Deployments.Cancel.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("aliasAssigned")
        public var aliasAssigned: Bool
        @Named("bootedAt")
        public var bootedAt: Double
        public var build: Vercel.Build
        @Named("buildingAt")
        public var buildingAt: Double
        @Named("buildSkipped")
        public var buildSkipped: Bool
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdIn")
        public var createdIn: String
        public var creator: Vercel.Creator
        public var duration: Vercel.Duration
        public var env: [String]
        public var id: String
        @Named("isInConcurrentBuildsQueue")
        public var isInConcurrentBuildsQueue: Bool
        @Named("isInSystemBuildsQueue")
        public var isInSystemBuildsQueue: Bool
        public var meta: [String: String]
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        public var plan: VercelContracts6.V12.Deployments.Cancel.Reply.Update.Plan
        @Named("projectId")
        public var projectId: String
        @Named("projectSettings")
        public var projectSettings: Vercel.ProjectSettings
        public var `public`: Bool
        @Named("readyState")
        public var readyState: VercelContracts6.V12.Deployments.Cancel.Reply.Update.ReadyState
        public var regions: [String]
        public var status: VercelContracts6.V12.Deployments.Cancel.Reply.Update.Status
        public let type: VercelContracts6.V12.Deployments.Cancel.Reply.Update.TypeValue
        public var url: String
        public var version: Double
        public var alias: [String]?
        @Named("aliasAssignedAt")
        public var aliasAssignedAt: VercelContracts6.V12.Deployments.Cancel.Reply.Update.AliasAssignedAt?
        @Named("aliasError")
        public var aliasError: Vercel.AliasError?
        @Named("aliasFinal")
        public var aliasFinal: String?
        @Named("aliasWarning")
        public var aliasWarning: Vercel.AliasWarning?
        @Named("alwaysRefuseToBuild")
        public var alwaysRefuseToBuild: Bool?
        public var atproto: Vercel.Atproto?
        public var attribution: Vercel.Attribution?
        @Named("autoAssignCustomDomains")
        public var autoAssignCustomDomains: Bool?
        @Named("automaticAliases")
        public var automaticAliases: [String]?
        @Named("buildArtifactUrls")
        public var buildArtifactUrls: [String]?
        @Named("buildContainerFinishedAt")
        public var buildContainerFinishedAt: Double?
        @Named("buildErrorAt")
        public var buildErrorAt: Double?
        public var builds: [Vercel.Builds]?
        @Named("canceledAt")
        public var canceledAt: Double?
        public var checks: Vercel.Checks?
        @Named("checksConclusion")
        public var checksConclusion: VercelContracts6.V12.Deployments.Cancel.Reply.Update.ChecksConclusion?
        @Named("checksState")
        public var checksState: VercelContracts6.V12.Deployments.Cancel.Reply.Update.ChecksState?
        public var config: Vercel.Config?
        @Named("connectBuildsEnabled")
        public var connectBuildsEnabled: Bool?
        @Named("connectConfigurationId")
        public var connectConfigurationId: String?
        public var crons: [Vercel.Crons]?
        @Named("customEnvironment")
        public var customEnvironment: Vercel.CustomEnvironment?
        @Named("defaultRoute")
        public var defaultRoute: String?
        @Named("deletedAt")
        public var deletedAt: Double?
        @Named("errorCode")
        public var errorCode: String?
        @Named("errorLink")
        public var errorLink: String?
        @Named("errorMessage")
        public var errorMessage: String?
        @Named("errorStep")
        public var errorStep: String?
        public var flags: Vercel.Flags?
        public var functions: [String: Vercel.Functions]?
        @Named("gitRepo")
        public var gitRepo: Vercel.GitRepo?
        @Named("gitSource")
        public var gitSource: Vercel.GitSource?
        public var images: Vercel.Images?
        @Named("initReadyAt")
        public var initReadyAt: Double?
        @Named("inspectorUrl")
        public var inspectorUrl: String?
        public var integrations: Vercel.Integrations?
        @Named("isFirstBranchDeployment")
        public var isFirstBranchDeployment: Bool?
        @Named("isInstantStatic")
        public var isInstantStatic: Bool?
        public var lambdas: [Vercel.Lambdas]?
        @Named("manualProvisioning")
        public var manualProvisioning: Vercel.ManualProvisioning?
        public var microfrontends: Vercel.Microfrontends2?
        @Named("monorepoManager")
        public var monorepoManager: String?
        @Named("nodeVersion")
        public var nodeVersion: VercelContracts6.V12.Deployments.Cancel.Reply.Update.NodeVersion?
        @Named("oidcTokenClaims")
        public var oidcTokenClaims: Vercel.OidcTokenClaims?
        @Named("oomReport")
        public var oomReport: String?
        @Named("originCacheRegion")
        public var originCacheRegion: String?
        @Named("passiveConnectConfigurationId")
        public var passiveConnectConfigurationId: String?
        @Named("passiveRegions")
        public var passiveRegions: [String]?
        public var platform: Vercel.Platform?
        public var prebuilt: Bool?
        @Named("previewCommentsEnabled")
        public var previewCommentsEnabled: Bool?
        public var project: Vercel.Project5?
        public var ready: Double?
        @Named("readyStateReason")
        public var readyStateReason: String?
        @Named("readySubstate")
        public var readySubstate: VercelContracts6.V12.Deployments.Cancel.Reply.Update.ReadySubstate?
        @Named("resourceConfig")
        public var resourceConfig: Vercel.ResourceConfig?
        public var routes: [Vercel.Routes2]?
        @Named("seatBlock")
        public var seatBlock: Vercel.SeatBlock?
        public var services: [Vercel.Services]?
        @Named("softDeletedByRetention")
        public var softDeletedByRetention: Bool?
        public var source: VercelContracts6.V12.Deployments.Cancel.Reply.Update.Source?
        public var target: VercelContracts6.V12.Deployments.Cancel.Reply.Update.Target?
        public var team: Vercel.Team2?
        @Named("undeletedAt")
        public var undeletedAt: Double?
        @Named("userAliases")
        public var userAliases: [String]?
        @Named("userConfiguredDeploymentId")
        public var userConfiguredDeploymentId: String?

        @inline(never)
        public init(
            aliasAssigned: Bool,
            bootedAt: Double,
            build: Vercel.Build,
            buildingAt: Double,
            buildSkipped: Bool,
            createdAt: Double,
            createdIn: String,
            creator: Vercel.Creator,
            duration: Vercel.Duration,
            env: [String],
            id: String,
            isInConcurrentBuildsQueue: Bool,
            isInSystemBuildsQueue: Bool,
            meta: [String: String],
            name: String,
            ownerId: String,
            plan: VercelContracts6.V12.Deployments.Cancel.Reply.Update.Plan,
            projectId: String,
            projectSettings: Vercel.ProjectSettings,
            public: Bool,
            readyState: VercelContracts6.V12.Deployments.Cancel.Reply.Update.ReadyState,
            regions: [String],
            status: VercelContracts6.V12.Deployments.Cancel.Reply.Update.Status,
            url: String,
            version: Double,
            alias: [String]? = nil,
            aliasAssignedAt: VercelContracts6.V12.Deployments.Cancel.Reply.Update.AliasAssignedAt? = nil,
            aliasError: Vercel.AliasError? = nil,
            aliasFinal: String? = nil,
            aliasWarning: Vercel.AliasWarning? = nil,
            alwaysRefuseToBuild: Bool? = nil,
            atproto: Vercel.Atproto? = nil,
            attribution: Vercel.Attribution? = nil,
            autoAssignCustomDomains: Bool? = nil,
            automaticAliases: [String]? = nil,
            buildArtifactUrls: [String]? = nil,
            buildContainerFinishedAt: Double? = nil,
            buildErrorAt: Double? = nil,
            builds: [Vercel.Builds]? = nil,
            canceledAt: Double? = nil,
            checks: Vercel.Checks? = nil,
            checksConclusion: VercelContracts6.V12.Deployments.Cancel.Reply.Update.ChecksConclusion? = nil,
            checksState: VercelContracts6.V12.Deployments.Cancel.Reply.Update.ChecksState? = nil,
            config: Vercel.Config? = nil,
            connectBuildsEnabled: Bool? = nil,
            connectConfigurationId: String? = nil,
            crons: [Vercel.Crons]? = nil,
            customEnvironment: Vercel.CustomEnvironment? = nil,
            defaultRoute: String? = nil,
            deletedAt: Double? = nil,
            errorCode: String? = nil,
            errorLink: String? = nil,
            errorMessage: String? = nil,
            errorStep: String? = nil,
            flags: Vercel.Flags? = nil,
            functions: [String: Vercel.Functions]? = nil,
            gitRepo: Vercel.GitRepo? = nil,
            gitSource: Vercel.GitSource? = nil,
            images: Vercel.Images? = nil,
            initReadyAt: Double? = nil,
            inspectorUrl: String? = nil,
            integrations: Vercel.Integrations? = nil,
            isFirstBranchDeployment: Bool? = nil,
            isInstantStatic: Bool? = nil,
            lambdas: [Vercel.Lambdas]? = nil,
            manualProvisioning: Vercel.ManualProvisioning? = nil,
            microfrontends: Vercel.Microfrontends2? = nil,
            monorepoManager: String? = nil,
            nodeVersion: VercelContracts6.V12.Deployments.Cancel.Reply.Update.NodeVersion? = nil,
            oidcTokenClaims: Vercel.OidcTokenClaims? = nil,
            oomReport: String? = nil,
            originCacheRegion: String? = nil,
            passiveConnectConfigurationId: String? = nil,
            passiveRegions: [String]? = nil,
            platform: Vercel.Platform? = nil,
            prebuilt: Bool? = nil,
            previewCommentsEnabled: Bool? = nil,
            project: Vercel.Project5? = nil,
            ready: Double? = nil,
            readyStateReason: String? = nil,
            readySubstate: VercelContracts6.V12.Deployments.Cancel.Reply.Update.ReadySubstate? = nil,
            resourceConfig: Vercel.ResourceConfig? = nil,
            routes: [Vercel.Routes2]? = nil,
            seatBlock: Vercel.SeatBlock? = nil,
            services: [Vercel.Services]? = nil,
            softDeletedByRetention: Bool? = nil,
            source: VercelContracts6.V12.Deployments.Cancel.Reply.Update.Source? = nil,
            target: VercelContracts6.V12.Deployments.Cancel.Reply.Update.Target? = nil,
            team: Vercel.Team2? = nil,
            undeletedAt: Double? = nil,
            userAliases: [String]? = nil,
            userConfiguredDeploymentId: String? = nil
        ) {
            self.aliasAssigned = aliasAssigned
            self.bootedAt = bootedAt
            self.build = build
            self.buildingAt = buildingAt
            self.buildSkipped = buildSkipped
            self.createdAt = createdAt
            self.createdIn = createdIn
            self.creator = creator
            self.duration = duration
            self.env = env
            self.id = id
            self.isInConcurrentBuildsQueue = isInConcurrentBuildsQueue
            self.isInSystemBuildsQueue = isInSystemBuildsQueue
            self.meta = meta
            self.name = name
            self.ownerId = ownerId
            self.plan = plan
            self.projectId = projectId
            self.projectSettings = projectSettings
            self.`public` = `public`
            self.readyState = readyState
            self.regions = regions
            self.status = status
            self.url = url
            self.version = version
            self.alias = alias
            self.aliasAssignedAt = aliasAssignedAt
            self.aliasError = aliasError
            self.aliasFinal = aliasFinal
            self.aliasWarning = aliasWarning
            self.alwaysRefuseToBuild = alwaysRefuseToBuild
            self.atproto = atproto
            self.attribution = attribution
            self.autoAssignCustomDomains = autoAssignCustomDomains
            self.automaticAliases = automaticAliases
            self.buildArtifactUrls = buildArtifactUrls
            self.buildContainerFinishedAt = buildContainerFinishedAt
            self.buildErrorAt = buildErrorAt
            self.builds = builds
            self.canceledAt = canceledAt
            self.checks = checks
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.config = config
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.crons = crons
            self.customEnvironment = customEnvironment
            self.defaultRoute = defaultRoute
            self.deletedAt = deletedAt
            self.errorCode = errorCode
            self.errorLink = errorLink
            self.errorMessage = errorMessage
            self.errorStep = errorStep
            self.flags = flags
            self.functions = functions
            self.gitRepo = gitRepo
            self.gitSource = gitSource
            self.images = images
            self.initReadyAt = initReadyAt
            self.inspectorUrl = inspectorUrl
            self.integrations = integrations
            self.isFirstBranchDeployment = isFirstBranchDeployment
            self.isInstantStatic = isInstantStatic
            self.lambdas = lambdas
            self.manualProvisioning = manualProvisioning
            self.microfrontends = microfrontends
            self.monorepoManager = monorepoManager
            self.nodeVersion = nodeVersion
            self.oidcTokenClaims = oidcTokenClaims
            self.oomReport = oomReport
            self.originCacheRegion = originCacheRegion
            self.passiveConnectConfigurationId = passiveConnectConfigurationId
            self.passiveRegions = passiveRegions
            self.platform = platform
            self.prebuilt = prebuilt
            self.previewCommentsEnabled = previewCommentsEnabled
            self.project = project
            self.ready = ready
            self.readyStateReason = readyStateReason
            self.readySubstate = readySubstate
            self.resourceConfig = resourceConfig
            self.routes = routes
            self.seatBlock = seatBlock
            self.services = services
            self.softDeletedByRetention = softDeletedByRetention
            self.source = source
            self.target = target
            self.team = team
            self.undeletedAt = undeletedAt
            self.userAliases = userAliases
            self.userConfiguredDeploymentId = userConfiguredDeploymentId
            self.type = .lambdas
        }

        private init(
            aliasAssigned: Bool,
            bootedAt: Double,
            build: Vercel.Build,
            buildingAt: Double,
            buildSkipped: Bool,
            createdAt: Double,
            createdIn: String,
            creator: Vercel.Creator,
            duration: Vercel.Duration,
            env: [String],
            id: String,
            isInConcurrentBuildsQueue: Bool,
            isInSystemBuildsQueue: Bool,
            meta: [String: String],
            name: String,
            ownerId: String,
            plan: VercelContracts6.V12.Deployments.Cancel.Reply.Update.Plan,
            projectId: String,
            projectSettings: Vercel.ProjectSettings,
            public: Bool,
            readyState: VercelContracts6.V12.Deployments.Cancel.Reply.Update.ReadyState,
            regions: [String],
            status: VercelContracts6.V12.Deployments.Cancel.Reply.Update.Status,
            type: VercelContracts6.V12.Deployments.Cancel.Reply.Update.TypeValue,
            url: String,
            version: Double,
            alias: [String]?,
            aliasAssignedAt: VercelContracts6.V12.Deployments.Cancel.Reply.Update.AliasAssignedAt?,
            aliasError: Vercel.AliasError?,
            aliasFinal: String?,
            aliasWarning: Vercel.AliasWarning?,
            alwaysRefuseToBuild: Bool?,
            atproto: Vercel.Atproto?,
            attribution: Vercel.Attribution?,
            autoAssignCustomDomains: Bool?,
            automaticAliases: [String]?,
            buildArtifactUrls: [String]?,
            buildContainerFinishedAt: Double?,
            buildErrorAt: Double?,
            builds: [Vercel.Builds]?,
            canceledAt: Double?,
            checks: Vercel.Checks?,
            checksConclusion: VercelContracts6.V12.Deployments.Cancel.Reply.Update.ChecksConclusion?,
            checksState: VercelContracts6.V12.Deployments.Cancel.Reply.Update.ChecksState?,
            config: Vercel.Config?,
            connectBuildsEnabled: Bool?,
            connectConfigurationId: String?,
            crons: [Vercel.Crons]?,
            customEnvironment: Vercel.CustomEnvironment?,
            defaultRoute: String?,
            deletedAt: Double?,
            errorCode: String?,
            errorLink: String?,
            errorMessage: String?,
            errorStep: String?,
            flags: Vercel.Flags?,
            functions: [String: Vercel.Functions]?,
            gitRepo: Vercel.GitRepo?,
            gitSource: Vercel.GitSource?,
            images: Vercel.Images?,
            initReadyAt: Double?,
            inspectorUrl: String?,
            integrations: Vercel.Integrations?,
            isFirstBranchDeployment: Bool?,
            isInstantStatic: Bool?,
            lambdas: [Vercel.Lambdas]?,
            manualProvisioning: Vercel.ManualProvisioning?,
            microfrontends: Vercel.Microfrontends2?,
            monorepoManager: String?,
            nodeVersion: VercelContracts6.V12.Deployments.Cancel.Reply.Update.NodeVersion?,
            oidcTokenClaims: Vercel.OidcTokenClaims?,
            oomReport: String?,
            originCacheRegion: String?,
            passiveConnectConfigurationId: String?,
            passiveRegions: [String]?,
            platform: Vercel.Platform?,
            prebuilt: Bool?,
            previewCommentsEnabled: Bool?,
            project: Vercel.Project5?,
            ready: Double?,
            readyStateReason: String?,
            readySubstate: VercelContracts6.V12.Deployments.Cancel.Reply.Update.ReadySubstate?,
            resourceConfig: Vercel.ResourceConfig?,
            routes: [Vercel.Routes2]?,
            seatBlock: Vercel.SeatBlock?,
            services: [Vercel.Services]?,
            softDeletedByRetention: Bool?,
            source: VercelContracts6.V12.Deployments.Cancel.Reply.Update.Source?,
            target: VercelContracts6.V12.Deployments.Cancel.Reply.Update.Target?,
            team: Vercel.Team2?,
            undeletedAt: Double?,
            userAliases: [String]?,
            userConfiguredDeploymentId: String?
        ) {
            self.aliasAssigned = aliasAssigned
            self.bootedAt = bootedAt
            self.build = build
            self.buildingAt = buildingAt
            self.buildSkipped = buildSkipped
            self.createdAt = createdAt
            self.createdIn = createdIn
            self.creator = creator
            self.duration = duration
            self.env = env
            self.id = id
            self.isInConcurrentBuildsQueue = isInConcurrentBuildsQueue
            self.isInSystemBuildsQueue = isInSystemBuildsQueue
            self.meta = meta
            self.name = name
            self.ownerId = ownerId
            self.plan = plan
            self.projectId = projectId
            self.projectSettings = projectSettings
            self.`public` = `public`
            self.readyState = readyState
            self.regions = regions
            self.status = status
            self.type = type
            self.url = url
            self.version = version
            self.alias = alias
            self.aliasAssignedAt = aliasAssignedAt
            self.aliasError = aliasError
            self.aliasFinal = aliasFinal
            self.aliasWarning = aliasWarning
            self.alwaysRefuseToBuild = alwaysRefuseToBuild
            self.atproto = atproto
            self.attribution = attribution
            self.autoAssignCustomDomains = autoAssignCustomDomains
            self.automaticAliases = automaticAliases
            self.buildArtifactUrls = buildArtifactUrls
            self.buildContainerFinishedAt = buildContainerFinishedAt
            self.buildErrorAt = buildErrorAt
            self.builds = builds
            self.canceledAt = canceledAt
            self.checks = checks
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.config = config
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.crons = crons
            self.customEnvironment = customEnvironment
            self.defaultRoute = defaultRoute
            self.deletedAt = deletedAt
            self.errorCode = errorCode
            self.errorLink = errorLink
            self.errorMessage = errorMessage
            self.errorStep = errorStep
            self.flags = flags
            self.functions = functions
            self.gitRepo = gitRepo
            self.gitSource = gitSource
            self.images = images
            self.initReadyAt = initReadyAt
            self.inspectorUrl = inspectorUrl
            self.integrations = integrations
            self.isFirstBranchDeployment = isFirstBranchDeployment
            self.isInstantStatic = isInstantStatic
            self.lambdas = lambdas
            self.manualProvisioning = manualProvisioning
            self.microfrontends = microfrontends
            self.monorepoManager = monorepoManager
            self.nodeVersion = nodeVersion
            self.oidcTokenClaims = oidcTokenClaims
            self.oomReport = oomReport
            self.originCacheRegion = originCacheRegion
            self.passiveConnectConfigurationId = passiveConnectConfigurationId
            self.passiveRegions = passiveRegions
            self.platform = platform
            self.prebuilt = prebuilt
            self.previewCommentsEnabled = previewCommentsEnabled
            self.project = project
            self.ready = ready
            self.readyStateReason = readyStateReason
            self.readySubstate = readySubstate
            self.resourceConfig = resourceConfig
            self.routes = routes
            self.seatBlock = seatBlock
            self.services = services
            self.softDeletedByRetention = softDeletedByRetention
            self.source = source
            self.target = target
            self.team = team
            self.undeletedAt = undeletedAt
            self.userAliases = userAliases
            self.userConfiguredDeploymentId = userConfiguredDeploymentId
        }
    }
}

extension VercelContracts6.V12.Deployments.Cancel.Reply.Update.AliasAssignedAt {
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

extension VercelContracts6.V12.Deployments.Cancel.Reply.Update.ChecksConclusion {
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

extension VercelContracts6.V12.Deployments.Cancel.Reply.Update.ChecksState {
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

extension VercelContracts6.V12.Deployments.Cancel.Reply.Update.NodeVersion {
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

extension VercelContracts6.V12.Deployments.Cancel.Reply.Update.Plan {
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

extension VercelContracts6.V12.Deployments.Cancel.Reply.Update.ReadyState {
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

extension VercelContracts6.V12.Deployments.Cancel.Reply.Update.ReadySubstate {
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

extension VercelContracts6.V12.Deployments.Cancel.Reply.Update.Source {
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

extension VercelContracts6.V12.Deployments.Cancel.Reply.Update.Status {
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

extension VercelContracts6.V12.Deployments.Cancel.Reply.Update.Target {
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

extension VercelContracts6.V12.Deployments.Cancel.Reply.Update.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V12.Deployments.Cancel.Reply.Update {
    public enum AliasAssignedAt: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts6.V12.Deployments.Cancel.Reply.Update {
    public enum ChecksConclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case skipped
        case succeeded
        case other(String)
    }
}

extension VercelContracts6.V12.Deployments.Cancel.Reply.Update {
    public enum ChecksState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case registered
        case running
        case other(String)
    }
}

extension VercelContracts6.V12.Deployments.Cancel.Reply.Update {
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

extension VercelContracts6.V12.Deployments.Cancel.Reply.Update {
    public enum Plan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case hobby
        case pro
        case other(String)
    }
}

extension VercelContracts6.V12.Deployments.Cancel.Reply.Update {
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

extension VercelContracts6.V12.Deployments.Cancel.Reply.Update {
    public enum ReadySubstate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promoted
        case rolling
        case staged
        case other(String)
    }
}

extension VercelContracts6.V12.Deployments.Cancel.Reply.Update {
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

extension VercelContracts6.V12.Deployments.Cancel.Reply.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension VercelContracts6.V12.Deployments.Cancel.Reply.Update {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case staging
        case other(String)
    }
}

extension VercelContracts6.V12.Deployments.Cancel.Reply.Update {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lambdas = "LAMBDAS"
    }
}
