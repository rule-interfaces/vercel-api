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

extension VercelContracts11.V12.Deployments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            func update(id: String, _ query: VercelContracts11.V12.Deployments.Cancel.Request.UpdateQuery) async throws(Vercel.Failure) -> VercelContracts11.V12.Deployments.Cancel.Reply.Update
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel: HTTP.Interface {}

extension VercelContracts11.V12.Deployments.Cancel.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v12/deployments"
        \.id
        "cancel"
        HTTP.Query.form(VercelContracts11.V12.Deployments.Cancel.Request.UpdateQuery.self)
    }
}

extension VercelContracts11.V12.Deployments.Cancel {
    public enum Request {}
}

extension VercelContracts11.V12.Deployments.Cancel.Request {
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

extension VercelContracts11.V12.Deployments.Cancel {
    public enum Reply {}
}

extension VercelContracts11.V12.Deployments.Cancel.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("aliasAssigned")
        public var aliasAssigned: Bool
        @Named("bootedAt")
        public var bootedAt: Double
        public var build: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Build
        @Named("buildingAt")
        public var buildingAt: Double
        @Named("buildSkipped")
        public var buildSkipped: Bool
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdIn")
        public var createdIn: String
        public var creator: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Creator
        public var duration: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Duration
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
        public var plan: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Plan
        @Named("projectId")
        public var projectId: String
        @Named("projectSettings")
        public var projectSettings: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ProjectSettings
        public var `public`: Bool
        @Named("readyState")
        public var readyState: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ReadyState
        public var regions: [String]
        public var status: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Status
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.TypeValue
        public var url: String
        public var version: Double
        public var alias: [String]?
        @Named("aliasAssignedAt")
        public var aliasAssignedAt: VercelContracts11.V12.Deployments.Cancel.Reply.Update.AliasAssignedAt?
        @Named("aliasError")
        public var aliasError: VercelContracts11.V12.Deployments.Cancel.Reply.Update.AliasError?
        @Named("aliasFinal")
        public var aliasFinal: String?
        @Named("aliasWarning")
        public var aliasWarning: VercelContracts11.V12.Deployments.Cancel.Reply.Update.AliasWarning?
        @Named("alwaysRefuseToBuild")
        public var alwaysRefuseToBuild: Bool?
        public var atproto: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto?
        public var attribution: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Attribution?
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
        public var builds: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Builds]?
        @Named("canceledAt")
        public var canceledAt: Double?
        public var checks: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Checks?
        @Named("checksConclusion")
        public var checksConclusion: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ChecksConclusion?
        @Named("checksState")
        public var checksState: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ChecksState?
        public var config: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config?
        @Named("connectBuildsEnabled")
        public var connectBuildsEnabled: Bool?
        @Named("connectConfigurationId")
        public var connectConfigurationId: String?
        public var crons: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Crons]?
        @Named("customEnvironment")
        public var customEnvironment: VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment?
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
        public var flags: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Flags?
        public var functions: [String: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions]?
        @Named("gitRepo")
        public var gitRepo: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo?
        @Named("gitSource")
        public var gitSource: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource?
        public var images: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Images?
        @Named("initReadyAt")
        public var initReadyAt: Double?
        @Named("inspectorUrl")
        public var inspectorUrl: String?
        public var integrations: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Integrations?
        @Named("isFirstBranchDeployment")
        public var isFirstBranchDeployment: Bool?
        @Named("isInstantStatic")
        public var isInstantStatic: Bool?
        public var lambdas: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Lambdas]?
        @Named("manualProvisioning")
        public var manualProvisioning: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ManualProvisioning?
        public var microfrontends: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Microfrontends?
        @Named("monorepoManager")
        public var monorepoManager: String?
        @Named("nodeVersion")
        public var nodeVersion: VercelContracts11.V12.Deployments.Cancel.Reply.Update.NodeVersion?
        @Named("oidcTokenClaims")
        public var oidcTokenClaims: VercelContracts11.V12.Deployments.Cancel.Reply.Update.OidcTokenClaims?
        @Named("oomReport")
        public var oomReport: String?
        @Named("originCacheRegion")
        public var originCacheRegion: String?
        @Named("passiveConnectConfigurationId")
        public var passiveConnectConfigurationId: String?
        @Named("passiveRegions")
        public var passiveRegions: [String]?
        public var platform: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Platform?
        public var prebuilt: Bool?
        @Named("previewCommentsEnabled")
        public var previewCommentsEnabled: Bool?
        public var project: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Project?
        public var ready: Double?
        @Named("readyStateReason")
        public var readyStateReason: String?
        @Named("readySubstate")
        public var readySubstate: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ReadySubstate?
        @Named("resourceConfig")
        public var resourceConfig: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig?
        public var routes: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes]?
        @Named("seatBlock")
        public var seatBlock: VercelContracts11.V12.Deployments.Cancel.Reply.Update.SeatBlock?
        public var services: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services]?
        @Named("softDeletedByRetention")
        public var softDeletedByRetention: Bool?
        public var source: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Source?
        public var target: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Target?
        public var team: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Team?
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
            build: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Build,
            buildingAt: Double,
            buildSkipped: Bool,
            createdAt: Double,
            createdIn: String,
            creator: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Creator,
            duration: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Duration,
            env: [String],
            id: String,
            isInConcurrentBuildsQueue: Bool,
            isInSystemBuildsQueue: Bool,
            meta: [String: String],
            name: String,
            ownerId: String,
            plan: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Plan,
            projectId: String,
            projectSettings: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ProjectSettings,
            public: Bool,
            readyState: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ReadyState,
            regions: [String],
            status: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Status,
            url: String,
            version: Double,
            alias: [String]? = nil,
            aliasAssignedAt: VercelContracts11.V12.Deployments.Cancel.Reply.Update.AliasAssignedAt? = nil,
            aliasError: VercelContracts11.V12.Deployments.Cancel.Reply.Update.AliasError? = nil,
            aliasFinal: String? = nil,
            aliasWarning: VercelContracts11.V12.Deployments.Cancel.Reply.Update.AliasWarning? = nil,
            alwaysRefuseToBuild: Bool? = nil,
            atproto: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto? = nil,
            attribution: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Attribution? = nil,
            autoAssignCustomDomains: Bool? = nil,
            automaticAliases: [String]? = nil,
            buildArtifactUrls: [String]? = nil,
            buildContainerFinishedAt: Double? = nil,
            buildErrorAt: Double? = nil,
            builds: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Builds]? = nil,
            canceledAt: Double? = nil,
            checks: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Checks? = nil,
            checksConclusion: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ChecksConclusion? = nil,
            checksState: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ChecksState? = nil,
            config: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config? = nil,
            connectBuildsEnabled: Bool? = nil,
            connectConfigurationId: String? = nil,
            crons: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Crons]? = nil,
            customEnvironment: VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment? = nil,
            defaultRoute: String? = nil,
            deletedAt: Double? = nil,
            errorCode: String? = nil,
            errorLink: String? = nil,
            errorMessage: String? = nil,
            errorStep: String? = nil,
            flags: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Flags? = nil,
            functions: [String: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions]? = nil,
            gitRepo: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo? = nil,
            gitSource: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource? = nil,
            images: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Images? = nil,
            initReadyAt: Double? = nil,
            inspectorUrl: String? = nil,
            integrations: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Integrations? = nil,
            isFirstBranchDeployment: Bool? = nil,
            isInstantStatic: Bool? = nil,
            lambdas: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Lambdas]? = nil,
            manualProvisioning: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ManualProvisioning? = nil,
            microfrontends: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Microfrontends? = nil,
            monorepoManager: String? = nil,
            nodeVersion: VercelContracts11.V12.Deployments.Cancel.Reply.Update.NodeVersion? = nil,
            oidcTokenClaims: VercelContracts11.V12.Deployments.Cancel.Reply.Update.OidcTokenClaims? = nil,
            oomReport: String? = nil,
            originCacheRegion: String? = nil,
            passiveConnectConfigurationId: String? = nil,
            passiveRegions: [String]? = nil,
            platform: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Platform? = nil,
            prebuilt: Bool? = nil,
            previewCommentsEnabled: Bool? = nil,
            project: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Project? = nil,
            ready: Double? = nil,
            readyStateReason: String? = nil,
            readySubstate: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ReadySubstate? = nil,
            resourceConfig: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig? = nil,
            routes: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes]? = nil,
            seatBlock: VercelContracts11.V12.Deployments.Cancel.Reply.Update.SeatBlock? = nil,
            services: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services]? = nil,
            softDeletedByRetention: Bool? = nil,
            source: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Source? = nil,
            target: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Target? = nil,
            team: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Team? = nil,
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
            build: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Build,
            buildingAt: Double,
            buildSkipped: Bool,
            createdAt: Double,
            createdIn: String,
            creator: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Creator,
            duration: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Duration,
            env: [String],
            id: String,
            isInConcurrentBuildsQueue: Bool,
            isInSystemBuildsQueue: Bool,
            meta: [String: String],
            name: String,
            ownerId: String,
            plan: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Plan,
            projectId: String,
            projectSettings: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ProjectSettings,
            public: Bool,
            readyState: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ReadyState,
            regions: [String],
            status: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Status,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.TypeValue,
            url: String,
            version: Double,
            alias: [String]?,
            aliasAssignedAt: VercelContracts11.V12.Deployments.Cancel.Reply.Update.AliasAssignedAt?,
            aliasError: VercelContracts11.V12.Deployments.Cancel.Reply.Update.AliasError?,
            aliasFinal: String?,
            aliasWarning: VercelContracts11.V12.Deployments.Cancel.Reply.Update.AliasWarning?,
            alwaysRefuseToBuild: Bool?,
            atproto: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto?,
            attribution: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Attribution?,
            autoAssignCustomDomains: Bool?,
            automaticAliases: [String]?,
            buildArtifactUrls: [String]?,
            buildContainerFinishedAt: Double?,
            buildErrorAt: Double?,
            builds: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Builds]?,
            canceledAt: Double?,
            checks: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Checks?,
            checksConclusion: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ChecksConclusion?,
            checksState: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ChecksState?,
            config: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config?,
            connectBuildsEnabled: Bool?,
            connectConfigurationId: String?,
            crons: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Crons]?,
            customEnvironment: VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment?,
            defaultRoute: String?,
            deletedAt: Double?,
            errorCode: String?,
            errorLink: String?,
            errorMessage: String?,
            errorStep: String?,
            flags: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Flags?,
            functions: [String: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions]?,
            gitRepo: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo?,
            gitSource: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource?,
            images: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Images?,
            initReadyAt: Double?,
            inspectorUrl: String?,
            integrations: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Integrations?,
            isFirstBranchDeployment: Bool?,
            isInstantStatic: Bool?,
            lambdas: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Lambdas]?,
            manualProvisioning: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ManualProvisioning?,
            microfrontends: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Microfrontends?,
            monorepoManager: String?,
            nodeVersion: VercelContracts11.V12.Deployments.Cancel.Reply.Update.NodeVersion?,
            oidcTokenClaims: VercelContracts11.V12.Deployments.Cancel.Reply.Update.OidcTokenClaims?,
            oomReport: String?,
            originCacheRegion: String?,
            passiveConnectConfigurationId: String?,
            passiveRegions: [String]?,
            platform: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Platform?,
            prebuilt: Bool?,
            previewCommentsEnabled: Bool?,
            project: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Project?,
            ready: Double?,
            readyStateReason: String?,
            readySubstate: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ReadySubstate?,
            resourceConfig: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig?,
            routes: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes]?,
            seatBlock: VercelContracts11.V12.Deployments.Cancel.Reply.Update.SeatBlock?,
            services: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services]?,
            softDeletedByRetention: Bool?,
            source: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Source?,
            target: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Target?,
            team: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Team?,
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.AliasAssignedAt {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto.Object.Enabled {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto.Object {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto.Subscription.Enabled {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto.Subscription.SubscriptionValue.Kinds {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "commit": .commit
            case "identity": .identity
            case "sync": .sync
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .commit: "commit"
        case .identity: "identity"
        case .sync: "sync"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto.Subscription.SubscriptionValue {
    public enum Kinds: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case commit
        case identity
        case sync
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto.Subscription {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto.Subscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionValue: Hashable, Sendable, JSON.Coded {
        public var collections: [String]
        public var path: String
        public var dids: [String]?
        public var kinds: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto.Subscription.SubscriptionValue.Kinds]?

        public init(collections: [String], path: String, dids: [String]? = nil, kinds: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto.Subscription.SubscriptionValue.Kinds]? = nil) {
            self.collections = collections
            self.path = path
            self.dids = dids
            self.kinds = kinds
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["enabled"] == .bool(true) { return .subscription(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto.Subscription.coder.parse(json: json)) }
                if json.isObject && json["enabled"] == .bool(false) { return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto.Object.coder.json(value)
                case .subscription(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto.Subscription.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public let enabled: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto.Object.Enabled

        public init() {
            self.enabled = .`false`
        }

        private init(enabled: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto.Object.Enabled) {
            self.enabled = enabled
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscription: Hashable, Sendable, JSON.Coded {
        public let enabled: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto.Subscription.Enabled
        public var subscription: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto.Subscription.SubscriptionValue

        public init(subscription: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto.Subscription.SubscriptionValue) {
            self.subscription = subscription
            self.enabled = .`true`
        }

        private init(
            enabled: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto.Subscription.Enabled,
            subscription: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto.Subscription.SubscriptionValue
        ) {
            self.enabled = enabled
            self.subscription = subscription
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Attribution.GitUser.Id {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Attribution.GitUser {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Attribution {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Attribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitUser: Hashable, Sendable, JSON.Coded {
        public var id: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Attribution.GitUser.Id
        public var login: String
        public var provider: String?
        public var type: String?

        public init(id: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Attribution.GitUser.Id, login: String, provider: String? = nil, type: String? = nil) {
            self.id = id
            self.login = login
            self.provider = provider
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Attribution {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Checks.DeploymentAlias.State {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Checks.DeploymentAlias {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case pending
        case succeeded
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Checks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentAlias: Hashable, Sendable, JSON.Coded {
        @Named("startedAt")
        public var startedAt: Double
        public var state: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Checks.DeploymentAlias.State
        @Named("completedAt")
        public var completedAt: Double?

        public init(startedAt: Double, state: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Checks.DeploymentAlias.State, completedAt: Double? = nil) {
            self.startedAt = startedAt
            self.state = state
            self.completedAt = completedAt
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ChecksConclusion {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ChecksState {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.FunctionMemoryType {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.FunctionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fluid": .fluid
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fluid: "fluid"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.ResourceConfig.BuildQueue.Configuration {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.ResourceConfig.BuildQueue {
    public enum Configuration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skipNamespaceQueue
        case waitForNamespaceQueue
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.ResourceConfig.ElasticConcurrency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROJECT_SETTING": .projectSetting
            case "SKIP_QUEUE": .skipQueue
            case "TEAM_SETTING": .teamSetting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .projectSetting: "PROJECT_SETTING"
        case .skipQueue: "SKIP_QUEUE"
        case .teamSetting: "TEAM_SETTING"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.ResourceConfig.BuildMachine.PurchaseType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "14cpu-28gb": ._14Cpu28Gb
            case "basic": .basic
            case "enhanced": .enhanced
            case "standard": .standard
            case "turbo": .turbo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._14Cpu28Gb: "14cpu-28gb"
        case .basic: "basic"
        case .enhanced: "enhanced"
        case .standard: "standard"
        case .turbo: "turbo"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.ResourceConfig.BuildMachine {
    public enum PurchaseType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _14Cpu28Gb
        case basic
        case enhanced
        case standard
        case turbo
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildQueue: Hashable, Sendable, JSON.Coded {
        public var configuration: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.ResourceConfig.BuildQueue.Configuration?

        public init(configuration: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.ResourceConfig.BuildQueue.Configuration? = nil) {
            self.configuration = configuration
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.ResourceConfig {
    public enum ElasticConcurrency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case projectSetting
        case skipQueue
        case teamSetting
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildMachine: Hashable, Sendable, JSON.Coded {
        @Named("purchaseType")
        public var purchaseType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.ResourceConfig.BuildMachine.PurchaseType?

        public init(purchaseType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.ResourceConfig.BuildMachine.PurchaseType? = nil) {
            self.purchaseType = purchaseType
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config {
    public enum FunctionMemoryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case performance
        case performanceXl
        case standard
        case standardLegacy
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config {
    public enum FunctionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fluid
        case standard
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceConfig: Hashable, Sendable, JSON.Coded {
        @Named("buildQueue")
        public var buildQueue: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.ResourceConfig.BuildQueue?
        @Named("elasticConcurrency")
        public var elasticConcurrency: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.ResourceConfig.ElasticConcurrency?
        @Named("buildMachine")
        public var buildMachine: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.ResourceConfig.BuildMachine?

        public init(
            buildQueue: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.ResourceConfig.BuildQueue? = nil,
            elasticConcurrency: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.ResourceConfig.ElasticConcurrency? = nil,
            buildMachine: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.ResourceConfig.BuildMachine? = nil
        ) {
            self.buildQueue = buildQueue
            self.elasticConcurrency = elasticConcurrency
            self.buildMachine = buildMachine
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Creator.TypeValue {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Creator {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment.CreatedAt.BranchMatcher.TypeValue {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment.CreatedAt.BranchMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endsWith
        case equals
        case startsWith
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment.CreatedAt.Domains {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment.CreatedAt.TypeValue {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment.CreatedAt {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchMatcher: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment.CreatedAt.BranchMatcher.TypeValue

        public init(pattern: String, type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment.CreatedAt.BranchMatcher.TypeValue) {
            self.pattern = pattern
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment.CreatedAt {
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
        public var verification: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment.CreatedAt.Domains.Verification]?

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
            verification: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment.CreatedAt.Domains.Verification]? = nil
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment.CreatedAt {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["createdAt", "id", "slug", "type", "updatedAt"]) {
                    return .createdAt(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment.CreatedAt.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["id"]) { return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createdAt(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment.CreatedAt.coder.json(value)
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedAt: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var slug: String
        public var type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment.CreatedAt.TypeValue
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("branchMatcher")
        public var branchMatcher: VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment.CreatedAt.BranchMatcher?
        @Named("currentDeploymentAliases")
        public var currentDeploymentAliases: [String]?
        public var description: String?
        public var domains: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment.CreatedAt.Domains]?

        public init(
            createdAt: Double,
            id: String,
            slug: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment.CreatedAt.TypeValue,
            updatedAt: Double,
            branchMatcher: VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment.CreatedAt.BranchMatcher? = nil,
            currentDeploymentAliases: [String]? = nil,
            description: String? = nil,
            domains: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment.CreatedAt.Domains]? = nil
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Flags.Object.Definitions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var label: String?
        public var value: Vercel.FlagJSONValue?

        public init(label: String? = nil, value: Vercel.FlagJSONValue? = nil) {
            self.label = label
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Flags.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Definitions: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var options: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Flags.Object.Definitions.Options]?
        public var url: String?

        public init(description: String? = nil, options: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Flags.Object.Definitions.Options]? = nil, url: String? = nil) {
            self.description = description
            self.options = options
            self.url = url
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Flags {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["definitions"]) { return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Flags.Object.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Flags.Object.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Flags {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var definitions: [String: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Flags.Object.Definitions]

        public init(definitions: [String: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Flags.Object.Definitions]) {
            self.definitions = definitions
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Affinity.Mode {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Affinity {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case strict
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Architecture {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.MaxDuration {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("max")].contains(json) { return .max(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .max(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.QueueV1beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.QueueV1beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV1beta = "queue/v1beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.QueueV2beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.QueueV2beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV2beta = "queue/v2beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.ScheduleV1beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.ScheduleV1beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scheduleV1beta = "schedule/v1beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.QueueV1.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.QueueV1 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV1 = "queue/v1"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("queue/v1beta") {
                    return .queueV1beta(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.QueueV1beta.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("queue/v2beta") {
                    return .queueV2beta(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.QueueV2beta.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("schedule/v1beta") {
                    return .scheduleV1beta(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.ScheduleV1beta.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("queue/v1") {
                    return .queueV1(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.QueueV1.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queueV1beta(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.QueueV1beta.coder.json(value)
                case .queueV2beta(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.QueueV2beta.coder.json(value)
                case .scheduleV1beta(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.ScheduleV1beta.coder.json(value)
                case .queueV1(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.QueueV1.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV1beta: Hashable, Sendable, JSON.Coded {
        public var consumer: String
        public var topic: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.QueueV1beta.TypeValue
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Double?
        @Named("maxConcurrency")
        public var maxConcurrency: Double?
        @Named("maxDeliveries")
        public var maxDeliveries: Double?
        @Named("retryAfterSeconds")
        public var retryAfterSeconds: Double?

        public init(consumer: String, topic: String, initialDelaySeconds: Double? = nil, maxConcurrency: Double? = nil, maxDeliveries: Double? = nil, retryAfterSeconds: Double? = nil) {
            self.consumer = consumer
            self.topic = topic
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
            self.type = .queueV1beta
        }

        private init(
            consumer: String,
            topic: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.QueueV1beta.TypeValue,
            initialDelaySeconds: Double?,
            maxConcurrency: Double?,
            maxDeliveries: Double?,
            retryAfterSeconds: Double?
        ) {
            self.consumer = consumer
            self.topic = topic
            self.type = type
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV2beta: Hashable, Sendable, JSON.Coded {
        public var topic: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.QueueV2beta.TypeValue
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Double?
        @Named("maxConcurrency")
        public var maxConcurrency: Double?
        @Named("maxDeliveries")
        public var maxDeliveries: Double?
        @Named("retryAfterSeconds")
        public var retryAfterSeconds: Double?

        public init(topic: String, initialDelaySeconds: Double? = nil, maxConcurrency: Double? = nil, maxDeliveries: Double? = nil, retryAfterSeconds: Double? = nil) {
            self.topic = topic
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
            self.type = .queueV2beta
        }

        private init(
            topic: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.QueueV2beta.TypeValue,
            initialDelaySeconds: Double?,
            maxConcurrency: Double?,
            maxDeliveries: Double?,
            retryAfterSeconds: Double?
        ) {
            self.topic = topic
            self.type = type
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleV1beta: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.ScheduleV1beta.TypeValue

        public init() {
            self.type = .scheduleV1beta
        }

        private init(type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.ScheduleV1beta.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV1: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.QueueV1.TypeValue

        public init() {
            self.type = .queueV1
        }

        private init(type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.QueueV1.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.QueueV1beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.QueueV1beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV1beta = "queue/v1beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.QueueV2beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.QueueV2beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV2beta = "queue/v2beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.ScheduleV1beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.ScheduleV1beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scheduleV1beta = "schedule/v1beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.QueueV1.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.QueueV1 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV1 = "queue/v1"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("queue/v1beta") {
                    return .queueV1beta(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.QueueV1beta.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("queue/v2beta") {
                    return .queueV2beta(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.QueueV2beta.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("schedule/v1beta") {
                    return .scheduleV1beta(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.ScheduleV1beta.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("queue/v1") {
                    return .queueV1(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.QueueV1.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queueV1beta(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.QueueV1beta.coder.json(value)
                case .queueV2beta(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.QueueV2beta.coder.json(value)
                case .scheduleV1beta(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.ScheduleV1beta.coder.json(value)
                case .queueV1(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.QueueV1.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV1beta: Hashable, Sendable, JSON.Coded {
        public var consumer: String
        public var topic: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.QueueV1beta.TypeValue
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Double?
        @Named("maxConcurrency")
        public var maxConcurrency: Double?
        @Named("maxDeliveries")
        public var maxDeliveries: Double?
        @Named("retryAfterSeconds")
        public var retryAfterSeconds: Double?

        public init(consumer: String, topic: String, initialDelaySeconds: Double? = nil, maxConcurrency: Double? = nil, maxDeliveries: Double? = nil, retryAfterSeconds: Double? = nil) {
            self.consumer = consumer
            self.topic = topic
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
            self.type = .queueV1beta
        }

        private init(
            consumer: String,
            topic: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.QueueV1beta.TypeValue,
            initialDelaySeconds: Double?,
            maxConcurrency: Double?,
            maxDeliveries: Double?,
            retryAfterSeconds: Double?
        ) {
            self.consumer = consumer
            self.topic = topic
            self.type = type
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV2beta: Hashable, Sendable, JSON.Coded {
        public var topic: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.QueueV2beta.TypeValue
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Double?
        @Named("maxConcurrency")
        public var maxConcurrency: Double?
        @Named("maxDeliveries")
        public var maxDeliveries: Double?
        @Named("retryAfterSeconds")
        public var retryAfterSeconds: Double?

        public init(topic: String, initialDelaySeconds: Double? = nil, maxConcurrency: Double? = nil, maxDeliveries: Double? = nil, retryAfterSeconds: Double? = nil) {
            self.topic = topic
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
            self.type = .queueV2beta
        }

        private init(
            topic: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.QueueV2beta.TypeValue,
            initialDelaySeconds: Double?,
            maxConcurrency: Double?,
            maxDeliveries: Double?,
            retryAfterSeconds: Double?
        ) {
            self.topic = topic
            self.type = type
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleV1beta: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.ScheduleV1beta.TypeValue

        public init() {
            self.type = .scheduleV1beta
        }

        private init(type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.ScheduleV1beta.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV1: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.QueueV1.TypeValue

        public init() {
            self.type = .queueV1
        }

        private init(type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.QueueV1.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Affinity: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Affinity.Mode

        public init() {
            self.mode = .strict
        }

        private init(mode: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Affinity.Mode) {
            self.mode = mode
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arm64
        case x8664
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions {
    public enum MaxDuration: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case max(String)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions {
    public enum ExperimentalTriggers: Hashable, Sendable, JSON.Coded {
        indirect case queueV1beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.QueueV1beta)
        indirect case queueV2beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.QueueV2beta)
        indirect case scheduleV1beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.ScheduleV1beta)
        indirect case queueV1(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers.QueueV1)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions {
    public enum Triggers: Hashable, Sendable, JSON.Coded {
        indirect case queueV1beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.QueueV1beta)
        indirect case queueV2beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.QueueV2beta)
        indirect case scheduleV1beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.ScheduleV1beta)
        indirect case queueV1(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers.QueueV1)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Gitlab.OwnerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "team"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Gitlab.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Gitlab {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case user
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Gitlab {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Github.OwnerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "team"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Github.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Github {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case user
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Github {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Bitbucket.OwnerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "team"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Bitbucket.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Bitbucket {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case user
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Bitbucket {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bitbucket
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.VercelValue.OwnerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "team"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.VercelValue.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.VercelValue {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case user
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.VercelValue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercel
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.CursorOrigin.OwnerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "team"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.CursorOrigin.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.CursorOrigin {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case user
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.CursorOrigin {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cursorOrigin = "cursor-origin"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Entire.OwnerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "team"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Entire.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Entire {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case user
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Entire {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entire
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("github") { return .github(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Github.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("bitbucket") { return .bitbucket(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Bitbucket.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("gitlab") { return .gitlab(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Gitlab.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cursor-origin") {
                    return .cursorOrigin(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.CursorOrigin.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("entire") { return .entire(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Entire.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("vercel") { return .vercel(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.VercelValue.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .gitlab(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Gitlab.coder.json(value)
                case .github(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Github.coder.json(value)
                case .bitbucket(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Bitbucket.coder.json(value)
                case .vercel(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.VercelValue.coder.json(value)
                case .cursorOrigin(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.CursorOrigin.coder.json(value)
                case .entire(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Entire.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab: Hashable, Sendable, JSON.Coded {
        @Named("defaultBranch")
        public var defaultBranch: String
        public var name: String
        public var namespace: String
        @Named("ownerType")
        public var ownerType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Gitlab.OwnerType
        public var path: String
        public var `private`: Bool
        @Named("projectId")
        public var projectId: Double
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Gitlab.TypeValue
        public var url: String

        public init(
            defaultBranch: String,
            name: String,
            namespace: String,
            ownerType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Gitlab.OwnerType,
            path: String,
            private: Bool,
            projectId: Double,
            url: String
        ) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.namespace = namespace
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.projectId = projectId
            self.url = url
            self.type = .gitlab
        }

        private init(
            defaultBranch: String,
            name: String,
            namespace: String,
            ownerType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Gitlab.OwnerType,
            path: String,
            private: Bool,
            projectId: Double,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Gitlab.TypeValue,
            url: String
        ) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.namespace = namespace
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.projectId = projectId
            self.type = type
            self.url = url
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github: Hashable, Sendable, JSON.Coded {
        @Named("defaultBranch")
        public var defaultBranch: String
        public var name: String
        public var org: String
        @Named("ownerType")
        public var ownerType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Github.OwnerType
        public var path: String
        public var `private`: Bool
        public var repo: String
        @Named("repoId")
        public var repoId: Double
        @Named("repoOwnerId")
        public var repoOwnerId: Double
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Github.TypeValue

        public init(
            defaultBranch: String,
            name: String,
            org: String,
            ownerType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Github.OwnerType,
            path: String,
            private: Bool,
            repo: String,
            repoId: Double,
            repoOwnerId: Double
        ) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.org = org
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.type = .github
        }

        private init(
            defaultBranch: String,
            name: String,
            org: String,
            ownerType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Github.OwnerType,
            path: String,
            private: Bool,
            repo: String,
            repoId: Double,
            repoOwnerId: Double,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Github.TypeValue
        ) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.org = org
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bitbucket: Hashable, Sendable, JSON.Coded {
        @Named("defaultBranch")
        public var defaultBranch: String
        public var name: String
        public var owner: String
        @Named("ownerType")
        public var ownerType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Bitbucket.OwnerType
        public var path: String
        public var `private`: Bool
        @Named("repoUuid")
        public var repoUuid: String
        public var slug: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Bitbucket.TypeValue
        @Named("workspaceUuid")
        public var workspaceUuid: String

        public init(
            defaultBranch: String,
            name: String,
            owner: String,
            ownerType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Bitbucket.OwnerType,
            path: String,
            private: Bool,
            repoUuid: String,
            slug: String,
            workspaceUuid: String
        ) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.owner = owner
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.repoUuid = repoUuid
            self.slug = slug
            self.workspaceUuid = workspaceUuid
            self.type = .bitbucket
        }

        private init(
            defaultBranch: String,
            name: String,
            owner: String,
            ownerType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Bitbucket.OwnerType,
            path: String,
            private: Bool,
            repoUuid: String,
            slug: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Bitbucket.TypeValue,
            workspaceUuid: String
        ) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.owner = owner
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.repoUuid = repoUuid
            self.slug = slug
            self.type = type
            self.workspaceUuid = workspaceUuid
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelValue: Hashable, Sendable, JSON.Coded {
        @Named("defaultBranch")
        public var defaultBranch: String
        public var name: String
        public var org: String
        @Named("ownerType")
        public var ownerType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.VercelValue.OwnerType
        public var path: String
        public var `private`: Bool
        public var repo: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.VercelValue.TypeValue

        public init(
            defaultBranch: String,
            name: String,
            org: String,
            ownerType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.VercelValue.OwnerType,
            path: String,
            private: Bool,
            repo: String
        ) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.org = org
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.repo = repo
            self.type = .vercel
        }

        private init(
            defaultBranch: String,
            name: String,
            org: String,
            ownerType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.VercelValue.OwnerType,
            path: String,
            private: Bool,
            repo: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.VercelValue.TypeValue
        ) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.org = org
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.repo = repo
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CursorOrigin: Hashable, Sendable, JSON.Coded {
        @Named("defaultBranch")
        public var defaultBranch: String
        public var name: String
        public var owner: String
        @Named("ownerType")
        public var ownerType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.CursorOrigin.OwnerType
        public var path: String
        public var `private`: Bool
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.CursorOrigin.TypeValue

        public init(
            defaultBranch: String,
            name: String,
            owner: String,
            ownerType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.CursorOrigin.OwnerType,
            path: String,
            private: Bool,
            repo: String,
            repoId: String
        ) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.owner = owner
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.repo = repo
            self.repoId = repoId
            self.type = .cursorOrigin
        }

        private init(
            defaultBranch: String,
            name: String,
            owner: String,
            ownerType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.CursorOrigin.OwnerType,
            path: String,
            private: Bool,
            repo: String,
            repoId: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.CursorOrigin.TypeValue
        ) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.owner = owner
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.repo = repo
            self.repoId = repoId
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entire: Hashable, Sendable, JSON.Coded {
        @Named("defaultBranch")
        public var defaultBranch: String
        public var name: String
        public var owner: String
        @Named("ownerType")
        public var ownerType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Entire.OwnerType
        public var path: String
        public var `private`: Bool
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Entire.TypeValue
        @Named("apiBaseUrl")
        public var apiBaseUrl: String?
        @Named("cloneUrl")
        public var cloneUrl: String?
        @Named("entireCloneUrl")
        public var entireCloneUrl: String?

        public init(
            defaultBranch: String,
            name: String,
            owner: String,
            ownerType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Entire.OwnerType,
            path: String,
            private: Bool,
            repo: String,
            repoId: String,
            apiBaseUrl: String? = nil,
            cloneUrl: String? = nil,
            entireCloneUrl: String? = nil
        ) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.owner = owner
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.repo = repo
            self.repoId = repoId
            self.apiBaseUrl = apiBaseUrl
            self.cloneUrl = cloneUrl
            self.entireCloneUrl = entireCloneUrl
            self.type = .entire
        }

        private init(
            defaultBranch: String,
            name: String,
            owner: String,
            ownerType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Entire.OwnerType,
            path: String,
            private: Bool,
            repo: String,
            repoId: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Entire.TypeValue,
            apiBaseUrl: String?,
            cloneUrl: String?,
            entireCloneUrl: String?
        ) {
            self.defaultBranch = defaultBranch
            self.name = name
            self.owner = owner
            self.ownerType = ownerType
            self.path = path
            self.`private` = `private`
            self.repo = repo
            self.repoId = repoId
            self.type = type
            self.apiBaseUrl = apiBaseUrl
            self.cloneUrl = cloneUrl
            self.entireCloneUrl = entireCloneUrl
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github.RepoId {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github {
    public enum RepoId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github2.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost.RepoId {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost {
    public enum RepoId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubCustomHost = "github-custom-host"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost2.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubCustomHost = "github-custom-host"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited.RepoId {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited {
    public enum RepoId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubLimited = "github-limited"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited2.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubLimited = "github-limited"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Gitlab.ProjectId {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Gitlab.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Gitlab {
    public enum ProjectId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Gitlab {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Bitbucket.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Bitbucket {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bitbucket
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Bitbucket2.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Bitbucket2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bitbucket
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.VercelValue.CommitMetadata {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.VercelValue.CommitMetadata {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.VercelValue.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.VercelValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitMetadata: Hashable, Sendable, JSON.Coded {
        public var author: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.VercelValue.CommitMetadata.Author
        public var committer: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.VercelValue.CommitMetadata.Committer
        public var message: String

        public init(
            author: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.VercelValue.CommitMetadata.Author,
            committer: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.VercelValue.CommitMetadata.Committer,
            message: String
        ) {
            self.author = author
            self.committer = committer
            self.message = message
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.VercelValue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercel
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.CursorOrigin.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.CursorOrigin {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cursorOrigin = "cursor-origin"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Entire.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Entire {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entire
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Custom.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Custom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github3.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github3 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost3.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost3 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubCustomHost = "github-custom-host"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited3.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited3 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubLimited = "github-limited"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Gitlab2.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Gitlab2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Bitbucket3.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Bitbucket3 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bitbucket
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Vercel2.CommitMetadata {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Vercel2.CommitMetadata {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Vercel2.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Vercel2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitMetadata: Hashable, Sendable, JSON.Coded {
        public var author: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Vercel2.CommitMetadata.Author
        public var committer: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Vercel2.CommitMetadata.Committer
        public var message: String

        public init(
            author: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Vercel2.CommitMetadata.Author,
            committer: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Vercel2.CommitMetadata.Committer,
            message: String
        ) {
            self.author = author
            self.committer = committer
            self.message = message
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Vercel2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercel
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.CursorOrigin2.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.CursorOrigin2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cursorOrigin = "cursor-origin"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Entire2.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Entire2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entire
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("cursor-origin") {
                    do throws(JSON.Error) {
                        return .cursorOrigin2(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.CursorOrigin2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("entire") {
                    do throws(JSON.Error) {
                        return .entire2(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Entire2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("github-custom-host") {
                    do throws(JSON.Error) {
                        return .githubCustomHost3(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost3.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("bitbucket") {
                    do throws(JSON.Error) {
                        return .bitbucket3(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Bitbucket3.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("vercel") {
                    do throws(JSON.Error) {
                        return .vercel2(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Vercel2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("github-custom-host") {
                    do throws(JSON.Error) {
                        return .githubCustomHost2(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("custom") { return .custom(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Custom.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github") {
                    do throws(JSON.Error) {
                        return .github3(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github3.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("github-limited") {
                    do throws(JSON.Error) {
                        return .githubLimited3(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited3.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("gitlab") {
                    do throws(JSON.Error) {
                        return .gitlab2(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Gitlab2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("github") {
                    do throws(JSON.Error) {
                        return .github2(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("github-custom-host") {
                    return .githubCustomHost(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("github-limited") {
                    do throws(JSON.Error) {
                        return .githubLimited2(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("bitbucket") {
                    do throws(JSON.Error) {
                        return .bitbucket2(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Bitbucket2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("vercel") { return .vercel(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.VercelValue.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github") { return .github(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github-limited") {
                    return .githubLimited(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("gitlab") { return .gitlab(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Gitlab.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("bitbucket") { return .bitbucket(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Bitbucket.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cursor-origin") {
                    return .cursorOrigin(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.CursorOrigin.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("entire") { return .entire(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Entire.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .github(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github.coder.json(value)
                case .github2(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github2.coder.json(value)
                case .githubCustomHost(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost.coder.json(value)
                case .githubCustomHost2(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost2.coder.json(value)
                case .githubLimited(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited.coder.json(value)
                case .githubLimited2(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited2.coder.json(value)
                case .gitlab(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Gitlab.coder.json(value)
                case .bitbucket(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Bitbucket.coder.json(value)
                case .bitbucket2(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Bitbucket2.coder.json(value)
                case .vercel(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.VercelValue.coder.json(value)
                case .cursorOrigin(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.CursorOrigin.coder.json(value)
                case .entire(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Entire.coder.json(value)
                case .custom(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Custom.coder.json(value)
                case .github3(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github3.coder.json(value)
                case .githubCustomHost3(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost3.coder.json(value)
                case .githubLimited3(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited3.coder.json(value)
                case .gitlab2(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Gitlab2.coder.json(value)
                case .bitbucket3(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Bitbucket3.coder.json(value)
                case .vercel2(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Vercel2.coder.json(value)
                case .cursorOrigin2(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.CursorOrigin2.coder.json(value)
                case .entire2(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Entire2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github: Hashable, Sendable, JSON.Coded {
        @Named("repoId")
        public var repoId: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github.RepoId
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github.TypeValue
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var sha: String?

        public init(repoId: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github.RepoId, prId: Double? = nil, ref: String? = nil, sha: String? = nil) {
            self.repoId = repoId
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.type = .github
        }

        private init(
            repoId: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github.RepoId,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github.TypeValue,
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github2: Hashable, Sendable, JSON.Coded {
        public var org: String
        public var repo: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github2.TypeValue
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

        private init(org: String, repo: String, type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github2.TypeValue, prId: Double?, ref: String?, sha: String?) {
            self.org = org
            self.repo = repo
            self.type = type
            self.prId = prId
            self.ref = ref
            self.sha = sha
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubCustomHost: Hashable, Sendable, JSON.Coded {
        public var host: String
        @Named("repoId")
        public var repoId: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost.RepoId
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost.TypeValue
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var sha: String?

        public init(host: String, repoId: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost.RepoId, prId: Double? = nil, ref: String? = nil, sha: String? = nil) {
            self.host = host
            self.repoId = repoId
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.type = .githubCustomHost
        }

        private init(
            host: String,
            repoId: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost.RepoId,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost.TypeValue,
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubCustomHost2: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var org: String
        public var repo: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost2.TypeValue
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
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost2.TypeValue,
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubLimited: Hashable, Sendable, JSON.Coded {
        @Named("repoId")
        public var repoId: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited.RepoId
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited.TypeValue
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var sha: String?

        public init(repoId: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited.RepoId, prId: Double? = nil, ref: String? = nil, sha: String? = nil) {
            self.repoId = repoId
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.type = .githubLimited
        }

        private init(
            repoId: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited.RepoId,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited.TypeValue,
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubLimited2: Hashable, Sendable, JSON.Coded {
        public var org: String
        public var repo: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited2.TypeValue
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

        private init(org: String, repo: String, type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited2.TypeValue, prId: Double?, ref: String?, sha: String?) {
            self.org = org
            self.repo = repo
            self.type = type
            self.prId = prId
            self.ref = ref
            self.sha = sha
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Gitlab.ProjectId
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Gitlab.TypeValue
        @Named("prId")
        public var prId: Double?
        public var ref: String?
        public var sha: String?

        public init(projectId: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Gitlab.ProjectId, prId: Double? = nil, ref: String? = nil, sha: String? = nil) {
            self.projectId = projectId
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.type = .gitlab
        }

        private init(
            projectId: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Gitlab.ProjectId,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Gitlab.TypeValue,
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bitbucket: Hashable, Sendable, JSON.Coded {
        @Named("repoUuid")
        public var repoUuid: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Bitbucket.TypeValue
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

        private init(repoUuid: String, type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Bitbucket.TypeValue, prId: Double?, ref: String?, sha: String?, workspaceUuid: String?) {
            self.repoUuid = repoUuid
            self.type = type
            self.prId = prId
            self.ref = ref
            self.sha = sha
            self.workspaceUuid = workspaceUuid
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bitbucket2: Hashable, Sendable, JSON.Coded {
        public var owner: String
        public var slug: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Bitbucket2.TypeValue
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

        private init(owner: String, slug: String, type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Bitbucket2.TypeValue, prId: Double?, ref: String?, sha: String?) {
            self.owner = owner
            self.slug = slug
            self.type = type
            self.prId = prId
            self.ref = ref
            self.sha = sha
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelValue: Hashable, Sendable, JSON.Coded {
        @Named("repoId")
        public var repoId: String
        public var sha: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.VercelValue.TypeValue
        @Named("commitMetadata")
        public var commitMetadata: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.VercelValue.CommitMetadata?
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
            commitMetadata: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.VercelValue.CommitMetadata? = nil,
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
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.VercelValue.TypeValue,
            commitMetadata: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.VercelValue.CommitMetadata?,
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CursorOrigin: Hashable, Sendable, JSON.Coded {
        @Named("repoId")
        public var repoId: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.CursorOrigin.TypeValue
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
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.CursorOrigin.TypeValue,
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entire: Hashable, Sendable, JSON.Coded {
        @Named("repoId")
        public var repoId: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Entire.TypeValue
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
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Entire.TypeValue,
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        @Named("gitUrl")
        public var gitUrl: String
        public var ref: String
        public var sha: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Custom.TypeValue

        public init(gitUrl: String, ref: String, sha: String) {
            self.gitUrl = gitUrl
            self.ref = ref
            self.sha = sha
            self.type = .custom
        }

        private init(gitUrl: String, ref: String, sha: String, type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Custom.TypeValue) {
            self.gitUrl = gitUrl
            self.ref = ref
            self.sha = sha
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github3: Hashable, Sendable, JSON.Coded {
        public var ref: String
        @Named("repoId")
        public var repoId: Double
        public var sha: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github3.TypeValue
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

        private init(ref: String, repoId: Double, sha: String, type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github3.TypeValue, org: String?, repo: String?) {
            self.ref = ref
            self.repoId = repoId
            self.sha = sha
            self.type = type
            self.org = org
            self.repo = repo
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubCustomHost3: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var ref: String
        @Named("repoId")
        public var repoId: Double
        public var sha: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost3.TypeValue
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
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost3.TypeValue,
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubLimited3: Hashable, Sendable, JSON.Coded {
        public var ref: String
        @Named("repoId")
        public var repoId: Double
        public var sha: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited3.TypeValue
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

        private init(ref: String, repoId: Double, sha: String, type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited3.TypeValue, org: String?, repo: String?) {
            self.ref = ref
            self.repoId = repoId
            self.sha = sha
            self.type = type
            self.org = org
            self.repo = repo
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab2: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: Double
        public var ref: String
        public var sha: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Gitlab2.TypeValue

        public init(projectId: Double, ref: String, sha: String) {
            self.projectId = projectId
            self.ref = ref
            self.sha = sha
            self.type = .gitlab
        }

        private init(projectId: Double, ref: String, sha: String, type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Gitlab2.TypeValue) {
            self.projectId = projectId
            self.ref = ref
            self.sha = sha
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bitbucket3: Hashable, Sendable, JSON.Coded {
        public var ref: String
        @Named("repoUuid")
        public var repoUuid: String
        public var sha: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Bitbucket3.TypeValue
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
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Bitbucket3.TypeValue,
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Vercel2: Hashable, Sendable, JSON.Coded {
        public var org: String
        public var ref: String
        public var repo: String
        public var sha: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Vercel2.TypeValue
        @Named("commitMetadata")
        public var commitMetadata: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Vercel2.CommitMetadata?
        @Named("repoId")
        public var repoId: String?
        @Named("repoPushedAt")
        public var repoPushedAt: Double?

        public init(
            org: String,
            ref: String,
            repo: String,
            sha: String,
            commitMetadata: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Vercel2.CommitMetadata? = nil,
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
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Vercel2.TypeValue,
            commitMetadata: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Vercel2.CommitMetadata?,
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CursorOrigin2: Hashable, Sendable, JSON.Coded {
        public var owner: String
        public var ref: String
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public var sha: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.CursorOrigin2.TypeValue

        public init(owner: String, ref: String, repo: String, repoId: String, sha: String) {
            self.owner = owner
            self.ref = ref
            self.repo = repo
            self.repoId = repoId
            self.sha = sha
            self.type = .cursorOrigin
        }

        private init(owner: String, ref: String, repo: String, repoId: String, sha: String, type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.CursorOrigin2.TypeValue) {
            self.owner = owner
            self.ref = ref
            self.repo = repo
            self.repoId = repoId
            self.sha = sha
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entire2: Hashable, Sendable, JSON.Coded {
        public var owner: String
        public var ref: String
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public var sha: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Entire2.TypeValue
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
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Entire2.TypeValue,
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Images.ContentDispositionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "attachment": .attachment
            case "inline": .inline
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .attachment: "attachment"
        case .inline: "inline"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Images.Formats {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "image/avif": .imageAvif
            case "image/webp": .imageWebp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .imageAvif: "image/avif"
        case .imageWebp: "image/webp"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Images.RemotePatterns.ProtocolValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "https": .https
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .https: "https"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Images.RemotePatterns {
    public enum ProtocolValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case https
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Images {
    public enum ContentDispositionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case attachment
        case inline
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Images {
    public enum Formats: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case imageAvif
        case imageWebp
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Images {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalPatterns: Hashable, Sendable, JSON.Coded {
        public var pathname: String?
        public var search: String?

        public init(pathname: String? = nil, search: String? = nil) {
            self.pathname = pathname
            self.search = search
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Images {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemotePatterns: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var pathname: String?
        public var port: String?
        public var `protocol`: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Images.RemotePatterns.ProtocolValue?
        public var search: String?

        public init(
            hostname: String,
            pathname: String? = nil,
            port: String? = nil,
            protocol: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Images.RemotePatterns.ProtocolValue? = nil,
            search: String? = nil
        ) {
            self.hostname = hostname
            self.pathname = pathname
            self.port = port
            self.`protocol` = `protocol`
            self.search = search
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Integrations.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "pending": .pending
            case "ready": .ready
            case "skipped": .skipped
            case "timeout": .timeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .pending: "pending"
        case .ready: "ready"
        case .skipped: "skipped"
        case .timeout: "timeout"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Integrations {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case pending
        case ready
        case skipped
        case timeout
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Lambdas.ReadyState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUILDING": .building
            case "ERROR": .error
            case "INITIALIZING": .initializing
            case "READY": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .building: "BUILDING"
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Lambdas {
    public enum ReadyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case building
        case error
        case initializing
        case ready
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Lambdas {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        @Named("functionName")
        public var functionName: String
        public var path: String

        public init(functionName: String, path: String) {
            self.functionName = functionName
            self.path = path
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ManualProvisioning.State {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ManualProvisioning {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case pending
        case timeout
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Microfrontends.MfeConfigUploadState.IsDefaultApp {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Microfrontends.MfeConfigUploadState.MfeConfigUploadStateValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no_config": .noConfig
            case "success": .success
            case "waiting_on_build": .waitingOnBuild
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noConfig: "no_config"
        case .success: "success"
        case .waitingOnBuild: "waiting_on_build"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Microfrontends.MfeConfigUploadState {
    public enum IsDefaultApp: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Microfrontends.MfeConfigUploadState {
    public enum MfeConfigUploadStateValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noConfig
        case success
        case waitingOnBuild
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Microfrontends {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["isDefaultApp"] == .bool(true) {
                    return .mfeConfigUploadState(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Microfrontends.MfeConfigUploadState.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["defaultAppProjectName", "groupIds"]) {
                    return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Microfrontends.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Microfrontends.Object.coder.json(value)
                case .mfeConfigUploadState(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Microfrontends.MfeConfigUploadState.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Microfrontends {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("defaultAppProjectName")
        public var defaultAppProjectName: String
        @Named("groupIds")
        public var groupIds: [String]
        @Named("defaultRoute")
        public var defaultRoute: String?
        @Named("isDefaultApp")
        public var isDefaultApp: Bool?

        public init(defaultAppProjectName: String, groupIds: [String], defaultRoute: String? = nil, isDefaultApp: Bool? = nil) {
            self.defaultAppProjectName = defaultAppProjectName
            self.groupIds = groupIds
            self.defaultRoute = defaultRoute
            self.isDefaultApp = isDefaultApp
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Microfrontends {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MfeConfigUploadState: Hashable, Sendable, JSON.Coded {
        @Named("defaultAppProjectName")
        public var defaultAppProjectName: String
        @Named("groupIds")
        public var groupIds: [String]
        @Named("isDefaultApp")
        public let isDefaultApp: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Microfrontends.MfeConfigUploadState.IsDefaultApp
        @Named("defaultRoute")
        public var defaultRoute: String?
        @Named("mfeConfigUploadState")
        public var mfeConfigUploadState: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Microfrontends.MfeConfigUploadState.MfeConfigUploadStateValue?

        public init(
            defaultAppProjectName: String,
            groupIds: [String],
            defaultRoute: String? = nil,
            mfeConfigUploadState: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Microfrontends.MfeConfigUploadState.MfeConfigUploadStateValue? = nil
        ) {
            self.defaultAppProjectName = defaultAppProjectName
            self.groupIds = groupIds
            self.defaultRoute = defaultRoute
            self.mfeConfigUploadState = mfeConfigUploadState
            self.isDefaultApp = .`true`
        }

        private init(
            defaultAppProjectName: String,
            groupIds: [String],
            isDefaultApp: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Microfrontends.MfeConfigUploadState.IsDefaultApp,
            defaultRoute: String?,
            mfeConfigUploadState: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Microfrontends.MfeConfigUploadState.MfeConfigUploadStateValue?
        ) {
            self.defaultAppProjectName = defaultAppProjectName
            self.groupIds = groupIds
            self.isDefaultApp = isDefaultApp
            self.defaultRoute = defaultRoute
            self.mfeConfigUploadState = mfeConfigUploadState
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.NodeVersion {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Plan {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Platform.Origin.TypeValue {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Platform.Origin {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case id
        case url
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Platform {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Platform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Origin: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Platform.Origin.TypeValue
        public var value: String

        public init(type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Platform.Origin.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Platform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ProjectSettings.Framework {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ProjectSettings.NodeVersion {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ProjectSettings {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ProjectSettings {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ProjectSettings {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ProjectSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelFlags: Hashable, Sendable, JSON.Coded {
        @Named("enabledAt")
        public var enabledAt: Double?

        public init(enabledAt: Double? = nil) {
            self.enabledAt = enabledAt
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ProjectSettings {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ReadyState {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ReadySubstate {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic.MachineSelectionType {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic.PurchaseType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "14cpu-28gb": ._14Cpu28Gb
            case "basic": .basic
            case "enhanced": .enhanced
            case "standard": .standard
            case "turbo": .turbo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._14Cpu28Gb: "14cpu-28gb"
        case .basic: "basic"
        case .enhanced: "enhanced"
        case .standard: "standard"
        case .turbo: "turbo"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic.Architecture {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic.DefaultPurchaseType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "basic": .basic
            case "enhanced": .enhanced
            case "none": .none
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basic: "basic"
        case .enhanced: "enhanced"
        case .none: "none"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic.SelectionSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deployment-override": .deploymentOverride
            case "elastic-algorithm": .elasticAlgorithm
            case "plan-default": .planDefault
            case "project-setting": .projectSetting
            case "team-entitlement": .teamEntitlement
            case "team-setting": .teamSetting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deploymentOverride: "deployment-override"
        case .elasticAlgorithm: "elastic-algorithm"
        case .planDefault: "plan-default"
        case .projectSetting: "project-setting"
        case .teamEntitlement: "team-entitlement"
        case .teamSetting: "team-setting"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic {
    public enum MachineSelectionType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case elastic
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic {
    public enum PurchaseType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _14Cpu28Gb
        case basic
        case enhanced
        case standard
        case turbo
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arm64
        case x8664
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic {
    public enum DefaultPurchaseType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basic
        case enhanced
        case none
        case standard
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic {
    public enum SelectionSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deploymentOverride
        case elasticAlgorithm
        case planDefault
        case projectSetting
        case teamEntitlement
        case teamSetting
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Fixed.PurchaseType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "basic": .basic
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
        case .enhanced: "enhanced"
        case .standard: "standard"
        case .turbo: "turbo"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Fixed.Architecture {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Fixed.DefaultPurchaseType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "basic": .basic
            case "enhanced": .enhanced
            case "none": .none
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basic: "basic"
        case .enhanced: "enhanced"
        case .none: "none"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Fixed.SelectionSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deployment-override": .deploymentOverride
            case "elastic-algorithm": .elasticAlgorithm
            case "plan-default": .planDefault
            case "project-setting": .projectSetting
            case "team-entitlement": .teamEntitlement
            case "team-setting": .teamSetting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deploymentOverride: "deployment-override"
        case .elasticAlgorithm: "elastic-algorithm"
        case .planDefault: "plan-default"
        case .projectSetting: "project-setting"
        case .teamEntitlement: "team-entitlement"
        case .teamSetting: "team-setting"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Fixed {
    public enum PurchaseType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basic
        case enhanced
        case standard
        case turbo
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Fixed {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arm64
        case x8664
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Fixed {
    public enum DefaultPurchaseType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basic
        case enhanced
        case none
        case standard
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Fixed {
    public enum SelectionSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deploymentOverride
        case elasticAlgorithm
        case planDefault
        case projectSetting
        case teamEntitlement
        case teamSetting
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["machineSelectionType"] == .string("elastic") {
                    return .elastic(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic.coder.parse(json: json))
                }
                if json.isObject { return .fixed(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Fixed.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .elastic(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic.coder.json(value)
                case .fixed(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Fixed.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Elastic: Hashable, Sendable, JSON.Coded {
        @Named("machineSelectionType")
        public let machineSelectionType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic.MachineSelectionType
        @Named("purchaseType")
        public var purchaseType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic.PurchaseType?
        public var architecture: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic.Architecture?
        public var cores: Double?
        @Named("defaultPurchaseType")
        public var defaultPurchaseType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic.DefaultPurchaseType?
        public var memory: Double?
        @Named("selectionSource")
        public var selectionSource: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic.SelectionSource?

        public init(
            purchaseType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic.PurchaseType? = nil,
            architecture: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic.Architecture? = nil,
            cores: Double? = nil,
            defaultPurchaseType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic.DefaultPurchaseType? = nil,
            memory: Double? = nil,
            selectionSource: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic.SelectionSource? = nil
        ) {
            self.purchaseType = purchaseType
            self.architecture = architecture
            self.cores = cores
            self.defaultPurchaseType = defaultPurchaseType
            self.memory = memory
            self.selectionSource = selectionSource
            self.machineSelectionType = .elastic
        }

        private init(
            machineSelectionType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic.MachineSelectionType,
            purchaseType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic.PurchaseType?,
            architecture: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic.Architecture?,
            cores: Double?,
            defaultPurchaseType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic.DefaultPurchaseType?,
            memory: Double?,
            selectionSource: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic.SelectionSource?
        ) {
            self.machineSelectionType = machineSelectionType
            self.purchaseType = purchaseType
            self.architecture = architecture
            self.cores = cores
            self.defaultPurchaseType = defaultPurchaseType
            self.memory = memory
            self.selectionSource = selectionSource
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fixed: Hashable, Sendable, JSON.Coded {
        @Named("machineSelectionType")
        public var machineSelectionType: String?
        @Named("purchaseType")
        public var purchaseType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Fixed.PurchaseType?
        public var architecture: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Fixed.Architecture?
        public var cores: Double?
        @Named("defaultPurchaseType")
        public var defaultPurchaseType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Fixed.DefaultPurchaseType?
        public var memory: Double?
        @Named("selectionSource")
        public var selectionSource: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Fixed.SelectionSource?

        public init(
            machineSelectionType: String? = nil,
            purchaseType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Fixed.PurchaseType? = nil,
            architecture: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Fixed.Architecture? = nil,
            cores: Double? = nil,
            defaultPurchaseType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Fixed.DefaultPurchaseType? = nil,
            memory: Double? = nil,
            selectionSource: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Fixed.SelectionSource? = nil
        ) {
            self.machineSelectionType = machineSelectionType
            self.purchaseType = purchaseType
            self.architecture = architecture
            self.cores = cores
            self.defaultPurchaseType = defaultPurchaseType
            self.memory = memory
            self.selectionSource = selectionSource
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig {
    public enum BuildMachine: Hashable, Sendable, JSON.Coded {
        indirect case elastic(VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Elastic)
        indirect case fixed(VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine.Fixed)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Destination {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["service"]) {
                    return .service(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Destination.Service.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .service(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Destination.Service.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Destination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Service: Hashable, Sendable, JSON.Coded {
        public var service: String
        public var path: String?
        public var type: String?

        public init(service: String, path: String? = nil, type: String? = nil) {
            self.service = service
            self.path = path
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Host.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Host.Value.Object.Eq {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Host.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Host.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Host.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Host.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Host.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Host.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Host.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Host {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Host.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Key.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "header": .header
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .header: "header"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Key.Value.Object.Eq {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Key.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Key.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Key.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Key.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Key.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Key.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Key.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Key {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case header
        case query
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Key {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Key.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("host") { return .host(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Host.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["key", "type"]) { return .key(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Key.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .host(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Host.coder.json(value)
                case .key(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Key.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Host.TypeValue
        public var value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Host.Value

        public init(value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Host.Value) {
            self.value = value
            self.type = .host
        }

        private init(
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Host.TypeValue,
            value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Host.Value
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Key.TypeValue
        public var value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Key.Value?

        public init(
            key: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Key.TypeValue,
            value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Key.Value? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Host.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Host.Value.Object.Eq {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Host.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Host.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Host.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Host.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Host.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Host.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Host.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Host {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Host.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Key.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "header": .header
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .header: "header"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Key.Value.Object.Eq {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Key.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Key.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Key.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Key.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Key.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Key.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Key.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Key {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case header
        case query
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Key {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Key.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("host") {
                    return .host(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Host.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["key", "type"]) {
                    return .key(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Key.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .host(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Host.coder.json(value)
                case .key(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Key.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Host.TypeValue
        public var value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Host.Value

        public init(value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Host.Value) {
            self.value = value
            self.type = .host
        }

        private init(
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Host.TypeValue,
            value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Host.Value
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Key.TypeValue
        public var value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Key.Value?

        public init(
            key: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Key.TypeValue,
            value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Key.Value? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.Args {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "append": .append
            case "delete": .delete
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .append: "append"
        case .delete: "delete"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.TargetValue.Key.Object.Eq {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.TargetValue.Key.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.TargetValue.Key {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.TargetValue.Key.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.TargetValue.Key.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.TargetValue.Key {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.TargetValue.Key.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var suf: String?

        public init(
            eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.TargetValue.Key.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.suf = suf
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.TargetValue {
    public enum Key: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.TargetValue.Key.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "request.headers": .requestHeaders
            case "request.query": .requestQuery
            case "response.headers": .responseHeaders
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requestHeaders: "request.headers"
        case .requestQuery: "request.query"
        case .responseHeaders: "response.headers"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target {
    public enum Args: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case append
        case delete
        case set
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetValue: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.TargetValue.Key

        public init(key: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.TargetValue.Key) {
            self.key = key
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requestHeaders
        case requestQuery
        case responseHeaders
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Set.Op {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Set.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Set {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case set
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Set {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requestPath = "request.path"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["op"] == .string("set") && json["type"] == .string("request.path") {
                    return .set(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Set.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["op", "target", "type"]) {
                    return .target(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .target(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.coder.json(value)
                case .set(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Set.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.Op
        public var target: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.TargetValue
        public var type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.TypeValue
        public var args: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.Args?
        public var env: [String]?

        public init(
            op: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.Op,
            target: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.TargetValue,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.TypeValue,
            args: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target.Args? = nil,
            env: [String]? = nil
        ) {
            self.op = op
            self.target = target
            self.type = type
            self.args = args
            self.env = env
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var args: String
        public let op: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Set.Op
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Set.TypeValue
        public var env: [String]?
        public var fallback: Bool?

        public init(args: String, env: [String]? = nil, fallback: Bool? = nil) {
            self.args = args
            self.env = env
            self.fallback = fallback
            self.op = .set
            self.type = .requestPath
        }

        private init(
            args: String,
            op: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Set.Op,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Set.TypeValue,
            env: [String]?,
            fallback: Bool?
        ) {
            self.args = args
            self.op = op
            self.type = type
            self.env = env
            self.fallback = fallback
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive {
    public enum Destination: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case service(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Destination.Service)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive {
    public enum Has: Hashable, Sendable, JSON.Coded {
        indirect case host(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Host)
        indirect case key(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has.Key)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Locale: Hashable, Sendable, JSON.Coded {
        public var cookie: String?
        public var redirect: [String: String]?

        public init(cookie: String? = nil, redirect: [String: String]? = nil) {
            self.cookie = cookie
            self.redirect = redirect
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive {
    public enum Missing: Hashable, Sendable, JSON.Coded {
        indirect case host(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Host)
        indirect case key(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing.Key)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Mitigate.Action

        public init(action: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Mitigate.Action) {
            self.action = action
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive {
    public enum Transforms: Hashable, Sendable, JSON.Coded {
        indirect case target(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Target)
        indirect case set(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms.Set)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.Handle.HandleValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "filesystem": .filesystem
            case "hit": .hit
            case "miss": .miss
            case "resource": .resource
            case "rewrite": .rewrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .filesystem: "filesystem"
        case .hit: "hit"
        case .miss: "miss"
        case .resource: "resource"
        case .rewrite: "rewrite"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.Handle {
    public enum HandleValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case filesystem
        case hit
        case miss
        case resource
        case rewrite
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["continue", "middleware", "src"]) {
                    return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.Object.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["src"]) { return .caseSensitive(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["handle"]) { return .handle(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.Handle.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .caseSensitive(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.coder.json(value)
                case .handle(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.Handle.coder.json(value)
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseSensitive: Hashable, Sendable, JSON.Coded {
        public var src: String
        @Named("caseSensitive")
        public var caseSensitive: Bool?
        public var check: Bool?
        public var `continue`: Bool?
        public var dest: String?
        public var destination: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Destination?
        public var env: [String]?
        public var has: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has]?
        public var headers: [String: String]?
        public var important: Bool?
        public var locale: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Locale?
        public var methods: [String]?
        public var middleware: Double?
        @Named("middlewarePath")
        public var middlewarePath: String?
        @Named("middlewareRawSrc")
        public var middlewareRawSrc: [String]?
        public var missing: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing]?
        public var mitigate: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Mitigate?
        public var override: Bool?
        @Named("respectOriginCacheControl")
        public var respectOriginCacheControl: Bool?
        public var source: String?
        public var status: Double?
        @Named("statusCode")
        public var statusCode: Double?
        public var transforms: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms]?

        public init(
            src: String,
            caseSensitive: Bool? = nil,
            check: Bool? = nil,
            continue: Bool? = nil,
            dest: String? = nil,
            destination: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Destination? = nil,
            env: [String]? = nil,
            has: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Has]? = nil,
            headers: [String: String]? = nil,
            important: Bool? = nil,
            locale: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Locale? = nil,
            methods: [String]? = nil,
            middleware: Double? = nil,
            middlewarePath: String? = nil,
            middlewareRawSrc: [String]? = nil,
            missing: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Missing]? = nil,
            mitigate: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Mitigate? = nil,
            override: Bool? = nil,
            respectOriginCacheControl: Bool? = nil,
            source: String? = nil,
            status: Double? = nil,
            statusCode: Double? = nil,
            transforms: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive.Transforms]? = nil
        ) {
            self.src = src
            self.caseSensitive = caseSensitive
            self.check = check
            self.`continue` = `continue`
            self.dest = dest
            self.destination = destination
            self.env = env
            self.has = has
            self.headers = headers
            self.important = important
            self.locale = locale
            self.methods = methods
            self.middleware = middleware
            self.middlewarePath = middlewarePath
            self.middlewareRawSrc = middlewareRawSrc
            self.missing = missing
            self.mitigate = mitigate
            self.override = override
            self.respectOriginCacheControl = respectOriginCacheControl
            self.source = source
            self.status = status
            self.statusCode = statusCode
            self.transforms = transforms
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Handle: Hashable, Sendable, JSON.Coded {
        public var handle: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.Handle.HandleValue
        public var dest: String?
        public var src: String?
        public var status: Double?

        public init(handle: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.Handle.HandleValue, dest: String? = nil, src: String? = nil, status: Double? = nil) {
            self.handle = handle
            self.dest = dest
            self.src = src
            self.status = status
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var `continue`: Bool
        public var middleware: Double
        public var src: String

        public init(continue: Bool, middleware: Double, src: String) {
            self.`continue` = `continue`
            self.middleware = middleware
            self.src = src
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.SeatBlock.BlockCode {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.SeatBlock.GitProvider {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.SeatBlock.GitUserId {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.SeatBlock {
    public enum BlockCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commitAuthorRequired
        case teamAccessRequired
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.SeatBlock {
    public enum GitProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case gitlab
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.SeatBlock {
    public enum GitUserId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.Bindings.Format {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.Bindings {
    public enum Format: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case url
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.LivenessProbe.HttpGet.Scheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HTTP": .http
            case "HTTPS": .https
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "HTTP"
        case .https: "HTTPS"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.LivenessProbe.HttpGet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HttpHeaders: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.LivenessProbe.HttpGet {
    public enum Scheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case https
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.LivenessProbe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HttpGet: Hashable, Sendable, JSON.Coded {
        public var port: Double
        public var host: String?
        @Named("httpHeaders")
        public var httpHeaders: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.LivenessProbe.HttpGet.HttpHeaders]?
        public var path: String?
        public var scheme: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.LivenessProbe.HttpGet.Scheme?

        public init(
            port: Double,
            host: String? = nil,
            httpHeaders: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.LivenessProbe.HttpGet.HttpHeaders]? = nil,
            path: String? = nil,
            scheme: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.LivenessProbe.HttpGet.Scheme? = nil
        ) {
            self.port = port
            self.host = host
            self.httpHeaders = httpHeaders
            self.path = path
            self.scheme = scheme
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.Resources.Requests.Memory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1Gi": ._1Gi
            case "2Gi": ._2Gi
            case "4Gi": ._4Gi
            case "8Gi": ._8Gi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1Gi: "1Gi"
        case ._2Gi: "2Gi"
        case ._4Gi: "4Gi"
        case ._8Gi: "8Gi"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.Resources.Requests {
    public enum Memory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1Gi
        case _2Gi
        case _4Gi
        case _8Gi
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.Resources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Requests: Hashable, Sendable, JSON.Coded {
        public var memory: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.Resources.Requests.Memory

        public init(memory: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.Resources.Requests.Memory) {
            self.memory = memory
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bindings: Hashable, Sendable, JSON.Coded {
        public var env: String
        public let format: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.Bindings.Format
        public var service: String
        public var type: String?

        public init(env: String, service: String, type: String? = nil) {
            self.env = env
            self.service = service
            self.type = type
            self.format = .url
        }

        private init(env: String, format: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.Bindings.Format, service: String, type: String?) {
            self.env = env
            self.format = format
            self.service = service
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LivenessProbe: Hashable, Sendable, JSON.Coded {
        @Named("httpGet")
        public var httpGet: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.LivenessProbe.HttpGet
        @Named("failureThreshold")
        public var failureThreshold: Double?
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Double?
        @Named("periodSeconds")
        public var periodSeconds: Double?
        @Named("successThreshold")
        public var successThreshold: Double?
        @Named("timeoutSeconds")
        public var timeoutSeconds: Double?

        public init(
            httpGet: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.LivenessProbe.HttpGet,
            failureThreshold: Double? = nil,
            initialDelaySeconds: Double? = nil,
            periodSeconds: Double? = nil,
            successThreshold: Double? = nil,
            timeoutSeconds: Double? = nil
        ) {
            self.httpGet = httpGet
            self.failureThreshold = failureThreshold
            self.initialDelaySeconds = initialDelaySeconds
            self.periodSeconds = periodSeconds
            self.successThreshold = successThreshold
            self.timeoutSeconds = timeoutSeconds
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resources: Hashable, Sendable, JSON.Coded {
        public var requests: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.Resources.Requests

        public init(requests: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.Resources.Requests) {
            self.requests = requests
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.ExcludeFiles {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Affinity.Mode {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Affinity {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case strict
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Architecture {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.QueueV1beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.QueueV1beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV1beta = "queue/v1beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.QueueV2beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.QueueV2beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV2beta = "queue/v2beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.ScheduleV1beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.ScheduleV1beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scheduleV1beta = "schedule/v1beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.QueueV1.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.QueueV1 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV1 = "queue/v1"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("queue/v1beta") {
                    return .queueV1beta(
                        try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.QueueV1beta.coder.parse(json: json)
                    )
                }
                if json.isObject && json["type"] == .string("queue/v2beta") {
                    return .queueV2beta(
                        try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.QueueV2beta.coder.parse(json: json)
                    )
                }
                if json.isObject && json["type"] == .string("schedule/v1beta") {
                    return .scheduleV1beta(
                        try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.ScheduleV1beta.coder.parse(json: json)
                    )
                }
                if json.isObject && json["type"] == .string("queue/v1") {
                    return .queueV1(
                        try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.QueueV1.coder.parse(json: json)
                    )
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queueV1beta(let value):
                    try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.QueueV1beta.coder.json(value)

                case .queueV2beta(let value):
                    try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.QueueV2beta.coder.json(value)

                case .scheduleV1beta(let value):
                    try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.ScheduleV1beta.coder.json(value)

                case .queueV1(let value):
                    try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.QueueV1.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV1beta: Hashable, Sendable, JSON.Coded {
        public var consumer: String
        public var topic: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.QueueV1beta.TypeValue
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Double?
        @Named("maxConcurrency")
        public var maxConcurrency: Double?
        @Named("maxDeliveries")
        public var maxDeliveries: Double?
        @Named("retryAfterSeconds")
        public var retryAfterSeconds: Double?

        public init(consumer: String, topic: String, initialDelaySeconds: Double? = nil, maxConcurrency: Double? = nil, maxDeliveries: Double? = nil, retryAfterSeconds: Double? = nil) {
            self.consumer = consumer
            self.topic = topic
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
            self.type = .queueV1beta
        }

        private init(
            consumer: String,
            topic: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.QueueV1beta.TypeValue,
            initialDelaySeconds: Double?,
            maxConcurrency: Double?,
            maxDeliveries: Double?,
            retryAfterSeconds: Double?
        ) {
            self.consumer = consumer
            self.topic = topic
            self.type = type
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV2beta: Hashable, Sendable, JSON.Coded {
        public var topic: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.QueueV2beta.TypeValue
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Double?
        @Named("maxConcurrency")
        public var maxConcurrency: Double?
        @Named("maxDeliveries")
        public var maxDeliveries: Double?
        @Named("retryAfterSeconds")
        public var retryAfterSeconds: Double?

        public init(topic: String, initialDelaySeconds: Double? = nil, maxConcurrency: Double? = nil, maxDeliveries: Double? = nil, retryAfterSeconds: Double? = nil) {
            self.topic = topic
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
            self.type = .queueV2beta
        }

        private init(
            topic: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.QueueV2beta.TypeValue,
            initialDelaySeconds: Double?,
            maxConcurrency: Double?,
            maxDeliveries: Double?,
            retryAfterSeconds: Double?
        ) {
            self.topic = topic
            self.type = type
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleV1beta: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.ScheduleV1beta.TypeValue

        public init() {
            self.type = .scheduleV1beta
        }

        private init(type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.ScheduleV1beta.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV1: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.QueueV1.TypeValue

        public init() {
            self.type = .queueV1
        }

        private init(type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.QueueV1.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.MaxDuration {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("max")].contains(json) { return .max(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .max(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.QueueV1beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.QueueV1beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV1beta = "queue/v1beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.QueueV2beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.QueueV2beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV2beta = "queue/v2beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.ScheduleV1beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.ScheduleV1beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scheduleV1beta = "schedule/v1beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.QueueV1.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.QueueV1 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV1 = "queue/v1"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("queue/v1beta") {
                    return .queueV1beta(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.QueueV1beta.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("queue/v2beta") {
                    return .queueV2beta(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.QueueV2beta.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("schedule/v1beta") {
                    return .scheduleV1beta(
                        try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.ScheduleV1beta.coder.parse(json: json)
                    )
                }
                if json.isObject && json["type"] == .string("queue/v1") {
                    return .queueV1(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.QueueV1.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queueV1beta(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.QueueV1beta.coder.json(value)
                case .queueV2beta(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.QueueV2beta.coder.json(value)

                case .scheduleV1beta(let value):
                    try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.ScheduleV1beta.coder.json(value)

                case .queueV1(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.QueueV1.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV1beta: Hashable, Sendable, JSON.Coded {
        public var consumer: String
        public var topic: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.QueueV1beta.TypeValue
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Double?
        @Named("maxConcurrency")
        public var maxConcurrency: Double?
        @Named("maxDeliveries")
        public var maxDeliveries: Double?
        @Named("retryAfterSeconds")
        public var retryAfterSeconds: Double?

        public init(consumer: String, topic: String, initialDelaySeconds: Double? = nil, maxConcurrency: Double? = nil, maxDeliveries: Double? = nil, retryAfterSeconds: Double? = nil) {
            self.consumer = consumer
            self.topic = topic
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
            self.type = .queueV1beta
        }

        private init(
            consumer: String,
            topic: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.QueueV1beta.TypeValue,
            initialDelaySeconds: Double?,
            maxConcurrency: Double?,
            maxDeliveries: Double?,
            retryAfterSeconds: Double?
        ) {
            self.consumer = consumer
            self.topic = topic
            self.type = type
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV2beta: Hashable, Sendable, JSON.Coded {
        public var topic: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.QueueV2beta.TypeValue
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Double?
        @Named("maxConcurrency")
        public var maxConcurrency: Double?
        @Named("maxDeliveries")
        public var maxDeliveries: Double?
        @Named("retryAfterSeconds")
        public var retryAfterSeconds: Double?

        public init(topic: String, initialDelaySeconds: Double? = nil, maxConcurrency: Double? = nil, maxDeliveries: Double? = nil, retryAfterSeconds: Double? = nil) {
            self.topic = topic
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
            self.type = .queueV2beta
        }

        private init(
            topic: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.QueueV2beta.TypeValue,
            initialDelaySeconds: Double?,
            maxConcurrency: Double?,
            maxDeliveries: Double?,
            retryAfterSeconds: Double?
        ) {
            self.topic = topic
            self.type = type
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleV1beta: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.ScheduleV1beta.TypeValue

        public init() {
            self.type = .scheduleV1beta
        }

        private init(type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.ScheduleV1beta.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV1: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.QueueV1.TypeValue

        public init() {
            self.type = .queueV1
        }

        private init(type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.QueueV1.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Affinity: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Affinity.Mode

        public init() {
            self.mode = .strict
        }

        private init(mode: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Affinity.Mode) {
            self.mode = mode
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arm64
        case x8664
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions {
    public enum ExperimentalTriggers: Hashable, Sendable, JSON.Coded {
        indirect case queueV1beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.QueueV1beta)
        indirect case queueV2beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.QueueV2beta)
        indirect case scheduleV1beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.ScheduleV1beta)
        indirect case queueV1(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers.QueueV1)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions {
    public enum MaxDuration: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case max(String)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions {
    public enum Triggers: Hashable, Sendable, JSON.Coded {
        indirect case queueV1beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.QueueV1beta)
        indirect case queueV2beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.QueueV2beta)
        indirect case scheduleV1beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.ScheduleV1beta)
        indirect case queueV1(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers.QueueV1)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.IncludeFiles {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.MiddlewareMatcher {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.ProjectSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelFlags: Hashable, Sendable, JSON.Coded {
        @Named("enabledAt")
        public var enabledAt: Double?

        public init(enabledAt: Double? = nil) {
            self.enabledAt = enabledAt
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Daemon: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var bindings: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.Bindings]?
        public var command: [String]?
        public var entrypoint: String?
        public var image: String?
        public var instances: [String: Double]?
        @Named("livenessProbe")
        public var livenessProbe: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.LivenessProbe?
        public var perimeter: String?
        public var replicas: [String: Double]?
        public var resources: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.Resources?
        public var root: String?
        @Named("terminationGracePeriodSeconds")
        public var terminationGracePeriodSeconds: Double?
        @Named("buildTarget")
        public var buildTarget: String?

        public init(
            name: String,
            bindings: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.Bindings]? = nil,
            command: [String]? = nil,
            entrypoint: String? = nil,
            image: String? = nil,
            instances: [String: Double]? = nil,
            livenessProbe: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.LivenessProbe? = nil,
            perimeter: String? = nil,
            replicas: [String: Double]? = nil,
            resources: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon.Resources? = nil,
            root: String? = nil,
            terminationGracePeriodSeconds: Double? = nil,
            buildTarget: String? = nil
        ) {
            self.name = name
            self.bindings = bindings
            self.command = command
            self.entrypoint = entrypoint
            self.image = image
            self.instances = instances
            self.livenessProbe = livenessProbe
            self.perimeter = perimeter
            self.replicas = replicas
            self.resources = resources
            self.root = root
            self.terminationGracePeriodSeconds = terminationGracePeriodSeconds
            self.buildTarget = buildTarget
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config {
    public enum ExcludeFiles: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Functions: Hashable, Sendable, JSON.Coded {
        public var affinity: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Affinity?
        public var architecture: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Architecture?
        @Named("excludeFiles")
        public var excludeFiles: String?
        @Named("experimentalTriggers")
        public var experimentalTriggers: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers]?
        @Named("functionFailoverRegions")
        public var functionFailoverRegions: [String]?
        @Named("includeFiles")
        public var includeFiles: String?
        @Named("installCommand")
        public var installCommand: String?
        @Named("maxConcurrency")
        public var maxConcurrency: Double?
        @Named("maxDuration")
        public var maxDuration: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.MaxDuration?
        public var memory: Double?
        public var perimeter: String?
        public var regions: [String]?
        public var runtime: String?
        @Named("supportsCancellation")
        public var supportsCancellation: Bool?
        public var triggers: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers]?

        public init(
            affinity: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Affinity? = nil,
            architecture: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Architecture? = nil,
            excludeFiles: String? = nil,
            experimentalTriggers: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.ExperimentalTriggers]? = nil,
            functionFailoverRegions: [String]? = nil,
            includeFiles: String? = nil,
            installCommand: String? = nil,
            maxConcurrency: Double? = nil,
            maxDuration: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.MaxDuration? = nil,
            memory: Double? = nil,
            perimeter: String? = nil,
            regions: [String]? = nil,
            runtime: String? = nil,
            supportsCancellation: Bool? = nil,
            triggers: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions.Triggers]? = nil
        ) {
            self.affinity = affinity
            self.architecture = architecture
            self.excludeFiles = excludeFiles
            self.experimentalTriggers = experimentalTriggers
            self.functionFailoverRegions = functionFailoverRegions
            self.includeFiles = includeFiles
            self.installCommand = installCommand
            self.maxConcurrency = maxConcurrency
            self.maxDuration = maxDuration
            self.memory = memory
            self.perimeter = perimeter
            self.regions = regions
            self.runtime = runtime
            self.supportsCancellation = supportsCancellation
            self.triggers = triggers
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config {
    public enum IncludeFiles: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config {
    public enum MiddlewareMatcher: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectSettings: Hashable, Sendable, JSON.Coded {
        @Named("autoExposeSystemEnvs")
        public var autoExposeSystemEnvs: Bool?
        @Named("buildCommand")
        public var buildCommand: String?
        @Named("commandForIgnoringBuildStep")
        public var commandForIgnoringBuildStep: String?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("devCommand")
        public var devCommand: String?
        @Named("directoryListing")
        public var directoryListing: Bool?
        public var framework: String?
        @Named("gitForkProtection")
        public var gitForkProtection: Bool?
        @Named("installCommand")
        public var installCommand: String?
        @Named("monorepoManager")
        public var monorepoManager: String?
        @Named("nodeVersion")
        public var nodeVersion: String?
        @Named("outputDirectory")
        public var outputDirectory: String?
        @Named("rootDirectory")
        public var rootDirectory: String?
        @Named("sourceFilesOutsideRootDirectory")
        public var sourceFilesOutsideRootDirectory: Bool?
        @Named("vercelFlags")
        public var vercelFlags: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.ProjectSettings.VercelFlags?

        public init(
            autoExposeSystemEnvs: Bool? = nil,
            buildCommand: String? = nil,
            commandForIgnoringBuildStep: String? = nil,
            createdAt: Double? = nil,
            devCommand: String? = nil,
            directoryListing: Bool? = nil,
            framework: String? = nil,
            gitForkProtection: Bool? = nil,
            installCommand: String? = nil,
            monorepoManager: String? = nil,
            nodeVersion: String? = nil,
            outputDirectory: String? = nil,
            rootDirectory: String? = nil,
            sourceFilesOutsideRootDirectory: Bool? = nil,
            vercelFlags: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.ProjectSettings.VercelFlags? = nil
        ) {
            self.autoExposeSystemEnvs = autoExposeSystemEnvs
            self.buildCommand = buildCommand
            self.commandForIgnoringBuildStep = commandForIgnoringBuildStep
            self.createdAt = createdAt
            self.devCommand = devCommand
            self.directoryListing = directoryListing
            self.framework = framework
            self.gitForkProtection = gitForkProtection
            self.installCommand = installCommand
            self.monorepoManager = monorepoManager
            self.nodeVersion = nodeVersion
            self.outputDirectory = outputDirectory
            self.rootDirectory = rootDirectory
            self.sourceFilesOutsideRootDirectory = sourceFilesOutsideRootDirectory
            self.vercelFlags = vercelFlags
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulesEntrypoint: Hashable, Sendable, JSON.Coded {
        public var files: [String]

        public init(files: [String]) {
            self.files = files
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulesModule: Hashable, Sendable, JSON.Coded {
        public var module: String

        public init(module: String) {
            self.module = module
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        @Named("buildCommand")
        public var buildCommand: String?
        public var buildpack: String?
        public var bundle: Bool?
        @Named("bunVersion")
        public var bunVersion: String?
        public var daemon: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon?
        public var debug: Bool?
        @Named("devCommand")
        public var devCommand: String?
        @Named("excludeFiles")
        public var excludeFiles: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.ExcludeFiles?
        public var framework: String?
        public var functions: [String: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions]?
        public var helpers: Bool?
        public var `import`: [String: String]?
        @Named("includeFiles")
        public var includeFiles: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.IncludeFiles?
        @Named("installCommand")
        public var installCommand: String?
        public var ldsflags: String?
        @Named("maxLambdaSize")
        public var maxLambdaSize: String?
        public var middleware: Bool?
        @Named("middlewareMatcher")
        public var middlewareMatcher: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.MiddlewareMatcher?
        @Named("middlewareRuntime")
        public var middlewareRuntime: String?
        @Named("nodeVersion")
        public var nodeVersion: String?
        @Named("outputDirectory")
        public var outputDirectory: String?
        @Named("projectSettings")
        public var projectSettings: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.ProjectSettings?
        @Named("publishContainerImages")
        public var publishContainerImages: Bool?
        public var rust: String?
        @Named("schedulesEntrypoint")
        public var schedulesEntrypoint: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.SchedulesEntrypoint?
        @Named("schedulesModule")
        public var schedulesModule: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.SchedulesModule?
        @Named("serviceName")
        public var serviceName: String?
        @Named("zeroConfig")
        public var zeroConfig: Bool?

        @inline(never)
        public init(
            buildCommand: String? = nil,
            buildpack: String? = nil,
            bundle: Bool? = nil,
            bunVersion: String? = nil,
            daemon: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Daemon? = nil,
            debug: Bool? = nil,
            devCommand: String? = nil,
            excludeFiles: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.ExcludeFiles? = nil,
            framework: String? = nil,
            functions: [String: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.Functions]? = nil,
            helpers: Bool? = nil,
            import: [String: String]? = nil,
            includeFiles: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.IncludeFiles? = nil,
            installCommand: String? = nil,
            ldsflags: String? = nil,
            maxLambdaSize: String? = nil,
            middleware: Bool? = nil,
            middlewareMatcher: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.MiddlewareMatcher? = nil,
            middlewareRuntime: String? = nil,
            nodeVersion: String? = nil,
            outputDirectory: String? = nil,
            projectSettings: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.ProjectSettings? = nil,
            publishContainerImages: Bool? = nil,
            rust: String? = nil,
            schedulesEntrypoint: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.SchedulesEntrypoint? = nil,
            schedulesModule: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config.SchedulesModule? = nil,
            serviceName: String? = nil,
            zeroConfig: Bool? = nil
        ) {
            self.buildCommand = buildCommand
            self.buildpack = buildpack
            self.bundle = bundle
            self.bunVersion = bunVersion
            self.daemon = daemon
            self.debug = debug
            self.devCommand = devCommand
            self.excludeFiles = excludeFiles
            self.framework = framework
            self.functions = functions
            self.helpers = helpers
            self.`import` = `import`
            self.includeFiles = includeFiles
            self.installCommand = installCommand
            self.ldsflags = ldsflags
            self.maxLambdaSize = maxLambdaSize
            self.middleware = middleware
            self.middlewareMatcher = middlewareMatcher
            self.middlewareRuntime = middlewareRuntime
            self.nodeVersion = nodeVersion
            self.outputDirectory = outputDirectory
            self.projectSettings = projectSettings
            self.publishContainerImages = publishContainerImages
            self.rust = rust
            self.schedulesEntrypoint = schedulesEntrypoint
            self.schedulesModule = schedulesModule
            self.serviceName = serviceName
            self.zeroConfig = zeroConfig
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Env.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Env {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceRef = "service-ref"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.RoutePrefixSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "configured": .configured
            case "generated": .generated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .configured: "configured"
        case .generated: "generated"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Schedule {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Schema {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Topics {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textList(try JSON.Array(String.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .objectList(try JSON.Array(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Topics.ObjectList.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .objectList(let value): try JSON.Array(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Topics.ObjectList.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Topics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList: Hashable, Sendable, JSON.Coded {
        public var topic: String
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Double?
        @Named("retryAfterSeconds")
        public var retryAfterSeconds: Double?

        public init(topic: String, initialDelaySeconds: Double? = nil, retryAfterSeconds: Double? = nil) {
            self.topic = topic
            self.initialDelaySeconds = initialDelaySeconds
            self.retryAfterSeconds = retryAfterSeconds
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Trigger {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queue": .queue
            case "schedule": .schedule
            case "workflow": .workflow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queue: "queue"
        case .schedule: "schedule"
        case .workflow: "workflow"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.TypeValue {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Builder: Hashable, Sendable, JSON.Coded {
        public var use: String
        public var config: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config?
        public var src: String?

        @inline(never)
        public init(use: String, config: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder.Config? = nil, src: String? = nil) {
            self.use = use
            self.config = config
            self.src = src
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Env: Hashable, Sendable, JSON.Coded {
        public var service: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Env.TypeValue

        public init(service: String) {
            self.service = service
            self.type = .serviceRef
        }

        private init(service: String, type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Env.TypeValue) {
            self.service = service
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices {
    public enum RoutePrefixSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case configured
        case generated
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices {
    public enum Schedule: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices {
    public enum Schema: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experimentalServices
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices {
    public enum Topics: Hashable, Sendable, JSON.Coded {
        indirect case textList([String])
        indirect case objectList([VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Topics.ObjectList])
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices {
    public enum Trigger: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queue
        case schedule
        case workflow
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cron
        case job
        case web
        case worker
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Bindings.Format {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Bindings {
    public enum Format: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case url
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.Bindings.Format {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.Bindings {
    public enum Format: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case url
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.LivenessProbe.HttpGet.Scheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HTTP": .http
            case "HTTPS": .https
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "HTTP"
        case .https: "HTTPS"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.LivenessProbe.HttpGet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HttpHeaders: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.LivenessProbe.HttpGet {
    public enum Scheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case https
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.LivenessProbe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HttpGet: Hashable, Sendable, JSON.Coded {
        public var port: Double
        public var host: String?
        @Named("httpHeaders")
        public var httpHeaders: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.LivenessProbe.HttpGet.HttpHeaders]?
        public var path: String?
        public var scheme: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.LivenessProbe.HttpGet.Scheme?

        public init(
            port: Double,
            host: String? = nil,
            httpHeaders: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.LivenessProbe.HttpGet.HttpHeaders]? = nil,
            path: String? = nil,
            scheme: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.LivenessProbe.HttpGet.Scheme? = nil
        ) {
            self.port = port
            self.host = host
            self.httpHeaders = httpHeaders
            self.path = path
            self.scheme = scheme
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.Resources.Requests.Memory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1Gi": ._1Gi
            case "2Gi": ._2Gi
            case "4Gi": ._4Gi
            case "8Gi": ._8Gi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1Gi: "1Gi"
        case ._2Gi: "2Gi"
        case ._4Gi: "4Gi"
        case ._8Gi: "8Gi"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.Resources.Requests {
    public enum Memory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1Gi
        case _2Gi
        case _4Gi
        case _8Gi
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.Resources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Requests: Hashable, Sendable, JSON.Coded {
        public var memory: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.Resources.Requests.Memory

        public init(memory: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.Resources.Requests.Memory) {
            self.memory = memory
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bindings: Hashable, Sendable, JSON.Coded {
        public var env: String
        public let format: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.Bindings.Format
        public var service: String
        public var type: String?

        public init(env: String, service: String, type: String? = nil) {
            self.env = env
            self.service = service
            self.type = type
            self.format = .url
        }

        private init(env: String, format: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.Bindings.Format, service: String, type: String?) {
            self.env = env
            self.format = format
            self.service = service
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LivenessProbe: Hashable, Sendable, JSON.Coded {
        @Named("httpGet")
        public var httpGet: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.LivenessProbe.HttpGet
        @Named("failureThreshold")
        public var failureThreshold: Double?
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Double?
        @Named("periodSeconds")
        public var periodSeconds: Double?
        @Named("successThreshold")
        public var successThreshold: Double?
        @Named("timeoutSeconds")
        public var timeoutSeconds: Double?

        public init(
            httpGet: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.LivenessProbe.HttpGet,
            failureThreshold: Double? = nil,
            initialDelaySeconds: Double? = nil,
            periodSeconds: Double? = nil,
            successThreshold: Double? = nil,
            timeoutSeconds: Double? = nil
        ) {
            self.httpGet = httpGet
            self.failureThreshold = failureThreshold
            self.initialDelaySeconds = initialDelaySeconds
            self.periodSeconds = periodSeconds
            self.successThreshold = successThreshold
            self.timeoutSeconds = timeoutSeconds
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resources: Hashable, Sendable, JSON.Coded {
        public var requests: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.Resources.Requests

        public init(requests: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.Resources.Requests) {
            self.requests = requests
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.ExcludeFiles {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Affinity.Mode {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Affinity {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case strict
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Architecture {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.QueueV1beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.QueueV1beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV1beta = "queue/v1beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.QueueV2beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.QueueV2beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV2beta = "queue/v2beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.ScheduleV1beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.ScheduleV1beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scheduleV1beta = "schedule/v1beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.QueueV1.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.QueueV1 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV1 = "queue/v1"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("queue/v1beta") {
                    return .queueV1beta(
                        try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.QueueV1beta.coder.parse(json: json)
                    )
                }
                if json.isObject && json["type"] == .string("queue/v2beta") {
                    return .queueV2beta(
                        try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.QueueV2beta.coder.parse(json: json)
                    )
                }
                if json.isObject && json["type"] == .string("schedule/v1beta") {
                    return .scheduleV1beta(
                        try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.ScheduleV1beta.coder.parse(json: json)
                    )
                }
                if json.isObject && json["type"] == .string("queue/v1") {
                    return .queueV1(
                        try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.QueueV1.coder.parse(json: json)
                    )
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queueV1beta(let value):
                    try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.QueueV1beta.coder.json(value)

                case .queueV2beta(let value):
                    try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.QueueV2beta.coder.json(value)

                case .scheduleV1beta(let value):
                    try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.ScheduleV1beta.coder.json(value)

                case .queueV1(let value):
                    try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.QueueV1.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV1beta: Hashable, Sendable, JSON.Coded {
        public var consumer: String
        public var topic: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.QueueV1beta.TypeValue
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Double?
        @Named("maxConcurrency")
        public var maxConcurrency: Double?
        @Named("maxDeliveries")
        public var maxDeliveries: Double?
        @Named("retryAfterSeconds")
        public var retryAfterSeconds: Double?

        public init(consumer: String, topic: String, initialDelaySeconds: Double? = nil, maxConcurrency: Double? = nil, maxDeliveries: Double? = nil, retryAfterSeconds: Double? = nil) {
            self.consumer = consumer
            self.topic = topic
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
            self.type = .queueV1beta
        }

        private init(
            consumer: String,
            topic: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.QueueV1beta.TypeValue,
            initialDelaySeconds: Double?,
            maxConcurrency: Double?,
            maxDeliveries: Double?,
            retryAfterSeconds: Double?
        ) {
            self.consumer = consumer
            self.topic = topic
            self.type = type
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV2beta: Hashable, Sendable, JSON.Coded {
        public var topic: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.QueueV2beta.TypeValue
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Double?
        @Named("maxConcurrency")
        public var maxConcurrency: Double?
        @Named("maxDeliveries")
        public var maxDeliveries: Double?
        @Named("retryAfterSeconds")
        public var retryAfterSeconds: Double?

        public init(topic: String, initialDelaySeconds: Double? = nil, maxConcurrency: Double? = nil, maxDeliveries: Double? = nil, retryAfterSeconds: Double? = nil) {
            self.topic = topic
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
            self.type = .queueV2beta
        }

        private init(
            topic: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.QueueV2beta.TypeValue,
            initialDelaySeconds: Double?,
            maxConcurrency: Double?,
            maxDeliveries: Double?,
            retryAfterSeconds: Double?
        ) {
            self.topic = topic
            self.type = type
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleV1beta: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.ScheduleV1beta.TypeValue

        public init() {
            self.type = .scheduleV1beta
        }

        private init(type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.ScheduleV1beta.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV1: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.QueueV1.TypeValue

        public init() {
            self.type = .queueV1
        }

        private init(type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.QueueV1.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.MaxDuration {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("max")].contains(json) { return .max(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .max(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.QueueV1beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.QueueV1beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV1beta = "queue/v1beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.QueueV2beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.QueueV2beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV2beta = "queue/v2beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.ScheduleV1beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.ScheduleV1beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scheduleV1beta = "schedule/v1beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.QueueV1.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.QueueV1 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV1 = "queue/v1"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("queue/v1beta") {
                    return .queueV1beta(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.QueueV1beta.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("queue/v2beta") {
                    return .queueV2beta(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.QueueV2beta.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("schedule/v1beta") {
                    return .scheduleV1beta(
                        try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.ScheduleV1beta.coder.parse(json: json)
                    )
                }
                if json.isObject && json["type"] == .string("queue/v1") {
                    return .queueV1(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.QueueV1.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queueV1beta(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.QueueV1beta.coder.json(value)
                case .queueV2beta(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.QueueV2beta.coder.json(value)

                case .scheduleV1beta(let value):
                    try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.ScheduleV1beta.coder.json(value)

                case .queueV1(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.QueueV1.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV1beta: Hashable, Sendable, JSON.Coded {
        public var consumer: String
        public var topic: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.QueueV1beta.TypeValue
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Double?
        @Named("maxConcurrency")
        public var maxConcurrency: Double?
        @Named("maxDeliveries")
        public var maxDeliveries: Double?
        @Named("retryAfterSeconds")
        public var retryAfterSeconds: Double?

        public init(consumer: String, topic: String, initialDelaySeconds: Double? = nil, maxConcurrency: Double? = nil, maxDeliveries: Double? = nil, retryAfterSeconds: Double? = nil) {
            self.consumer = consumer
            self.topic = topic
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
            self.type = .queueV1beta
        }

        private init(
            consumer: String,
            topic: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.QueueV1beta.TypeValue,
            initialDelaySeconds: Double?,
            maxConcurrency: Double?,
            maxDeliveries: Double?,
            retryAfterSeconds: Double?
        ) {
            self.consumer = consumer
            self.topic = topic
            self.type = type
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV2beta: Hashable, Sendable, JSON.Coded {
        public var topic: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.QueueV2beta.TypeValue
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Double?
        @Named("maxConcurrency")
        public var maxConcurrency: Double?
        @Named("maxDeliveries")
        public var maxDeliveries: Double?
        @Named("retryAfterSeconds")
        public var retryAfterSeconds: Double?

        public init(topic: String, initialDelaySeconds: Double? = nil, maxConcurrency: Double? = nil, maxDeliveries: Double? = nil, retryAfterSeconds: Double? = nil) {
            self.topic = topic
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
            self.type = .queueV2beta
        }

        private init(
            topic: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.QueueV2beta.TypeValue,
            initialDelaySeconds: Double?,
            maxConcurrency: Double?,
            maxDeliveries: Double?,
            retryAfterSeconds: Double?
        ) {
            self.topic = topic
            self.type = type
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleV1beta: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.ScheduleV1beta.TypeValue

        public init() {
            self.type = .scheduleV1beta
        }

        private init(type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.ScheduleV1beta.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV1: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.QueueV1.TypeValue

        public init() {
            self.type = .queueV1
        }

        private init(type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.QueueV1.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Affinity: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Affinity.Mode

        public init() {
            self.mode = .strict
        }

        private init(mode: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Affinity.Mode) {
            self.mode = mode
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arm64
        case x8664
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions {
    public enum ExperimentalTriggers: Hashable, Sendable, JSON.Coded {
        indirect case queueV1beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.QueueV1beta)
        indirect case queueV2beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.QueueV2beta)
        indirect case scheduleV1beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.ScheduleV1beta)
        indirect case queueV1(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers.QueueV1)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions {
    public enum MaxDuration: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case max(String)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions {
    public enum Triggers: Hashable, Sendable, JSON.Coded {
        indirect case queueV1beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.QueueV1beta)
        indirect case queueV2beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.QueueV2beta)
        indirect case scheduleV1beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.ScheduleV1beta)
        indirect case queueV1(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers.QueueV1)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.IncludeFiles {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.MiddlewareMatcher {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.ProjectSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelFlags: Hashable, Sendable, JSON.Coded {
        @Named("enabledAt")
        public var enabledAt: Double?

        public init(enabledAt: Double? = nil) {
            self.enabledAt = enabledAt
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Daemon: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var bindings: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.Bindings]?
        public var command: [String]?
        public var entrypoint: String?
        public var image: String?
        public var instances: [String: Double]?
        @Named("livenessProbe")
        public var livenessProbe: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.LivenessProbe?
        public var perimeter: String?
        public var replicas: [String: Double]?
        public var resources: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.Resources?
        public var root: String?
        @Named("terminationGracePeriodSeconds")
        public var terminationGracePeriodSeconds: Double?
        @Named("buildTarget")
        public var buildTarget: String?

        public init(
            name: String,
            bindings: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.Bindings]? = nil,
            command: [String]? = nil,
            entrypoint: String? = nil,
            image: String? = nil,
            instances: [String: Double]? = nil,
            livenessProbe: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.LivenessProbe? = nil,
            perimeter: String? = nil,
            replicas: [String: Double]? = nil,
            resources: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon.Resources? = nil,
            root: String? = nil,
            terminationGracePeriodSeconds: Double? = nil,
            buildTarget: String? = nil
        ) {
            self.name = name
            self.bindings = bindings
            self.command = command
            self.entrypoint = entrypoint
            self.image = image
            self.instances = instances
            self.livenessProbe = livenessProbe
            self.perimeter = perimeter
            self.replicas = replicas
            self.resources = resources
            self.root = root
            self.terminationGracePeriodSeconds = terminationGracePeriodSeconds
            self.buildTarget = buildTarget
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config {
    public enum ExcludeFiles: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Functions: Hashable, Sendable, JSON.Coded {
        public var affinity: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Affinity?
        public var architecture: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Architecture?
        @Named("excludeFiles")
        public var excludeFiles: String?
        @Named("experimentalTriggers")
        public var experimentalTriggers: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers]?
        @Named("functionFailoverRegions")
        public var functionFailoverRegions: [String]?
        @Named("includeFiles")
        public var includeFiles: String?
        @Named("installCommand")
        public var installCommand: String?
        @Named("maxConcurrency")
        public var maxConcurrency: Double?
        @Named("maxDuration")
        public var maxDuration: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.MaxDuration?
        public var memory: Double?
        public var perimeter: String?
        public var regions: [String]?
        public var runtime: String?
        @Named("supportsCancellation")
        public var supportsCancellation: Bool?
        public var triggers: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers]?

        public init(
            affinity: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Affinity? = nil,
            architecture: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Architecture? = nil,
            excludeFiles: String? = nil,
            experimentalTriggers: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.ExperimentalTriggers]? = nil,
            functionFailoverRegions: [String]? = nil,
            includeFiles: String? = nil,
            installCommand: String? = nil,
            maxConcurrency: Double? = nil,
            maxDuration: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.MaxDuration? = nil,
            memory: Double? = nil,
            perimeter: String? = nil,
            regions: [String]? = nil,
            runtime: String? = nil,
            supportsCancellation: Bool? = nil,
            triggers: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions.Triggers]? = nil
        ) {
            self.affinity = affinity
            self.architecture = architecture
            self.excludeFiles = excludeFiles
            self.experimentalTriggers = experimentalTriggers
            self.functionFailoverRegions = functionFailoverRegions
            self.includeFiles = includeFiles
            self.installCommand = installCommand
            self.maxConcurrency = maxConcurrency
            self.maxDuration = maxDuration
            self.memory = memory
            self.perimeter = perimeter
            self.regions = regions
            self.runtime = runtime
            self.supportsCancellation = supportsCancellation
            self.triggers = triggers
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config {
    public enum IncludeFiles: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config {
    public enum MiddlewareMatcher: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectSettings: Hashable, Sendable, JSON.Coded {
        @Named("autoExposeSystemEnvs")
        public var autoExposeSystemEnvs: Bool?
        @Named("buildCommand")
        public var buildCommand: String?
        @Named("commandForIgnoringBuildStep")
        public var commandForIgnoringBuildStep: String?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("devCommand")
        public var devCommand: String?
        @Named("directoryListing")
        public var directoryListing: Bool?
        public var framework: String?
        @Named("gitForkProtection")
        public var gitForkProtection: Bool?
        @Named("installCommand")
        public var installCommand: String?
        @Named("monorepoManager")
        public var monorepoManager: String?
        @Named("nodeVersion")
        public var nodeVersion: String?
        @Named("outputDirectory")
        public var outputDirectory: String?
        @Named("rootDirectory")
        public var rootDirectory: String?
        @Named("sourceFilesOutsideRootDirectory")
        public var sourceFilesOutsideRootDirectory: Bool?
        @Named("vercelFlags")
        public var vercelFlags: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.ProjectSettings.VercelFlags?

        public init(
            autoExposeSystemEnvs: Bool? = nil,
            buildCommand: String? = nil,
            commandForIgnoringBuildStep: String? = nil,
            createdAt: Double? = nil,
            devCommand: String? = nil,
            directoryListing: Bool? = nil,
            framework: String? = nil,
            gitForkProtection: Bool? = nil,
            installCommand: String? = nil,
            monorepoManager: String? = nil,
            nodeVersion: String? = nil,
            outputDirectory: String? = nil,
            rootDirectory: String? = nil,
            sourceFilesOutsideRootDirectory: Bool? = nil,
            vercelFlags: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.ProjectSettings.VercelFlags? = nil
        ) {
            self.autoExposeSystemEnvs = autoExposeSystemEnvs
            self.buildCommand = buildCommand
            self.commandForIgnoringBuildStep = commandForIgnoringBuildStep
            self.createdAt = createdAt
            self.devCommand = devCommand
            self.directoryListing = directoryListing
            self.framework = framework
            self.gitForkProtection = gitForkProtection
            self.installCommand = installCommand
            self.monorepoManager = monorepoManager
            self.nodeVersion = nodeVersion
            self.outputDirectory = outputDirectory
            self.rootDirectory = rootDirectory
            self.sourceFilesOutsideRootDirectory = sourceFilesOutsideRootDirectory
            self.vercelFlags = vercelFlags
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulesEntrypoint: Hashable, Sendable, JSON.Coded {
        public var files: [String]

        public init(files: [String]) {
            self.files = files
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulesModule: Hashable, Sendable, JSON.Coded {
        public var module: String

        public init(module: String) {
            self.module = module
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        @Named("buildCommand")
        public var buildCommand: String?
        public var buildpack: String?
        public var bundle: Bool?
        @Named("bunVersion")
        public var bunVersion: String?
        public var daemon: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon?
        public var debug: Bool?
        @Named("devCommand")
        public var devCommand: String?
        @Named("excludeFiles")
        public var excludeFiles: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.ExcludeFiles?
        public var framework: String?
        public var functions: [String: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions]?
        public var helpers: Bool?
        public var `import`: [String: String]?
        @Named("includeFiles")
        public var includeFiles: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.IncludeFiles?
        @Named("installCommand")
        public var installCommand: String?
        public var ldsflags: String?
        @Named("maxLambdaSize")
        public var maxLambdaSize: String?
        public var middleware: Bool?
        @Named("middlewareMatcher")
        public var middlewareMatcher: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.MiddlewareMatcher?
        @Named("middlewareRuntime")
        public var middlewareRuntime: String?
        @Named("nodeVersion")
        public var nodeVersion: String?
        @Named("outputDirectory")
        public var outputDirectory: String?
        @Named("projectSettings")
        public var projectSettings: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.ProjectSettings?
        @Named("publishContainerImages")
        public var publishContainerImages: Bool?
        public var rust: String?
        @Named("schedulesEntrypoint")
        public var schedulesEntrypoint: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.SchedulesEntrypoint?
        @Named("schedulesModule")
        public var schedulesModule: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.SchedulesModule?
        @Named("serviceName")
        public var serviceName: String?
        @Named("zeroConfig")
        public var zeroConfig: Bool?

        @inline(never)
        public init(
            buildCommand: String? = nil,
            buildpack: String? = nil,
            bundle: Bool? = nil,
            bunVersion: String? = nil,
            daemon: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Daemon? = nil,
            debug: Bool? = nil,
            devCommand: String? = nil,
            excludeFiles: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.ExcludeFiles? = nil,
            framework: String? = nil,
            functions: [String: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.Functions]? = nil,
            helpers: Bool? = nil,
            import: [String: String]? = nil,
            includeFiles: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.IncludeFiles? = nil,
            installCommand: String? = nil,
            ldsflags: String? = nil,
            maxLambdaSize: String? = nil,
            middleware: Bool? = nil,
            middlewareMatcher: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.MiddlewareMatcher? = nil,
            middlewareRuntime: String? = nil,
            nodeVersion: String? = nil,
            outputDirectory: String? = nil,
            projectSettings: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.ProjectSettings? = nil,
            publishContainerImages: Bool? = nil,
            rust: String? = nil,
            schedulesEntrypoint: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.SchedulesEntrypoint? = nil,
            schedulesModule: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config.SchedulesModule? = nil,
            serviceName: String? = nil,
            zeroConfig: Bool? = nil
        ) {
            self.buildCommand = buildCommand
            self.buildpack = buildpack
            self.bundle = bundle
            self.bunVersion = bunVersion
            self.daemon = daemon
            self.debug = debug
            self.devCommand = devCommand
            self.excludeFiles = excludeFiles
            self.framework = framework
            self.functions = functions
            self.helpers = helpers
            self.`import` = `import`
            self.includeFiles = includeFiles
            self.installCommand = installCommand
            self.ldsflags = ldsflags
            self.maxLambdaSize = maxLambdaSize
            self.middleware = middleware
            self.middlewareMatcher = middlewareMatcher
            self.middlewareRuntime = middlewareRuntime
            self.nodeVersion = nodeVersion
            self.outputDirectory = outputDirectory
            self.projectSettings = projectSettings
            self.publishContainerImages = publishContainerImages
            self.rust = rust
            self.schedulesEntrypoint = schedulesEntrypoint
            self.schedulesModule = schedulesModule
            self.serviceName = serviceName
            self.zeroConfig = zeroConfig
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Affinity.Mode {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Affinity {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case strict
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Architecture {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.QueueV1beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.QueueV1beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV1beta = "queue/v1beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.QueueV2beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.QueueV2beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV2beta = "queue/v2beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.ScheduleV1beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.ScheduleV1beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scheduleV1beta = "schedule/v1beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.QueueV1.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.QueueV1 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV1 = "queue/v1"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("queue/v1beta") {
                    return .queueV1beta(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.QueueV1beta.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("queue/v2beta") {
                    return .queueV2beta(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.QueueV2beta.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("schedule/v1beta") {
                    return .scheduleV1beta(
                        try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.ScheduleV1beta.coder.parse(json: json)
                    )
                }
                if json.isObject && json["type"] == .string("queue/v1") {
                    return .queueV1(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.QueueV1.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queueV1beta(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.QueueV1beta.coder.json(value)
                case .queueV2beta(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.QueueV2beta.coder.json(value)

                case .scheduleV1beta(let value):
                    try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.ScheduleV1beta.coder.json(value)

                case .queueV1(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.QueueV1.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV1beta: Hashable, Sendable, JSON.Coded {
        public var consumer: String
        public var topic: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.QueueV1beta.TypeValue
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Double?
        @Named("maxConcurrency")
        public var maxConcurrency: Double?
        @Named("maxDeliveries")
        public var maxDeliveries: Double?
        @Named("retryAfterSeconds")
        public var retryAfterSeconds: Double?

        public init(consumer: String, topic: String, initialDelaySeconds: Double? = nil, maxConcurrency: Double? = nil, maxDeliveries: Double? = nil, retryAfterSeconds: Double? = nil) {
            self.consumer = consumer
            self.topic = topic
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
            self.type = .queueV1beta
        }

        private init(
            consumer: String,
            topic: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.QueueV1beta.TypeValue,
            initialDelaySeconds: Double?,
            maxConcurrency: Double?,
            maxDeliveries: Double?,
            retryAfterSeconds: Double?
        ) {
            self.consumer = consumer
            self.topic = topic
            self.type = type
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV2beta: Hashable, Sendable, JSON.Coded {
        public var topic: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.QueueV2beta.TypeValue
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Double?
        @Named("maxConcurrency")
        public var maxConcurrency: Double?
        @Named("maxDeliveries")
        public var maxDeliveries: Double?
        @Named("retryAfterSeconds")
        public var retryAfterSeconds: Double?

        public init(topic: String, initialDelaySeconds: Double? = nil, maxConcurrency: Double? = nil, maxDeliveries: Double? = nil, retryAfterSeconds: Double? = nil) {
            self.topic = topic
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
            self.type = .queueV2beta
        }

        private init(
            topic: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.QueueV2beta.TypeValue,
            initialDelaySeconds: Double?,
            maxConcurrency: Double?,
            maxDeliveries: Double?,
            retryAfterSeconds: Double?
        ) {
            self.topic = topic
            self.type = type
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleV1beta: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.ScheduleV1beta.TypeValue

        public init() {
            self.type = .scheduleV1beta
        }

        private init(type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.ScheduleV1beta.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV1: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.QueueV1.TypeValue

        public init() {
            self.type = .queueV1
        }

        private init(type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.QueueV1.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.MaxDuration {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("max")].contains(json) { return .max(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .max(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.QueueV1beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.QueueV1beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV1beta = "queue/v1beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.QueueV2beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.QueueV2beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV2beta = "queue/v2beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.ScheduleV1beta.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.ScheduleV1beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scheduleV1beta = "schedule/v1beta"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.QueueV1.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.QueueV1 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV1 = "queue/v1"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("queue/v1beta") {
                    return .queueV1beta(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.QueueV1beta.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("queue/v2beta") {
                    return .queueV2beta(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.QueueV2beta.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("schedule/v1beta") {
                    return .scheduleV1beta(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.ScheduleV1beta.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("queue/v1") {
                    return .queueV1(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.QueueV1.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queueV1beta(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.QueueV1beta.coder.json(value)
                case .queueV2beta(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.QueueV2beta.coder.json(value)
                case .scheduleV1beta(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.ScheduleV1beta.coder.json(value)
                case .queueV1(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.QueueV1.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV1beta: Hashable, Sendable, JSON.Coded {
        public var consumer: String
        public var topic: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.QueueV1beta.TypeValue
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Double?
        @Named("maxConcurrency")
        public var maxConcurrency: Double?
        @Named("maxDeliveries")
        public var maxDeliveries: Double?
        @Named("retryAfterSeconds")
        public var retryAfterSeconds: Double?

        public init(consumer: String, topic: String, initialDelaySeconds: Double? = nil, maxConcurrency: Double? = nil, maxDeliveries: Double? = nil, retryAfterSeconds: Double? = nil) {
            self.consumer = consumer
            self.topic = topic
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
            self.type = .queueV1beta
        }

        private init(
            consumer: String,
            topic: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.QueueV1beta.TypeValue,
            initialDelaySeconds: Double?,
            maxConcurrency: Double?,
            maxDeliveries: Double?,
            retryAfterSeconds: Double?
        ) {
            self.consumer = consumer
            self.topic = topic
            self.type = type
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV2beta: Hashable, Sendable, JSON.Coded {
        public var topic: String
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.QueueV2beta.TypeValue
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Double?
        @Named("maxConcurrency")
        public var maxConcurrency: Double?
        @Named("maxDeliveries")
        public var maxDeliveries: Double?
        @Named("retryAfterSeconds")
        public var retryAfterSeconds: Double?

        public init(topic: String, initialDelaySeconds: Double? = nil, maxConcurrency: Double? = nil, maxDeliveries: Double? = nil, retryAfterSeconds: Double? = nil) {
            self.topic = topic
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
            self.type = .queueV2beta
        }

        private init(
            topic: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.QueueV2beta.TypeValue,
            initialDelaySeconds: Double?,
            maxConcurrency: Double?,
            maxDeliveries: Double?,
            retryAfterSeconds: Double?
        ) {
            self.topic = topic
            self.type = type
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleV1beta: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.ScheduleV1beta.TypeValue

        public init() {
            self.type = .scheduleV1beta
        }

        private init(type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.ScheduleV1beta.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV1: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.QueueV1.TypeValue

        public init() {
            self.type = .queueV1
        }

        private init(type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.QueueV1.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Affinity: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Affinity.Mode

        public init() {
            self.mode = .strict
        }

        private init(mode: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Affinity.Mode) {
            self.mode = mode
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arm64
        case x8664
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions {
    public enum ExperimentalTriggers: Hashable, Sendable, JSON.Coded {
        indirect case queueV1beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.QueueV1beta)
        indirect case queueV2beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.QueueV2beta)
        indirect case scheduleV1beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.ScheduleV1beta)
        indirect case queueV1(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers.QueueV1)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions {
    public enum MaxDuration: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case max(String)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions {
    public enum Triggers: Hashable, Sendable, JSON.Coded {
        indirect case queueV1beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.QueueV1beta)
        indirect case queueV2beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.QueueV2beta)
        indirect case scheduleV1beta(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.ScheduleV1beta)
        indirect case queueV1(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers.QueueV1)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Host.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Host.Value.Object.Eq {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Host.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Host.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Host.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Host.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Host.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Host.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Host.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Host {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Host.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Key.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "header": .header
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .header: "header"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Key.Value.Object.Eq {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Key.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Key.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Key.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Key.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Key.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Key.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Key.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Key {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case header
        case query
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Key {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Key.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("host") {
                    return .host(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Host.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["key", "type"]) {
                    return .key(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Key.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .host(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Host.coder.json(value)
                case .key(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Key.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Host.TypeValue
        public var value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Host.Value

        public init(value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Host.Value) {
            self.value = value
            self.type = .host
        }

        private init(
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Host.TypeValue,
            value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Host.Value
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Key.TypeValue
        public var value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Key.Value?

        public init(
            key: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Key.TypeValue,
            value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Key.Value? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Host.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Host.Value.Object.Eq {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Host.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Host.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject {
                    return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Host.Value.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Host.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Host.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Host.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Host.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Host {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Host.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Key.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "header": .header
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .header: "header"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Key.Value.Object.Eq {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Key.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Key.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Key.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Key.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Key.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Key.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Key.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Key {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case header
        case query
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Key {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Key.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("host") {
                    return .host(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Host.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["key", "type"]) {
                    return .key(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Key.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .host(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Host.coder.json(value)
                case .key(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Key.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Host.TypeValue
        public var value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Host.Value

        public init(value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Host.Value) {
            self.value = value
            self.type = .host
        }

        private init(
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Host.TypeValue,
            value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Host.Value
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Key.TypeValue
        public var value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Key.Value?

        public init(
            key: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Key.TypeValue,
            value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Key.Value? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers {
    public enum Has: Hashable, Sendable, JSON.Coded {
        indirect case host(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Host)
        indirect case key(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has.Key)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeadersValue: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String

        public init(key: String, value: String) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers {
    public enum Missing: Hashable, Sendable, JSON.Coded {
        indirect case host(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Host)
        indirect case key(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing.Key)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Proxy.Matcher {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Proxy {
    public enum Matcher: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Host.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Host.Value.Object.Eq {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Host.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Host.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Host.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Host.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Host.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Host.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Host.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Host {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Host.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Key.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "header": .header
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .header: "header"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Key.Value.Object.Eq {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Key.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Key.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Key.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Key.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Key.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Key.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Key.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Key {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case header
        case query
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Key {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Key.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("host") {
                    return .host(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Host.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["key", "type"]) {
                    return .key(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Key.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .host(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Host.coder.json(value)
                case .key(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Key.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Host.TypeValue
        public var value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Host.Value

        public init(value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Host.Value) {
            self.value = value
            self.type = .host
        }

        private init(
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Host.TypeValue,
            value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Host.Value
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Key.TypeValue
        public var value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Key.Value?

        public init(
            key: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Key.TypeValue,
            value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Key.Value? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Host.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Host.Value.Object.Eq {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Host.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Host.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject {
                    return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Host.Value.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Host.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Host.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Host.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Host.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Host {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Host.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Key.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "header": .header
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .header: "header"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Key.Value.Object.Eq {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Key.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Key.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject {
                    return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Key.Value.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Key.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Key.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Key.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Key.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Key {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case header
        case query
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Key {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Key.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("host") {
                    return .host(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Host.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["key", "type"]) {
                    return .key(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Key.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .host(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Host.coder.json(value)
                case .key(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Key.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Host.TypeValue
        public var value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Host.Value

        public init(value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Host.Value) {
            self.value = value
            self.type = .host
        }

        private init(
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Host.TypeValue,
            value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Host.Value
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Key.TypeValue
        public var value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Key.Value?

        public init(
            key: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Key.TypeValue,
            value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Key.Value? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects {
    public enum Has: Hashable, Sendable, JSON.Coded {
        indirect case host(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Host)
        indirect case key(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has.Key)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects {
    public enum Missing: Hashable, Sendable, JSON.Coded {
        indirect case host(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Host)
        indirect case key(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing.Key)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Destination {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["service"]) {
                    return .service(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Destination.Service.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .service(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Destination.Service.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Destination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Service: Hashable, Sendable, JSON.Coded {
        public var service: String
        public var path: String?
        public var type: String?

        public init(service: String, path: String? = nil, type: String? = nil) {
            self.service = service
            self.path = path
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Host.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Host.Value.Object.Eq {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Host.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Host.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Host.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Host.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Host.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Host.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Host.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Host {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Host.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Key.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "header": .header
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .header: "header"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Key.Value.Object.Eq {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Key.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Key.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Key.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Key.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Key.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Key.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Key.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Key {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case header
        case query
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Key {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Key.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("host") {
                    return .host(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Host.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["key", "type"]) {
                    return .key(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Key.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .host(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Host.coder.json(value)
                case .key(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Key.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Host.TypeValue
        public var value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Host.Value

        public init(value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Host.Value) {
            self.value = value
            self.type = .host
        }

        private init(
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Host.TypeValue,
            value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Host.Value
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Key.TypeValue
        public var value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Key.Value?

        public init(
            key: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Key.TypeValue,
            value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Key.Value? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Host.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Host.Value.Object.Eq {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Host.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Host.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject {
                    return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Host.Value.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Host.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Host.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Host.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Host.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Host {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Host.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Key.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "header": .header
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .header: "header"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Key.Value.Object.Eq {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Key.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Key.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject {
                    return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Key.Value.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Key.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Key.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Key.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Key.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Key {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case header
        case query
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Key {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Key.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("host") {
                    return .host(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Host.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["key", "type"]) {
                    return .key(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Key.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .host(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Host.coder.json(value)
                case .key(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Key.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Host.TypeValue
        public var value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Host.Value

        public init(value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Host.Value) {
            self.value = value
            self.type = .host
        }

        private init(
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Host.TypeValue,
            value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Host.Value
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Key.TypeValue
        public var value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Key.Value?

        public init(
            key: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Key.TypeValue,
            value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Key.Value? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Transforms.Op {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Transforms.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Transforms {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case set
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Transforms {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requestPath = "request.path"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites {
    public enum Destination: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case service(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Destination.Service)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites {
    public enum Has: Hashable, Sendable, JSON.Coded {
        indirect case host(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Host)
        indirect case key(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has.Key)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites {
    public enum Missing: Hashable, Sendable, JSON.Coded {
        indirect case host(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Host)
        indirect case key(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing.Key)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transforms: Hashable, Sendable, JSON.Coded {
        public var args: String
        public let op: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Transforms.Op
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Transforms.TypeValue
        public var env: [String]?
        public var fallback: Bool?

        public init(args: String, env: [String]? = nil, fallback: Bool? = nil) {
            self.args = args
            self.env = env
            self.fallback = fallback
            self.op = .set
            self.type = .requestPath
        }

        private init(
            args: String,
            op: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Transforms.Op,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Transforms.TypeValue,
            env: [String]?,
            fallback: Bool?
        ) {
            self.args = args
            self.op = op
            self.type = type
            self.env = env
            self.fallback = fallback
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Destination {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["service"]) {
                    return .service(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Destination.Service.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .service(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Destination.Service.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Destination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Service: Hashable, Sendable, JSON.Coded {
        public var service: String
        public var path: String?
        public var type: String?

        public init(service: String, path: String? = nil, type: String? = nil) {
            self.service = service
            self.path = path
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Host.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Host.Value.Object.Eq {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Host.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Host.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject {
                    return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Host.Value.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Host.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Host.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Host.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Host.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Host {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Host.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Key.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "header": .header
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .header: "header"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Key.Value.Object.Eq {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Key.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Key.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject {
                    return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Key.Value.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Key.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Key.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Key.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Key.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Key {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case header
        case query
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Key {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Key.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("host") {
                    return .host(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Host.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["key", "type"]) {
                    return .key(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Key.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .host(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Host.coder.json(value)
                case .key(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Key.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Host.TypeValue
        public var value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Host.Value

        public init(value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Host.Value) {
            self.value = value
            self.type = .host
        }

        private init(
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Host.TypeValue,
            value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Host.Value
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Key.TypeValue
        public var value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Key.Value?

        public init(
            key: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Key.TypeValue,
            value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Key.Value? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Host.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Host.Value.Object.Eq {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Host.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Host.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject {
                    return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Host.Value.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Host.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Host.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Host.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Host.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Host {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Host.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Key.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "header": .header
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .header: "header"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Key.Value.Object.Eq {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Key.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Key.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject {
                    return .object(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Key.Value.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Key.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Key.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Key.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Key.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Key {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case header
        case query
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Key {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Key.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("host") {
                    return .host(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Host.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["key", "type"]) {
                    return .key(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Key.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .host(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Host.coder.json(value)
                case .key(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Key.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Host.TypeValue
        public var value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Host.Value

        public init(value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Host.Value) {
            self.value = value
            self.type = .host
        }

        private init(
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Host.TypeValue,
            value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Host.Value
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Key.TypeValue
        public var value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Key.Value?

        public init(
            key: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Key.TypeValue,
            value: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Key.Value? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.Args {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "append": .append
            case "delete": .delete
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .append: "append"
        case .delete: "delete"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.TargetValue.Key.Object.Eq {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.TargetValue.Key.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.TargetValue.Key {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject {
                    return .object(
                        try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.TargetValue.Key.Object.coder.parse(json: json)
                    )
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)

                case .object(let value):
                    try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.TargetValue.Key.Object.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.TargetValue.Key {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.TargetValue.Key.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var suf: String?

        public init(
            eq: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.TargetValue.Key.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.suf = suf
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.TargetValue {
    public enum Key: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.TargetValue.Key.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "request.headers": .requestHeaders
            case "request.query": .requestQuery
            case "response.headers": .responseHeaders
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requestHeaders: "request.headers"
        case .requestQuery: "request.query"
        case .responseHeaders: "response.headers"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target {
    public enum Args: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case append
        case delete
        case set
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetValue: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.TargetValue.Key

        public init(key: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.TargetValue.Key) {
            self.key = key
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requestHeaders
        case requestQuery
        case responseHeaders
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Set.Op {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Set.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Set {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case set
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Set {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requestPath = "request.path"
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["op"] == .string("set") && json["type"] == .string("request.path") {
                    return .set(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Set.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["op", "target", "type"]) {
                    return .target(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .target(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.coder.json(value)
                case .set(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Set.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.Op
        public var target: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.TargetValue
        public var type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.TypeValue
        public var args: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.Args?
        public var env: [String]?

        public init(
            op: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.Op,
            target: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.TargetValue,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.TypeValue,
            args: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target.Args? = nil,
            env: [String]? = nil
        ) {
            self.op = op
            self.target = target
            self.type = type
            self.args = args
            self.env = env
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var args: String
        public let op: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Set.Op
        public let type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Set.TypeValue
        public var env: [String]?
        public var fallback: Bool?

        public init(args: String, env: [String]? = nil, fallback: Bool? = nil) {
            self.args = args
            self.env = env
            self.fallback = fallback
            self.op = .set
            self.type = .requestPath
        }

        private init(
            args: String,
            op: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Set.Op,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Set.TypeValue,
            env: [String]?,
            fallback: Bool?
        ) {
            self.args = args
            self.op = op
            self.type = type
            self.env = env
            self.fallback = fallback
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive {
    public enum Destination: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case service(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Destination.Service)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive {
    public enum Has: Hashable, Sendable, JSON.Coded {
        indirect case host(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Host)
        indirect case key(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has.Key)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Locale: Hashable, Sendable, JSON.Coded {
        public var cookie: String?
        public var redirect: [String: String]?

        public init(cookie: String? = nil, redirect: [String: String]? = nil) {
            self.cookie = cookie
            self.redirect = redirect
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive {
    public enum Missing: Hashable, Sendable, JSON.Coded {
        indirect case host(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Host)
        indirect case key(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing.Key)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Mitigate.Action

        public init(action: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Mitigate.Action) {
            self.action = action
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive {
    public enum Transforms: Hashable, Sendable, JSON.Coded {
        indirect case target(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Target)
        indirect case set(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms.Set)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.Handle.HandleValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "filesystem": .filesystem
            case "hit": .hit
            case "miss": .miss
            case "resource": .resource
            case "rewrite": .rewrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .filesystem: "filesystem"
        case .hit: "hit"
        case .miss: "miss"
        case .resource: "resource"
        case .rewrite: "rewrite"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.Handle {
    public enum HandleValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case filesystem
        case hit
        case miss
        case resource
        case rewrite
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["src"]) {
                    return .caseSensitive(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["handle"]) {
                    return .handle(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.Handle.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .caseSensitive(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.coder.json(value)
                case .handle(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.Handle.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseSensitive: Hashable, Sendable, JSON.Coded {
        public var src: String
        @Named("caseSensitive")
        public var caseSensitive: Bool?
        public var check: Bool?
        public var `continue`: Bool?
        public var dest: String?
        public var destination: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Destination?
        public var env: [String]?
        public var has: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has]?
        public var headers: [String: String]?
        public var important: Bool?
        public var locale: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Locale?
        public var methods: [String]?
        public var middleware: Double?
        @Named("middlewarePath")
        public var middlewarePath: String?
        @Named("middlewareRawSrc")
        public var middlewareRawSrc: [String]?
        public var missing: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing]?
        public var mitigate: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Mitigate?
        public var override: Bool?
        @Named("respectOriginCacheControl")
        public var respectOriginCacheControl: Bool?
        public var source: String?
        public var status: Double?
        @Named("statusCode")
        public var statusCode: Double?
        public var transforms: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms]?

        public init(
            src: String,
            caseSensitive: Bool? = nil,
            check: Bool? = nil,
            continue: Bool? = nil,
            dest: String? = nil,
            destination: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Destination? = nil,
            env: [String]? = nil,
            has: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Has]? = nil,
            headers: [String: String]? = nil,
            important: Bool? = nil,
            locale: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Locale? = nil,
            methods: [String]? = nil,
            middleware: Double? = nil,
            middlewarePath: String? = nil,
            middlewareRawSrc: [String]? = nil,
            missing: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Missing]? = nil,
            mitigate: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Mitigate? = nil,
            override: Bool? = nil,
            respectOriginCacheControl: Bool? = nil,
            source: String? = nil,
            status: Double? = nil,
            statusCode: Double? = nil,
            transforms: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive.Transforms]? = nil
        ) {
            self.src = src
            self.caseSensitive = caseSensitive
            self.check = check
            self.`continue` = `continue`
            self.dest = dest
            self.destination = destination
            self.env = env
            self.has = has
            self.headers = headers
            self.important = important
            self.locale = locale
            self.methods = methods
            self.middleware = middleware
            self.middlewarePath = middlewarePath
            self.middlewareRawSrc = middlewareRawSrc
            self.missing = missing
            self.mitigate = mitigate
            self.override = override
            self.respectOriginCacheControl = respectOriginCacheControl
            self.source = source
            self.status = status
            self.statusCode = statusCode
            self.transforms = transforms
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Handle: Hashable, Sendable, JSON.Coded {
        public var handle: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.Handle.HandleValue
        public var dest: String?
        public var src: String?
        public var status: Double?

        public init(
            handle: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.Handle.HandleValue,
            dest: String? = nil,
            src: String? = nil,
            status: Double? = nil
        ) {
            self.handle = handle
            self.dest = dest
            self.src = src
            self.status = status
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Schema {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bindings: Hashable, Sendable, JSON.Coded {
        public var env: String
        public let format: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Bindings.Format
        public var service: String
        public var type: String?

        public init(env: String, service: String, type: String? = nil) {
            self.env = env
            self.service = service
            self.type = type
            self.format = .url
        }

        private init(env: String, format: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Bindings.Format, service: String, type: String?) {
            self.env = env
            self.format = format
            self.service = service
            self.type = type
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Builder: Hashable, Sendable, JSON.Coded {
        public var use: String
        public var config: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config?
        public var src: String?

        @inline(never)
        public init(use: String, config: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder.Config? = nil, src: String? = nil) {
            self.use = use
            self.config = config
            self.src = src
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Functions: Hashable, Sendable, JSON.Coded {
        public var affinity: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Affinity?
        public var architecture: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Architecture?
        @Named("excludeFiles")
        public var excludeFiles: String?
        @Named("experimentalTriggers")
        public var experimentalTriggers: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers]?
        @Named("functionFailoverRegions")
        public var functionFailoverRegions: [String]?
        @Named("includeFiles")
        public var includeFiles: String?
        @Named("installCommand")
        public var installCommand: String?
        @Named("maxConcurrency")
        public var maxConcurrency: Double?
        @Named("maxDuration")
        public var maxDuration: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.MaxDuration?
        public var memory: Double?
        public var perimeter: String?
        public var regions: [String]?
        public var runtime: String?
        @Named("supportsCancellation")
        public var supportsCancellation: Bool?
        public var triggers: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers]?

        public init(
            affinity: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Affinity? = nil,
            architecture: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Architecture? = nil,
            excludeFiles: String? = nil,
            experimentalTriggers: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.ExperimentalTriggers]? = nil,
            functionFailoverRegions: [String]? = nil,
            includeFiles: String? = nil,
            installCommand: String? = nil,
            maxConcurrency: Double? = nil,
            maxDuration: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.MaxDuration? = nil,
            memory: Double? = nil,
            perimeter: String? = nil,
            regions: [String]? = nil,
            runtime: String? = nil,
            supportsCancellation: Bool? = nil,
            triggers: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions.Triggers]? = nil
        ) {
            self.affinity = affinity
            self.architecture = architecture
            self.excludeFiles = excludeFiles
            self.experimentalTriggers = experimentalTriggers
            self.functionFailoverRegions = functionFailoverRegions
            self.includeFiles = includeFiles
            self.installCommand = installCommand
            self.maxConcurrency = maxConcurrency
            self.maxDuration = maxDuration
            self.memory = memory
            self.perimeter = perimeter
            self.regions = regions
            self.runtime = runtime
            self.supportsCancellation = supportsCancellation
            self.triggers = triggers
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var headers: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.HeadersValue]
        public var source: String
        public var has: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has]?
        public var missing: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing]?

        public init(
            headers: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.HeadersValue],
            source: String,
            has: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Has]? = nil,
            missing: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers.Missing]? = nil
        ) {
            self.headers = headers
            self.source = source
            self.has = has
            self.missing = missing
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Proxy: Hashable, Sendable, JSON.Coded {
        public var entrypoint: String
        public var matcher: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Proxy.Matcher?

        public init(entrypoint: String, matcher: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Proxy.Matcher? = nil) {
            self.entrypoint = entrypoint
            self.matcher = matcher
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Redirects: Hashable, Sendable, JSON.Coded {
        public var destination: String
        public var source: String
        public var env: [String]?
        public var has: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has]?
        public var missing: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing]?
        public var permanent: Bool?
        @Named("statusCode")
        public var statusCode: Double?

        public init(
            destination: String,
            source: String,
            env: [String]? = nil,
            has: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Has]? = nil,
            missing: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects.Missing]? = nil,
            permanent: Bool? = nil,
            statusCode: Double? = nil
        ) {
            self.destination = destination
            self.source = source
            self.env = env
            self.has = has
            self.missing = missing
            self.permanent = permanent
            self.statusCode = statusCode
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rewrites: Hashable, Sendable, JSON.Coded {
        public var destination: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Destination
        public var source: String
        public var env: [String]?
        public var has: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has]?
        public var missing: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing]?
        @Named("respectOriginCacheControl")
        public var respectOriginCacheControl: Bool?
        @Named("statusCode")
        public var statusCode: Double?
        public var transforms: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Transforms]?

        public init(
            destination: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Destination,
            source: String,
            env: [String]? = nil,
            has: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Has]? = nil,
            missing: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Missing]? = nil,
            respectOriginCacheControl: Bool? = nil,
            statusCode: Double? = nil,
            transforms: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites.Transforms]? = nil
        ) {
            self.destination = destination
            self.source = source
            self.env = env
            self.has = has
            self.missing = missing
            self.respectOriginCacheControl = respectOriginCacheControl
            self.statusCode = statusCode
            self.transforms = transforms
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2 {
    public enum Routes: Hashable, Sendable, JSON.Coded {
        indirect case caseSensitive(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.CaseSensitive)
        indirect case handle(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes.Handle)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2 {
    public enum Schema: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experimentalServicesV2
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["schema"] == .string("experimentalServices") {
                    return .experimentalServices(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.coder.parse(json: json))
                }
                if json.isObject && json["schema"] == .string("experimentalServicesV2") {
                    return .experimentalServicesV2(try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .experimentalServices(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.coder.json(value)
                case .experimentalServicesV2(let value): try VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentalServices: Hashable, Sendable, JSON.Coded {
        public var builder: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder
        public var name: String
        public let schema: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Schema
        public var type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.TypeValue
        public var workspace: String
        @Named("buildCommand")
        public var buildCommand: String?
        public var entrypoint: String?
        public var env: [String: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Env]?
        public var framework: String?
        public var group: String?
        @Named("handlerFunction")
        public var handlerFunction: String?
        @Named("installCommand")
        public var installCommand: String?
        @Named("preDeployCommand")
        public var preDeployCommand: String?
        @Named("routePrefix")
        public var routePrefix: String?
        @Named("routePrefixSource")
        public var routePrefixSource: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.RoutePrefixSource?
        public var runtime: String?
        public var schedule: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Schedule?
        public var subdomain: String?
        public var topics: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Topics?
        public var trigger: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Trigger?

        @inline(never)
        public init(
            builder: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder,
            name: String,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.TypeValue,
            workspace: String,
            buildCommand: String? = nil,
            entrypoint: String? = nil,
            env: [String: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Env]? = nil,
            framework: String? = nil,
            group: String? = nil,
            handlerFunction: String? = nil,
            installCommand: String? = nil,
            preDeployCommand: String? = nil,
            routePrefix: String? = nil,
            routePrefixSource: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.RoutePrefixSource? = nil,
            runtime: String? = nil,
            schedule: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Schedule? = nil,
            subdomain: String? = nil,
            topics: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Topics? = nil,
            trigger: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Trigger? = nil
        ) {
            self.builder = builder
            self.name = name
            self.type = type
            self.workspace = workspace
            self.buildCommand = buildCommand
            self.entrypoint = entrypoint
            self.env = env
            self.framework = framework
            self.group = group
            self.handlerFunction = handlerFunction
            self.installCommand = installCommand
            self.preDeployCommand = preDeployCommand
            self.routePrefix = routePrefix
            self.routePrefixSource = routePrefixSource
            self.runtime = runtime
            self.schedule = schedule
            self.subdomain = subdomain
            self.topics = topics
            self.trigger = trigger
            self.schema = .experimentalServices
        }

        private init(
            builder: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Builder,
            name: String,
            schema: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Schema,
            type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.TypeValue,
            workspace: String,
            buildCommand: String?,
            entrypoint: String?,
            env: [String: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Env]?,
            framework: String?,
            group: String?,
            handlerFunction: String?,
            installCommand: String?,
            preDeployCommand: String?,
            routePrefix: String?,
            routePrefixSource: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.RoutePrefixSource?,
            runtime: String?,
            schedule: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Schedule?,
            subdomain: String?,
            topics: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Topics?,
            trigger: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices.Trigger?
        ) {
            self.builder = builder
            self.name = name
            self.schema = schema
            self.type = type
            self.workspace = workspace
            self.buildCommand = buildCommand
            self.entrypoint = entrypoint
            self.env = env
            self.framework = framework
            self.group = group
            self.handlerFunction = handlerFunction
            self.installCommand = installCommand
            self.preDeployCommand = preDeployCommand
            self.routePrefix = routePrefix
            self.routePrefixSource = routePrefixSource
            self.runtime = runtime
            self.schedule = schedule
            self.subdomain = subdomain
            self.topics = topics
            self.trigger = trigger
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentalServicesV2: Hashable, Sendable, JSON.Coded {
        public var builder: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder
        public var name: String
        public var root: String
        public let schema: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Schema
        public var bindings: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Bindings]?
        @Named("buildCommand")
        public var buildCommand: String?
        @Named("cleanUrls")
        public var cleanUrls: Bool?
        public var command: [String]?
        @Named("devCommand")
        public var devCommand: String?
        public var entrypoint: String?
        public var framework: String?
        public var functions: [String: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions]?
        public var headers: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers]?
        @Named("ignoreCommand")
        public var ignoreCommand: String?
        public var image: String?
        @Named("installCommand")
        public var installCommand: String?
        @Named("outputDirectory")
        public var outputDirectory: String?
        public var proxy: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Proxy?
        public var redirects: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects]?
        public var rewrites: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites]?
        public var routes: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes]?
        public var runtime: String?
        @Named("trailingSlash")
        public var trailingSlash: Bool?

        @inline(never)
        public init(
            builder: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder,
            name: String,
            root: String,
            bindings: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Bindings]? = nil,
            buildCommand: String? = nil,
            cleanUrls: Bool? = nil,
            command: [String]? = nil,
            devCommand: String? = nil,
            entrypoint: String? = nil,
            framework: String? = nil,
            functions: [String: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions]? = nil,
            headers: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers]? = nil,
            ignoreCommand: String? = nil,
            image: String? = nil,
            installCommand: String? = nil,
            outputDirectory: String? = nil,
            proxy: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Proxy? = nil,
            redirects: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects]? = nil,
            rewrites: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites]? = nil,
            routes: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes]? = nil,
            runtime: String? = nil,
            trailingSlash: Bool? = nil
        ) {
            self.builder = builder
            self.name = name
            self.root = root
            self.bindings = bindings
            self.buildCommand = buildCommand
            self.cleanUrls = cleanUrls
            self.command = command
            self.devCommand = devCommand
            self.entrypoint = entrypoint
            self.framework = framework
            self.functions = functions
            self.headers = headers
            self.ignoreCommand = ignoreCommand
            self.image = image
            self.installCommand = installCommand
            self.outputDirectory = outputDirectory
            self.proxy = proxy
            self.redirects = redirects
            self.rewrites = rewrites
            self.routes = routes
            self.runtime = runtime
            self.trailingSlash = trailingSlash
            self.schema = .experimentalServicesV2
        }

        private init(
            builder: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Builder,
            name: String,
            root: String,
            schema: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Schema,
            bindings: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Bindings]?,
            buildCommand: String?,
            cleanUrls: Bool?,
            command: [String]?,
            devCommand: String?,
            entrypoint: String?,
            framework: String?,
            functions: [String: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Functions]?,
            headers: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Headers]?,
            ignoreCommand: String?,
            image: String?,
            installCommand: String?,
            outputDirectory: String?,
            proxy: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Proxy?,
            redirects: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Redirects]?,
            rewrites: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Rewrites]?,
            routes: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2.Routes]?,
            runtime: String?,
            trailingSlash: Bool?
        ) {
            self.builder = builder
            self.name = name
            self.root = root
            self.schema = schema
            self.bindings = bindings
            self.buildCommand = buildCommand
            self.cleanUrls = cleanUrls
            self.command = command
            self.devCommand = devCommand
            self.entrypoint = entrypoint
            self.framework = framework
            self.functions = functions
            self.headers = headers
            self.ignoreCommand = ignoreCommand
            self.image = image
            self.installCommand = installCommand
            self.outputDirectory = outputDirectory
            self.proxy = proxy
            self.redirects = redirects
            self.rewrites = rewrites
            self.routes = routes
            self.runtime = runtime
            self.trailingSlash = trailingSlash
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Source {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Status {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.Target {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    public enum AliasAssignedAt: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AliasWarning: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var action: String?
        public var link: String?

        public init(code: String, message: String, action: String? = nil, link: String? = nil) {
            self.code = code
            self.message = message
            self.action = action
            self.link = link
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    public enum Atproto: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto.Object)
        indirect case subscription(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Atproto.Subscription)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attribution: Hashable, Sendable, JSON.Coded {
        @Named("commitMeta")
        public var commitMeta: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Attribution.CommitMeta?
        @Named("gitUser")
        public var gitUser: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Attribution.GitUser?
        @Named("vercelUser")
        public var vercelUser: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Attribution.VercelUser?

        public init(
            commitMeta: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Attribution.CommitMeta? = nil,
            gitUser: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Attribution.GitUser? = nil,
            vercelUser: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Attribution.VercelUser? = nil
        ) {
            self.commitMeta = commitMeta
            self.gitUser = gitUser
            self.vercelUser = vercelUser
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Build: Hashable, Sendable, JSON.Coded {
        public var env: [String]

        public init(env: [String]) {
            self.env = env
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Builds: Hashable, Sendable, JSON.Coded {
        public var use: String
        public var config: JSON?
        public var src: String?

        public init(use: String, config: JSON? = nil, src: String? = nil) {
            self.use = use
            self.config = config
            self.src = src
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Checks: Hashable, Sendable, JSON.Coded {
        @Named("deployment-alias")
        public var deploymentAlias: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Checks.DeploymentAlias

        public init(deploymentAlias: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Checks.DeploymentAlias) {
            self.deploymentAlias = deploymentAlias
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    public enum ChecksConclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case skipped
        case succeeded
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    public enum ChecksState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case registered
        case running
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        @Named("functionMemoryType")
        public var functionMemoryType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.FunctionMemoryType
        @Named("functionType")
        public var functionType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.FunctionType
        @Named("functionTimeout")
        public var functionTimeout: Double?
        @Named("isUsingActiveCPU")
        public var isUsingActiveCpu: Bool?
        @Named("resourceConfig")
        public var resourceConfig: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.ResourceConfig?
        @Named("secureComputeFallbackRegion")
        public var secureComputeFallbackRegion: String?
        @Named("secureComputePrimaryRegion")
        public var secureComputePrimaryRegion: String?
        public var version: Double?

        public init(
            functionMemoryType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.FunctionMemoryType,
            functionType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.FunctionType,
            functionTimeout: Double? = nil,
            isUsingActiveCpu: Bool? = nil,
            resourceConfig: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Config.ResourceConfig? = nil,
            secureComputeFallbackRegion: String? = nil,
            secureComputePrimaryRegion: String? = nil,
            version: Double? = nil
        ) {
            self.functionMemoryType = functionMemoryType
            self.functionType = functionType
            self.functionTimeout = functionTimeout
            self.isUsingActiveCpu = isUsingActiveCpu
            self.resourceConfig = resourceConfig
            self.secureComputeFallbackRegion = secureComputeFallbackRegion
            self.secureComputePrimaryRegion = secureComputePrimaryRegion
            self.version = version
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var uid: String
        public var avatar: String?
        public var name: String?
        public var type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Creator.TypeValue?
        public var username: String?

        public init(uid: String, avatar: String? = nil, name: String? = nil, type: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Creator.TypeValue? = nil, username: String? = nil) {
            self.uid = uid
            self.avatar = avatar
            self.name = name
            self.type = type
            self.username = username
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Crons: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var schedule: String

        public init(path: String, schedule: String) {
            self.path = path
            self.schedule = schedule
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    public enum CustomEnvironment: Hashable, Sendable, JSON.Coded {
        indirect case createdAt(VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment.CreatedAt)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.CustomEnvironment.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Duration: Hashable, Sendable, JSON.Coded {
        @Named("endTime")
        public var endTime: Double?
        @Named("endTimeCapped")
        public var endTimeCapped: Double?
        @Named("startTime")
        public var startTime: Double?
        @Named("timeForBilling")
        public var timeForBilling: Double?
        @Named("timeToContainerExit")
        public var timeToContainerExit: Double?
        @Named("timeToContainerExitCapped")
        public var timeToContainerExitCapped: Double?
        @Named("timeToReady")
        public var timeToReady: Double?

        public init(
            endTime: Double? = nil,
            endTimeCapped: Double? = nil,
            startTime: Double? = nil,
            timeForBilling: Double? = nil,
            timeToContainerExit: Double? = nil,
            timeToContainerExitCapped: Double? = nil,
            timeToReady: Double? = nil
        ) {
            self.endTime = endTime
            self.endTimeCapped = endTimeCapped
            self.startTime = startTime
            self.timeForBilling = timeForBilling
            self.timeToContainerExit = timeToContainerExit
            self.timeToContainerExitCapped = timeToContainerExitCapped
            self.timeToReady = timeToReady
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    public enum Flags: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Flags.Object)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Functions: Hashable, Sendable, JSON.Coded {
        public var affinity: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Affinity?
        public var architecture: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Architecture?
        @Named("excludeFiles")
        public var excludeFiles: String?
        @Named("functionFailoverRegions")
        public var functionFailoverRegions: [String]?
        @Named("includeFiles")
        public var includeFiles: String?
        @Named("installCommand")
        public var installCommand: String?
        @Named("maxConcurrency")
        public var maxConcurrency: Double?
        @Named("maxDuration")
        public var maxDuration: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.MaxDuration?
        public var memory: Double?
        public var perimeter: String?
        public var regions: [String]?
        public var runtime: String?
        @Named("supportsCancellation")
        public var supportsCancellation: Bool?
        @Named("experimentalTriggers")
        public var experimentalTriggers: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers]?
        public var triggers: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers]?

        public init(
            affinity: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Affinity? = nil,
            architecture: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Architecture? = nil,
            excludeFiles: String? = nil,
            functionFailoverRegions: [String]? = nil,
            includeFiles: String? = nil,
            installCommand: String? = nil,
            maxConcurrency: Double? = nil,
            maxDuration: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.MaxDuration? = nil,
            memory: Double? = nil,
            perimeter: String? = nil,
            regions: [String]? = nil,
            runtime: String? = nil,
            supportsCancellation: Bool? = nil,
            experimentalTriggers: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.ExperimentalTriggers]? = nil,
            triggers: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Functions.Triggers]? = nil
        ) {
            self.affinity = affinity
            self.architecture = architecture
            self.excludeFiles = excludeFiles
            self.functionFailoverRegions = functionFailoverRegions
            self.includeFiles = includeFiles
            self.installCommand = installCommand
            self.maxConcurrency = maxConcurrency
            self.maxDuration = maxDuration
            self.memory = memory
            self.perimeter = perimeter
            self.regions = regions
            self.runtime = runtime
            self.supportsCancellation = supportsCancellation
            self.experimentalTriggers = experimentalTriggers
            self.triggers = triggers
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    public enum GitRepo: Hashable, Sendable, JSON.Coded {
        indirect case gitlab(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Gitlab)
        indirect case github(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Github)
        indirect case bitbucket(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Bitbucket)
        indirect case vercel(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.VercelValue)
        indirect case cursorOrigin(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.CursorOrigin)
        indirect case entire(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitRepo.Entire)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    public enum GitSource: Hashable, Sendable, JSON.Coded {
        indirect case github(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github)
        indirect case github2(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github2)
        indirect case githubCustomHost(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost)
        indirect case githubCustomHost2(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost2)
        indirect case githubLimited(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited)
        indirect case githubLimited2(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited2)
        indirect case gitlab(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Gitlab)
        indirect case bitbucket(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Bitbucket)
        indirect case bitbucket2(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Bitbucket2)
        indirect case vercel(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.VercelValue)
        indirect case cursorOrigin(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.CursorOrigin)
        indirect case entire(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Entire)
        indirect case custom(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Custom)
        indirect case github3(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Github3)
        indirect case githubCustomHost3(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubCustomHost3)
        indirect case githubLimited3(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.GithubLimited3)
        indirect case gitlab2(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Gitlab2)
        indirect case bitbucket3(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Bitbucket3)
        indirect case vercel2(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Vercel2)
        indirect case cursorOrigin2(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.CursorOrigin2)
        indirect case entire2(VercelContracts11.V12.Deployments.Cancel.Reply.Update.GitSource.Entire2)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Images: Hashable, Sendable, JSON.Coded {
        @Named("contentDispositionType")
        public var contentDispositionType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Images.ContentDispositionType?
        @Named("contentSecurityPolicy")
        public var contentSecurityPolicy: String?
        @Named("dangerouslyAllowSVG")
        public var dangerouslyAllowSvg: Bool?
        public var domains: [String]?
        public var formats: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Images.Formats]?
        @Named("localPatterns")
        public var localPatterns: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Images.LocalPatterns]?
        @Named("minimumCacheTTL")
        public var minimumCacheTtl: Double?
        public var qualities: [Double]?
        @Named("remotePatterns")
        public var remotePatterns: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Images.RemotePatterns]?
        public var sizes: [Double]?

        public init(
            contentDispositionType: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Images.ContentDispositionType? = nil,
            contentSecurityPolicy: String? = nil,
            dangerouslyAllowSvg: Bool? = nil,
            domains: [String]? = nil,
            formats: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Images.Formats]? = nil,
            localPatterns: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Images.LocalPatterns]? = nil,
            minimumCacheTtl: Double? = nil,
            qualities: [Double]? = nil,
            remotePatterns: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Images.RemotePatterns]? = nil,
            sizes: [Double]? = nil
        ) {
            self.contentDispositionType = contentDispositionType
            self.contentSecurityPolicy = contentSecurityPolicy
            self.dangerouslyAllowSvg = dangerouslyAllowSvg
            self.domains = domains
            self.formats = formats
            self.localPatterns = localPatterns
            self.minimumCacheTtl = minimumCacheTtl
            self.qualities = qualities
            self.remotePatterns = remotePatterns
            self.sizes = sizes
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integrations: Hashable, Sendable, JSON.Coded {
        @Named("startedAt")
        public var startedAt: Double
        public var status: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Integrations.Status
        @Named("claimedAt")
        public var claimedAt: Double?
        @Named("completedAt")
        public var completedAt: Double?
        @Named("envVarWarning")
        public var envVarWarning: String?
        @Named("skippedAt")
        public var skippedAt: Double?
        @Named("skippedBy")
        public var skippedBy: String?

        public init(
            startedAt: Double,
            status: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Integrations.Status,
            claimedAt: Double? = nil,
            completedAt: Double? = nil,
            envVarWarning: String? = nil,
            skippedAt: Double? = nil,
            skippedBy: String? = nil
        ) {
            self.startedAt = startedAt
            self.status = status
            self.claimedAt = claimedAt
            self.completedAt = completedAt
            self.envVarWarning = envVarWarning
            self.skippedAt = skippedAt
            self.skippedBy = skippedBy
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lambdas: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var output: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Lambdas.Output]
        @Named("createdAt")
        public var createdAt: Double?
        public var entrypoint: String?
        @Named("readyState")
        public var readyState: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Lambdas.ReadyState?
        @Named("readyStateAt")
        public var readyStateAt: Double?

        public init(
            id: String,
            output: [VercelContracts11.V12.Deployments.Cancel.Reply.Update.Lambdas.Output],
            createdAt: Double? = nil,
            entrypoint: String? = nil,
            readyState: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Lambdas.ReadyState? = nil,
            readyStateAt: Double? = nil
        ) {
            self.id = id
            self.output = output
            self.createdAt = createdAt
            self.entrypoint = entrypoint
            self.readyState = readyState
            self.readyStateAt = readyStateAt
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManualProvisioning: Hashable, Sendable, JSON.Coded {
        public var state: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ManualProvisioning.State
        @Named("completedAt")
        public var completedAt: Double?

        public init(state: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ManualProvisioning.State, completedAt: Double? = nil) {
            self.state = state
            self.completedAt = completedAt
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    public enum Microfrontends: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Microfrontends.Object)
        indirect case mfeConfigUploadState(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Microfrontends.MfeConfigUploadState)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    public enum Plan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case hobby
        case pro
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Platform: Hashable, Sendable, JSON.Coded {
        public var creator: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Platform.Creator
        public var origin: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Platform.Origin
        public var source: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Platform.Source
        public var meta: [String: String]?

        public init(
            creator: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Platform.Creator,
            origin: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Platform.Origin,
            source: VercelContracts11.V12.Deployments.Cancel.Reply.Update.Platform.Source,
            meta: [String: String]? = nil
        ) {
            self.creator = creator
            self.origin = origin
            self.source = source
            self.meta = meta
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var framework: String?

        public init(id: String, name: String, framework: String? = nil) {
            self.id = id
            self.name = name
            self.framework = framework
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectSettings: Hashable, Sendable, JSON.Coded {
        @Named("buildCommand")
        public var buildCommand: String?
        @Named("commandForIgnoringBuildStep")
        public var commandForIgnoringBuildStep: String?
        @Named("devCommand")
        public var devCommand: String?
        public var framework: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ProjectSettings.Framework?
        @Named("installCommand")
        public var installCommand: String?
        @Named("nodeVersion")
        public var nodeVersion: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ProjectSettings.NodeVersion?
        @Named("outputDirectory")
        public var outputDirectory: String?
        @Named("speedInsights")
        public var speedInsights: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ProjectSettings.SpeedInsights?
        @Named("vercelFlags")
        public var vercelFlags: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ProjectSettings.VercelFlags?
        @Named("webAnalytics")
        public var webAnalytics: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ProjectSettings.WebAnalytics?

        public init(
            buildCommand: String? = nil,
            commandForIgnoringBuildStep: String? = nil,
            devCommand: String? = nil,
            framework: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ProjectSettings.Framework? = nil,
            installCommand: String? = nil,
            nodeVersion: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ProjectSettings.NodeVersion? = nil,
            outputDirectory: String? = nil,
            speedInsights: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ProjectSettings.SpeedInsights? = nil,
            vercelFlags: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ProjectSettings.VercelFlags? = nil,
            webAnalytics: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ProjectSettings.WebAnalytics? = nil
        ) {
            self.buildCommand = buildCommand
            self.commandForIgnoringBuildStep = commandForIgnoringBuildStep
            self.devCommand = devCommand
            self.framework = framework
            self.installCommand = installCommand
            self.nodeVersion = nodeVersion
            self.outputDirectory = outputDirectory
            self.speedInsights = speedInsights
            self.vercelFlags = vercelFlags
            self.webAnalytics = webAnalytics
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    public enum ReadySubstate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promoted
        case rolling
        case staged
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceConfig: Hashable, Sendable, JSON.Coded {
        @Named("buildMachine")
        public var buildMachine: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine?

        public init(buildMachine: VercelContracts11.V12.Deployments.Cancel.Reply.Update.ResourceConfig.BuildMachine? = nil) {
            self.buildMachine = buildMachine
        }
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    public enum Routes: Hashable, Sendable, JSON.Coded {
        indirect case caseSensitive(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.CaseSensitive)
        indirect case handle(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.Handle)
        indirect case object(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Routes.Object)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeatBlock: Hashable, Sendable, JSON.Coded {
        @Named("blockCode")
        public var blockCode: VercelContracts11.V12.Deployments.Cancel.Reply.Update.SeatBlock.BlockCode
        @Named("gitProvider")
        public var gitProvider: VercelContracts11.V12.Deployments.Cancel.Reply.Update.SeatBlock.GitProvider?
        @Named("gitUserId")
        public var gitUserId: VercelContracts11.V12.Deployments.Cancel.Reply.Update.SeatBlock.GitUserId?
        @Named("isVerified")
        public var isVerified: Bool?
        @Named("userId")
        public var userId: String?

        public init(
            blockCode: VercelContracts11.V12.Deployments.Cancel.Reply.Update.SeatBlock.BlockCode,
            gitProvider: VercelContracts11.V12.Deployments.Cancel.Reply.Update.SeatBlock.GitProvider? = nil,
            gitUserId: VercelContracts11.V12.Deployments.Cancel.Reply.Update.SeatBlock.GitUserId? = nil,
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    public enum Services: Hashable, Sendable, JSON.Coded {
        indirect case experimentalServices(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServices)
        indirect case experimentalServicesV2(VercelContracts11.V12.Deployments.Cancel.Reply.Update.Services.ExperimentalServicesV2)
        case other(JSON)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case staging
        case other(String)
    }
}

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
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

extension VercelContracts11.V12.Deployments.Cancel.Reply.Update {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lambdas = "LAMBDAS"
    }
}
