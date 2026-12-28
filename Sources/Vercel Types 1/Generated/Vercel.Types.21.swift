import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthUser: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var email: String
        @Named("hasTrialAvailable")
        public var hasTrialAvailable: Bool
        public var id: String
        @Named("resourceConfig")
        public var resourceConfig: Vercel.AuthUser.ResourceConfig
        @Named("stagingPrefix")
        public var stagingPrefix: String
        public var username: String
        @Named("accountUpdateContext")
        public var accountUpdateContext: Vercel.AuthUser.AccountUpdateContext?
        @Named("activeDashboardViews")
        public var activeDashboardViews: [Vercel.AuthUser.ActiveDashboardViews]?
        public var avatar: String?
        public var billing: JSON?
        @Named("dataCache")
        public var dataCache: Vercel.AuthUser.DataCache?
        @Named("defaultTeamId")
        public var defaultTeamId: String?
        @Named("dismissedToasts")
        public var dismissedToasts: [Vercel.AuthUser.DismissedToasts]?
        @Named("favoriteProjectsAndSpaces")
        public var favoriteProjectsAndSpaces: [Vercel.AuthUser.FavoriteProjectsAndSpaces]?
        @Named("featureBlocks")
        public var featureBlocks: Vercel.AuthUser.FeatureBlocks?
        @Named("importFlowGitNamespace")
        public var importFlowGitNamespace: Vercel.AuthUser.ImportFlowGitNamespace?
        @Named("importFlowGitNamespaceId")
        public var importFlowGitNamespaceId: Vercel.AuthUser.ImportFlowGitNamespaceId?
        @Named("importFlowGitProvider")
        public var importFlowGitProvider: Vercel.AuthUser.ImportFlowGitProvider?
        @Named("isAccountUpdateRequired")
        public var isAccountUpdateRequired: Bool?
        @Named("isEnterpriseManaged")
        public var isEnterpriseManaged: Bool?
        public var name: String?
        @Named("preferredScopesAndGitNamespaces")
        public var preferredScopesAndGitNamespaces: [Vercel.AuthUser.PreferredScopesAndGitNamespaces]?
        @Named("remoteCaching")
        public var remoteCaching: Vercel.AuthUser.RemoteCaching?
        @Named("shouldShowEnterpriseManagedWelcome")
        public var shouldShowEnterpriseManagedWelcome: Bool?
        @Named("softBlock")
        public var softBlock: Vercel.AuthUser.SoftBlock?

        @inline(never)
        public init(
            createdAt: Double,
            email: String,
            hasTrialAvailable: Bool,
            id: String,
            resourceConfig: Vercel.AuthUser.ResourceConfig,
            stagingPrefix: String,
            username: String,
            accountUpdateContext: Vercel.AuthUser.AccountUpdateContext? = nil,
            activeDashboardViews: [Vercel.AuthUser.ActiveDashboardViews]? = nil,
            avatar: String? = nil,
            billing: JSON? = nil,
            dataCache: Vercel.AuthUser.DataCache? = nil,
            defaultTeamId: String? = nil,
            dismissedToasts: [Vercel.AuthUser.DismissedToasts]? = nil,
            favoriteProjectsAndSpaces: [Vercel.AuthUser.FavoriteProjectsAndSpaces]? = nil,
            featureBlocks: Vercel.AuthUser.FeatureBlocks? = nil,
            importFlowGitNamespace: Vercel.AuthUser.ImportFlowGitNamespace? = nil,
            importFlowGitNamespaceId: Vercel.AuthUser.ImportFlowGitNamespaceId? = nil,
            importFlowGitProvider: Vercel.AuthUser.ImportFlowGitProvider? = nil,
            isAccountUpdateRequired: Bool? = nil,
            isEnterpriseManaged: Bool? = nil,
            name: String? = nil,
            preferredScopesAndGitNamespaces: [Vercel.AuthUser.PreferredScopesAndGitNamespaces]? = nil,
            remoteCaching: Vercel.AuthUser.RemoteCaching? = nil,
            shouldShowEnterpriseManagedWelcome: Bool? = nil,
            softBlock: Vercel.AuthUser.SoftBlock? = nil
        ) {
            self.createdAt = createdAt
            self.email = email
            self.hasTrialAvailable = hasTrialAvailable
            self.id = id
            self.resourceConfig = resourceConfig
            self.stagingPrefix = stagingPrefix
            self.username = username
            self.accountUpdateContext = accountUpdateContext
            self.activeDashboardViews = activeDashboardViews
            self.avatar = avatar
            self.billing = billing
            self.dataCache = dataCache
            self.defaultTeamId = defaultTeamId
            self.dismissedToasts = dismissedToasts
            self.favoriteProjectsAndSpaces = favoriteProjectsAndSpaces
            self.featureBlocks = featureBlocks
            self.importFlowGitNamespace = importFlowGitNamespace
            self.importFlowGitNamespaceId = importFlowGitNamespaceId
            self.importFlowGitProvider = importFlowGitProvider
            self.isAccountUpdateRequired = isAccountUpdateRequired
            self.isEnterpriseManaged = isEnterpriseManaged
            self.name = name
            self.preferredScopesAndGitNamespaces = preferredScopesAndGitNamespaces
            self.remoteCaching = remoteCaching
            self.shouldShowEnterpriseManagedWelcome = shouldShowEnterpriseManagedWelcome
            self.softBlock = softBlock
        }
    }
}

extension Vercel.AuthUser.AccountUpdateContext {
    @Coded(keys: .snake)
    public struct ManagedTeams: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var slug: String
        @Named("teamId")
        public var teamId: String
        @Named("workEmail")
        public var workEmail: String
        public var avatar: String?

        public init(name: String, slug: String, teamId: String, workEmail: String, avatar: String? = nil) {
            self.name = name
            self.slug = slug
            self.teamId = teamId
            self.workEmail = workEmail
            self.avatar = avatar
        }
    }
}

extension Vercel.AuthUser.AccountUpdateContext {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organization: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var slug: String

        public init(id: String, name: String, slug: String) {
            self.id = id
            self.name = name
            self.slug = slug
        }
    }
}

extension Vercel.AuthUser.AccountUpdateContext {
    @Coded(keys: .snake)
    public struct OrphanSsoTeam: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var slug: String
        @Named("teamId")
        public var teamId: String
        public var avatar: String?

        public init(name: String, slug: String, teamId: String, avatar: String? = nil) {
            self.name = name
            self.slug = slug
            self.teamId = teamId
            self.avatar = avatar
        }
    }
}

extension Vercel.AuthUser.ActiveDashboardViews.FavoritesViewPreference {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "closed": .closed
            case "open": .open
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .closed: "closed"
        case .open: "open"
        case .other(let value): value
        }
    }
}

extension Vercel.AuthUser.ActiveDashboardViews.RecentsViewPreference {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "closed": .closed
            case "open": .open
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .closed: "closed"
        case .open: "open"
        case .other(let value): value
        }
    }
}

extension Vercel.AuthUser.ActiveDashboardViews.ViewPreference {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cards": .cards
            case "list": .list
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cards: "cards"
        case .list: "list"
        case .other(let value): value
        }
    }
}

extension Vercel.AuthUser.ActiveDashboardViews {
    public enum FavoritesViewPreference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closed
        case open
        case other(String)
    }
}

extension Vercel.AuthUser.ActiveDashboardViews {
    public enum RecentsViewPreference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closed
        case open
        case other(String)
    }
}

extension Vercel.AuthUser.ActiveDashboardViews {
    public enum ViewPreference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cards
        case list
        case other(String)
    }
}

extension Vercel.AuthUser.DismissedToasts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dismissals: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("scopeId")
        public var scopeId: String

        public init(createdAt: Double, scopeId: String) {
            self.createdAt = createdAt
            self.scopeId = scopeId
        }
    }
}

extension Vercel.AuthUser.FeatureBlocks.SpeedInsightsFree.BlockReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin_override": .adminOverride
            case "hard_blocked": .hardBlocked
            case "limits_exceeded": .limitsExceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adminOverride: "admin_override"
        case .hardBlocked: "hard_blocked"
        case .limitsExceeded: "limits_exceeded"
        case .other(let value): value
        }
    }
}

extension Vercel.AuthUser.FeatureBlocks.SpeedInsightsFree {
    public enum BlockReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adminOverride
        case hardBlocked
        case limitsExceeded
        case other(String)
    }
}

extension Vercel.AuthUser.FeatureBlocks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeedInsightsFree: Hashable, Sendable, JSON.Coded {
        @Named("blockReason")
        public var blockReason: Vercel.AuthUser.FeatureBlocks.SpeedInsightsFree.BlockReason
        @Named("isCurrentlyBlocked")
        public var isCurrentlyBlocked: Bool
        @Named("blockedFrom")
        public var blockedFrom: Double?
        @Named("blockedUntil")
        public var blockedUntil: Double?

        public init(blockReason: Vercel.AuthUser.FeatureBlocks.SpeedInsightsFree.BlockReason, isCurrentlyBlocked: Bool, blockedFrom: Double? = nil, blockedUntil: Double? = nil) {
            self.blockReason = blockReason
            self.isCurrentlyBlocked = isCurrentlyBlocked
            self.blockedFrom = blockedFrom
            self.blockedUntil = blockedUntil
        }
    }
}

extension Vercel.AuthUser.FeatureBlocks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebAnalytics: Hashable, Sendable, JSON.Coded {
        @Named("isCurrentlyBlocked")
        public var isCurrentlyBlocked: Bool
        @Named("blockedFrom")
        public var blockedFrom: Double?
        @Named("blockedUntil")
        public var blockedUntil: Double?

        public init(isCurrentlyBlocked: Bool, blockedFrom: Double? = nil, blockedUntil: Double? = nil) {
            self.isCurrentlyBlocked = isCurrentlyBlocked
            self.blockedFrom = blockedFrom
            self.blockedUntil = blockedUntil
        }
    }
}

extension Vercel.AuthUser.ImportFlowGitNamespace {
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

extension Vercel.AuthUser.ImportFlowGitNamespaceId {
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

extension Vercel.AuthUser.ImportFlowGitProvider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bitbucket": .bitbucket
            case "cursor-origin": .cursorOrigin
            case "entire": .entire
            case "github": .github
            case "github-custom-host": .githubCustomHost
            case "github-limited": .githubLimited
            case "gitlab": .gitlab
            case "vercel": .vercel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bitbucket: "bitbucket"
        case .cursorOrigin: "cursor-origin"
        case .entire: "entire"
        case .github: "github"
        case .githubCustomHost: "github-custom-host"
        case .githubLimited: "github-limited"
        case .gitlab: "gitlab"
        case .vercel: "vercel"
        case .other(let value): value
        }
    }
}

extension Vercel.AuthUser.PreferredScopesAndGitNamespaces.GitNamespaceId {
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

extension Vercel.AuthUser.PreferredScopesAndGitNamespaces {
    public enum GitNamespaceId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Vercel.AuthUser.ResourceConfig.BuildQueue.Configuration {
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

extension Vercel.AuthUser.ResourceConfig.BuildQueue {
    public enum Configuration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skipNamespaceQueue
        case waitForNamespaceQueue
        case other(String)
    }
}

extension Vercel.AuthUser.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildEntitlements: Hashable, Sendable, JSON.Coded {
        @Named("enhancedBuilds")
        public var enhancedBuilds: Bool?

        public init(enhancedBuilds: Bool? = nil) {
            self.enhancedBuilds = enhancedBuilds
        }
    }
}

extension Vercel.AuthUser.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildQueue: Hashable, Sendable, JSON.Coded {
        public var configuration: Vercel.AuthUser.ResourceConfig.BuildQueue.Configuration?

        public init(configuration: Vercel.AuthUser.ResourceConfig.BuildQueue.Configuration? = nil) {
            self.configuration = configuration
        }
    }
}

extension Vercel.AuthUser.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Security: Hashable, Sendable, JSON.Coded {
        @Named("customRules")
        public var customRules: Double?
        @Named("ipBlocks")
        public var ipBlocks: Double?
        @Named("ipBypass")
        public var ipBypass: Double?
        @Named("rateLimit")
        public var rateLimit: Double?
        @Named("securityLists")
        public var securityLists: Double?
        @Named("teamLevelConditions")
        public var teamLevelConditions: Double?
        @Named("teamLevelRules")
        public var teamLevelRules: Double?
        @Named("teamLevelRulesets")
        public var teamLevelRulesets: Double?

        public init(
            customRules: Double? = nil,
            ipBlocks: Double? = nil,
            ipBypass: Double? = nil,
            rateLimit: Double? = nil,
            securityLists: Double? = nil,
            teamLevelConditions: Double? = nil,
            teamLevelRules: Double? = nil,
            teamLevelRulesets: Double? = nil
        ) {
            self.customRules = customRules
            self.ipBlocks = ipBlocks
            self.ipBypass = ipBypass
            self.rateLimit = rateLimit
            self.securityLists = securityLists
            self.teamLevelConditions = teamLevelConditions
            self.teamLevelRules = teamLevelRules
            self.teamLevelRulesets = teamLevelRulesets
        }
    }
}

extension Vercel.AuthUser.SoftBlock.BlockedDueToOverageType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "analyticsUsage": .analyticsUsage
            case "artifacts": .artifacts
            case "bandwidth": .bandwidth
            case "blobDataTransfer": .blobDataTransfer
            case "blobTotalAdvancedRequests": .blobTotalAdvancedRequests
            case "blobTotalAvgSizeInBytes": .blobTotalAvgSizeInBytes
            case "blobTotalGetResponseObjectSizeInBytes": .blobTotalGetResponseObjectSizeInBytes
            case "blobTotalSimpleRequests": .blobTotalSimpleRequests
            case "connectDataTransfer": .connectDataTransfer
            case "dataCacheRead": .dataCacheRead
            case "dataCacheWrite": .dataCacheWrite
            case "edgeConfigRead": .edgeConfigRead
            case "edgeConfigWrite": .edgeConfigWrite
            case "edgeFunctionExecutionUnits": .edgeFunctionExecutionUnits
            case "edgeMiddlewareInvocations": .edgeMiddlewareInvocations
            case "edgeRequest": .edgeRequest
            case "edgeRequestAdditionalCpuDuration": .edgeRequestAdditionalCpuDuration
            case "elasticConcurrencyBuildSlots": .elasticConcurrencyBuildSlots
            case "fastDataTransfer": .fastDataTransfer
            case "fastOriginTransfer": .fastOriginTransfer
            case "fluidCpuDuration": .fluidCpuDuration
            case "fluidDuration": .fluidDuration
            case "functionDuration": .functionDuration
            case "functionInvocation": .functionInvocation
            case "imageOptimizationCacheRead": .imageOptimizationCacheRead
            case "imageOptimizationCacheWrite": .imageOptimizationCacheWrite
            case "imageOptimizationTransformation": .imageOptimizationTransformation
            case "logDrainsVolume": .logDrainsVolume
            case "monitoringMetric": .monitoringMetric
            case "observabilityEvent": .observabilityEvent
            case "onDemandConcurrencyMinutes": .onDemandConcurrencyMinutes
            case "runtimeCacheRead": .runtimeCacheRead
            case "runtimeCacheWrite": .runtimeCacheWrite
            case "serverlessFunctionExecution": .serverlessFunctionExecution
            case "sourceImages": .sourceImages
            case "wafOwaspExcessBytes": .wafOwaspExcessBytes
            case "wafOwaspRequests": .wafOwaspRequests
            case "wafRateLimitRequest": .wafRateLimitRequest
            case "webAnalyticsEvent": .webAnalyticsEvent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .analyticsUsage: "analyticsUsage"
        case .artifacts: "artifacts"
        case .bandwidth: "bandwidth"
        case .blobDataTransfer: "blobDataTransfer"
        case .blobTotalAdvancedRequests: "blobTotalAdvancedRequests"
        case .blobTotalAvgSizeInBytes: "blobTotalAvgSizeInBytes"
        case .blobTotalGetResponseObjectSizeInBytes: "blobTotalGetResponseObjectSizeInBytes"
        case .blobTotalSimpleRequests: "blobTotalSimpleRequests"
        case .connectDataTransfer: "connectDataTransfer"
        case .dataCacheRead: "dataCacheRead"
        case .dataCacheWrite: "dataCacheWrite"
        case .edgeConfigRead: "edgeConfigRead"
        case .edgeConfigWrite: "edgeConfigWrite"
        case .edgeFunctionExecutionUnits: "edgeFunctionExecutionUnits"
        case .edgeMiddlewareInvocations: "edgeMiddlewareInvocations"
        case .edgeRequest: "edgeRequest"
        case .edgeRequestAdditionalCpuDuration: "edgeRequestAdditionalCpuDuration"
        case .elasticConcurrencyBuildSlots: "elasticConcurrencyBuildSlots"
        case .fastDataTransfer: "fastDataTransfer"
        case .fastOriginTransfer: "fastOriginTransfer"
        case .fluidCpuDuration: "fluidCpuDuration"
        case .fluidDuration: "fluidDuration"
        case .functionDuration: "functionDuration"
        case .functionInvocation: "functionInvocation"
        case .imageOptimizationCacheRead: "imageOptimizationCacheRead"
        case .imageOptimizationCacheWrite: "imageOptimizationCacheWrite"
        case .imageOptimizationTransformation: "imageOptimizationTransformation"
        case .logDrainsVolume: "logDrainsVolume"
        case .monitoringMetric: "monitoringMetric"
        case .observabilityEvent: "observabilityEvent"
        case .onDemandConcurrencyMinutes: "onDemandConcurrencyMinutes"
        case .runtimeCacheRead: "runtimeCacheRead"
        case .runtimeCacheWrite: "runtimeCacheWrite"
        case .serverlessFunctionExecution: "serverlessFunctionExecution"
        case .sourceImages: "sourceImages"
        case .wafOwaspExcessBytes: "wafOwaspExcessBytes"
        case .wafOwaspRequests: "wafOwaspRequests"
        case .wafRateLimitRequest: "wafRateLimitRequest"
        case .webAnalyticsEvent: "webAnalyticsEvent"
        case .other(let value): value
        }
    }
}

extension Vercel.AuthUser.SoftBlock.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED_FOR_PLATFORM_ABUSE": .blockedForPlatformAbuse
            case "DOMAIN_OWNER_DELETION_REQUEST": .domainOwnerDeletionRequest
            case "ENTERPRISE_TRIAL_ENDED": .enterpriseTrialEnded
            case "ENTERPRISE_UNPAID_INVOICE": .enterpriseUnpaidInvoice
            case "EXPOSURE_CAP_EXCEEDED": .exposureCapExceeded
            case "FAIR_USE_LIMITS_EXCEEDED": .fairUseLimitsExceeded
            case "SUBSCRIPTION_CANCELED": .subscriptionCanceled
            case "SUBSCRIPTION_EXPIRED": .subscriptionExpired
            case "UNPAID_INVOICE": .unpaidInvoice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blockedForPlatformAbuse: "BLOCKED_FOR_PLATFORM_ABUSE"
        case .domainOwnerDeletionRequest: "DOMAIN_OWNER_DELETION_REQUEST"
        case .enterpriseTrialEnded: "ENTERPRISE_TRIAL_ENDED"
        case .enterpriseUnpaidInvoice: "ENTERPRISE_UNPAID_INVOICE"
        case .exposureCapExceeded: "EXPOSURE_CAP_EXCEEDED"
        case .fairUseLimitsExceeded: "FAIR_USE_LIMITS_EXCEEDED"
        case .subscriptionCanceled: "SUBSCRIPTION_CANCELED"
        case .subscriptionExpired: "SUBSCRIPTION_EXPIRED"
        case .unpaidInvoice: "UNPAID_INVOICE"
        case .other(let value): value
        }
    }
}

extension Vercel.AuthUser.SoftBlock {
    public enum BlockedDueToOverageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case analyticsUsage
        case artifacts
        case bandwidth
        case blobDataTransfer
        case blobTotalAdvancedRequests
        case blobTotalAvgSizeInBytes
        case blobTotalGetResponseObjectSizeInBytes
        case blobTotalSimpleRequests
        case connectDataTransfer
        case dataCacheRead
        case dataCacheWrite
        case edgeConfigRead
        case edgeConfigWrite
        case edgeFunctionExecutionUnits
        case edgeMiddlewareInvocations
        case edgeRequest
        case edgeRequestAdditionalCpuDuration
        case elasticConcurrencyBuildSlots
        case fastDataTransfer
        case fastOriginTransfer
        case fluidCpuDuration
        case fluidDuration
        case functionDuration
        case functionInvocation
        case imageOptimizationCacheRead
        case imageOptimizationCacheWrite
        case imageOptimizationTransformation
        case logDrainsVolume
        case monitoringMetric
        case observabilityEvent
        case onDemandConcurrencyMinutes
        case runtimeCacheRead
        case runtimeCacheWrite
        case serverlessFunctionExecution
        case sourceImages
        case wafOwaspExcessBytes
        case wafOwaspRequests
        case wafRateLimitRequest
        case webAnalyticsEvent
        case other(String)
    }
}

extension Vercel.AuthUser.SoftBlock {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blockedForPlatformAbuse
        case domainOwnerDeletionRequest
        case enterpriseTrialEnded
        case enterpriseUnpaidInvoice
        case exposureCapExceeded
        case fairUseLimitsExceeded
        case subscriptionCanceled
        case subscriptionExpired
        case unpaidInvoice
        case other(String)
    }
}

extension Vercel.AuthUser {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountUpdateContext: Hashable, Sendable, JSON.Coded {
        @Named("canOptOut")
        public var canOptOut: Bool
        @Named("managedTeams")
        public var managedTeams: [Vercel.AuthUser.AccountUpdateContext.ManagedTeams]
        @Named("verifiedEmuDomains")
        public var verifiedEmuDomains: [String]
        public var organization: Vercel.AuthUser.AccountUpdateContext.Organization?
        @Named("orphanSsoTeam")
        public var orphanSsoTeam: Vercel.AuthUser.AccountUpdateContext.OrphanSsoTeam?

        public init(
            canOptOut: Bool,
            managedTeams: [Vercel.AuthUser.AccountUpdateContext.ManagedTeams],
            verifiedEmuDomains: [String],
            organization: Vercel.AuthUser.AccountUpdateContext.Organization? = nil,
            orphanSsoTeam: Vercel.AuthUser.AccountUpdateContext.OrphanSsoTeam? = nil
        ) {
            self.canOptOut = canOptOut
            self.managedTeams = managedTeams
            self.verifiedEmuDomains = verifiedEmuDomains
            self.organization = organization
            self.orphanSsoTeam = orphanSsoTeam
        }
    }
}

extension Vercel.AuthUser {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActiveDashboardViews: Hashable, Sendable, JSON.Coded {
        @Named("scopeId")
        public var scopeId: String
        @Named("favoritesViewPreference")
        public var favoritesViewPreference: Vercel.AuthUser.ActiveDashboardViews.FavoritesViewPreference?
        @Named("recentsViewPreference")
        public var recentsViewPreference: Vercel.AuthUser.ActiveDashboardViews.RecentsViewPreference?
        @Named("viewPreference")
        public var viewPreference: Vercel.AuthUser.ActiveDashboardViews.ViewPreference?

        public init(
            scopeId: String,
            favoritesViewPreference: Vercel.AuthUser.ActiveDashboardViews.FavoritesViewPreference? = nil,
            recentsViewPreference: Vercel.AuthUser.ActiveDashboardViews.RecentsViewPreference? = nil,
            viewPreference: Vercel.AuthUser.ActiveDashboardViews.ViewPreference? = nil
        ) {
            self.scopeId = scopeId
            self.favoritesViewPreference = favoritesViewPreference
            self.recentsViewPreference = recentsViewPreference
            self.viewPreference = viewPreference
        }
    }
}

extension Vercel.AuthUser {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataCache: Hashable, Sendable, JSON.Coded {
        @Named("excessBillingEnabled")
        public var excessBillingEnabled: Bool?

        public init(excessBillingEnabled: Bool? = nil) {
            self.excessBillingEnabled = excessBillingEnabled
        }
    }
}

extension Vercel.AuthUser {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DismissedToasts: Hashable, Sendable, JSON.Coded {
        public var dismissals: [Vercel.AuthUser.DismissedToasts.Dismissals]
        public var name: String

        public init(dismissals: [Vercel.AuthUser.DismissedToasts.Dismissals], name: String) {
            self.dismissals = dismissals
            self.name = name
        }
    }
}

extension Vercel.AuthUser {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FavoriteProjectsAndSpaces: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String

        public init(projectId: String, teamId: String) {
            self.projectId = projectId
            self.teamId = teamId
        }
    }
}

extension Vercel.AuthUser {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureBlocks: Hashable, Sendable, JSON.Coded {
        @Named("speedInsightsFree")
        public var speedInsightsFree: Vercel.AuthUser.FeatureBlocks.SpeedInsightsFree?
        @Named("webAnalytics")
        public var webAnalytics: Vercel.AuthUser.FeatureBlocks.WebAnalytics?

        public init(speedInsightsFree: Vercel.AuthUser.FeatureBlocks.SpeedInsightsFree? = nil, webAnalytics: Vercel.AuthUser.FeatureBlocks.WebAnalytics? = nil) {
            self.speedInsightsFree = speedInsightsFree
            self.webAnalytics = webAnalytics
        }
    }
}

extension Vercel.AuthUser {
    public enum ImportFlowGitNamespace: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Vercel.AuthUser {
    public enum ImportFlowGitNamespaceId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Vercel.AuthUser {
    public enum ImportFlowGitProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case cursorOrigin
        case entire
        case github
        case githubCustomHost
        case githubLimited
        case gitlab
        case vercel
        case other(String)
    }
}

extension Vercel.AuthUser {
    @Coded(keys: .snake)
    public struct PreferredScopesAndGitNamespaces: Hashable, Sendable, JSON.Coded {
        @Named("scopeId")
        public var scopeId: String
        @Named("gitNamespaceId")
        public var gitNamespaceId: Vercel.AuthUser.PreferredScopesAndGitNamespaces.GitNamespaceId?

        public init(scopeId: String, gitNamespaceId: Vercel.AuthUser.PreferredScopesAndGitNamespaces.GitNamespaceId? = nil) {
            self.scopeId = scopeId
            self.gitNamespaceId = gitNamespaceId
        }
    }
}

extension Vercel.AuthUser {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoteCaching: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Vercel.AuthUser {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceConfig: Hashable, Sendable, JSON.Coded {
        @Named("awsAccountIds")
        public var awsAccountIds: [String]?
        @Named("awsAccountType")
        public var awsAccountType: String?
        @Named("blobStores")
        public var blobStores: Double?
        @Named("buildEntitlements")
        public var buildEntitlements: Vercel.AuthUser.ResourceConfig.BuildEntitlements?
        @Named("buildQueue")
        public var buildQueue: Vercel.AuthUser.ResourceConfig.BuildQueue?
        @Named("bulkRedirectsFreeLimitOverride")
        public var bulkRedirectsFreeLimitOverride: Double?
        @Named("cfZoneName")
        public var cfZoneName: String?
        @Named("concurrentBuilds")
        public var concurrentBuilds: Double?
        @Named("cronJobsPerProject")
        public var cronJobsPerProject: Double?
        @Named("customEnvironmentsPerProject")
        public var customEnvironmentsPerProject: Double?
        @Named("edgeConfigs")
        public var edgeConfigs: Double?
        @Named("edgeConfigSize")
        public var edgeConfigSize: Double?
        @Named("edgeFunctionExecutionTimeoutMs")
        public var edgeFunctionExecutionTimeoutMs: Double?
        @Named("edgeFunctionMaxSizeBytes")
        public var edgeFunctionMaxSizeBytes: Double?
        @Named("elasticConcurrencyEnabled")
        public var elasticConcurrencyEnabled: Bool?
        @Named("enableMessageboardPrivateBoards")
        public var enableMessageboardPrivateBoards: Bool?
        @Named("flagsExplorerOverridesThreshold")
        public var flagsExplorerOverridesThreshold: Double?
        @Named("flagsExplorerUnlimitedOverrides")
        public var flagsExplorerUnlimitedOverrides: Bool?
        @Named("imageOptimizationType")
        public var imageOptimizationType: String?
        @Named("integrationStores")
        public var integrationStores: Double?
        @Named("kvDatabases")
        public var kvDatabases: Double?
        @Named("messageboardAttachmentBytes")
        public var messageboardAttachmentBytes: Double?
        @Named("messageboardBoards")
        public var messageboardBoards: Double?
        @Named("messageboardChannelsPerBoard")
        public var messageboardChannelsPerBoard: Double?
        @Named("messageboardMessages")
        public var messageboardMessages: Double?
        @Named("messageboardStoredAttachmentBytes")
        public var messageboardStoredAttachmentBytes: Double?
        @Named("microfrontendGroupsPerTeam")
        public var microfrontendGroupsPerTeam: Double?
        @Named("microfrontendProjectsPerGroup")
        public var microfrontendProjectsPerGroup: Double?
        @Named("nodeType")
        public var nodeType: String?
        @Named("postgresDatabases")
        public var postgresDatabases: Double?
        public var security: Vercel.AuthUser.ResourceConfig.Security?
        @Named("serverlessFunctionMaxDuration")
        public var serverlessFunctionMaxDuration: Double?
        @Named("serverlessFunctionMaxMemorySize")
        public var serverlessFunctionMaxMemorySize: Double?

        public init(
            awsAccountIds: [String]? = nil,
            awsAccountType: String? = nil,
            blobStores: Double? = nil,
            buildEntitlements: Vercel.AuthUser.ResourceConfig.BuildEntitlements? = nil,
            buildQueue: Vercel.AuthUser.ResourceConfig.BuildQueue? = nil,
            bulkRedirectsFreeLimitOverride: Double? = nil,
            cfZoneName: String? = nil,
            concurrentBuilds: Double? = nil,
            cronJobsPerProject: Double? = nil,
            customEnvironmentsPerProject: Double? = nil,
            edgeConfigs: Double? = nil,
            edgeConfigSize: Double? = nil,
            edgeFunctionExecutionTimeoutMs: Double? = nil,
            edgeFunctionMaxSizeBytes: Double? = nil,
            elasticConcurrencyEnabled: Bool? = nil,
            enableMessageboardPrivateBoards: Bool? = nil,
            flagsExplorerOverridesThreshold: Double? = nil,
            flagsExplorerUnlimitedOverrides: Bool? = nil,
            imageOptimizationType: String? = nil,
            integrationStores: Double? = nil,
            kvDatabases: Double? = nil,
            messageboardAttachmentBytes: Double? = nil,
            messageboardBoards: Double? = nil,
            messageboardChannelsPerBoard: Double? = nil,
            messageboardMessages: Double? = nil,
            messageboardStoredAttachmentBytes: Double? = nil,
            microfrontendGroupsPerTeam: Double? = nil,
            microfrontendProjectsPerGroup: Double? = nil,
            nodeType: String? = nil,
            postgresDatabases: Double? = nil,
            security: Vercel.AuthUser.ResourceConfig.Security? = nil,
            serverlessFunctionMaxDuration: Double? = nil,
            serverlessFunctionMaxMemorySize: Double? = nil
        ) {
            self.awsAccountIds = awsAccountIds
            self.awsAccountType = awsAccountType
            self.blobStores = blobStores
            self.buildEntitlements = buildEntitlements
            self.buildQueue = buildQueue
            self.bulkRedirectsFreeLimitOverride = bulkRedirectsFreeLimitOverride
            self.cfZoneName = cfZoneName
            self.concurrentBuilds = concurrentBuilds
            self.cronJobsPerProject = cronJobsPerProject
            self.customEnvironmentsPerProject = customEnvironmentsPerProject
            self.edgeConfigs = edgeConfigs
            self.edgeConfigSize = edgeConfigSize
            self.edgeFunctionExecutionTimeoutMs = edgeFunctionExecutionTimeoutMs
            self.edgeFunctionMaxSizeBytes = edgeFunctionMaxSizeBytes
            self.elasticConcurrencyEnabled = elasticConcurrencyEnabled
            self.enableMessageboardPrivateBoards = enableMessageboardPrivateBoards
            self.flagsExplorerOverridesThreshold = flagsExplorerOverridesThreshold
            self.flagsExplorerUnlimitedOverrides = flagsExplorerUnlimitedOverrides
            self.imageOptimizationType = imageOptimizationType
            self.integrationStores = integrationStores
            self.kvDatabases = kvDatabases
            self.messageboardAttachmentBytes = messageboardAttachmentBytes
            self.messageboardBoards = messageboardBoards
            self.messageboardChannelsPerBoard = messageboardChannelsPerBoard
            self.messageboardMessages = messageboardMessages
            self.messageboardStoredAttachmentBytes = messageboardStoredAttachmentBytes
            self.microfrontendGroupsPerTeam = microfrontendGroupsPerTeam
            self.microfrontendProjectsPerGroup = microfrontendProjectsPerGroup
            self.nodeType = nodeType
            self.postgresDatabases = postgresDatabases
            self.security = security
            self.serverlessFunctionMaxDuration = serverlessFunctionMaxDuration
            self.serverlessFunctionMaxMemorySize = serverlessFunctionMaxMemorySize
        }
    }
}

extension Vercel.AuthUser {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SoftBlock: Hashable, Sendable, JSON.Coded {
        @Named("blockedAt")
        public var blockedAt: Double
        public var reason: Vercel.AuthUser.SoftBlock.Reason
        @Named("blockedDueToOverageType")
        public var blockedDueToOverageType: Vercel.AuthUser.SoftBlock.BlockedDueToOverageType?
        @Named("unpauseAt")
        public var unpauseAt: Double?

        public init(blockedAt: Double, reason: Vercel.AuthUser.SoftBlock.Reason, blockedDueToOverageType: Vercel.AuthUser.SoftBlock.BlockedDueToOverageType? = nil, unpauseAt: Double? = nil) {
            self.blockedAt = blockedAt
            self.reason = reason
            self.blockedDueToOverageType = blockedDueToOverageType
            self.unpauseAt = unpauseAt
        }
    }
}
