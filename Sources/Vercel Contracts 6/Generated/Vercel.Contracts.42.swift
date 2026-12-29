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

extension VercelContracts6.V11 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            func create(_ query: VercelContracts6.V11.Projects.Request.CreateQuery, _ request: VercelContracts6.V11.Projects.Request.Create) async throws(Vercel.Failure) -> Vercel.Projects2
        }
    }
}

extension VercelContracts6.V11.Projects: HTTP.Interface {}

extension VercelContracts6.V11.Projects.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v11/projects"
        HTTP.Query.form(VercelContracts6.V11.Projects.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts6.V11.Projects.Request.Create.self)
    }
}

extension VercelContracts6.V11.Projects {
    public enum Request {}
}

extension VercelContracts6.V11.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V11.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("enablePreviewFeedback")
        public var enablePreviewFeedback: Bool?
        @Named("enableProductionFeedback")
        public var enableProductionFeedback: Bool?
        public var expiration: VercelContracts6.V11.Projects.Request.Create.Expiration?
        @Named("previewDeploymentsDisabled")
        public var previewDeploymentsDisabled: Bool?
        @Named("previewDeploymentSuffix")
        public var previewDeploymentSuffix: String?
        @Named("buildCommand")
        public var buildCommand: String?
        @Named("commandForIgnoringBuildStep")
        public var commandForIgnoringBuildStep: String?
        @Named("devCommand")
        public var devCommand: String?
        @Named("environmentVariables")
        public var environmentVariables: [VercelContracts6.V11.Projects.Request.Create.EnvironmentVariables]?
        public var framework: JSON?
        @Named("gitRepository")
        public var gitRepository: VercelContracts6.V11.Projects.Request.Create.GitRepository?
        @Named("installCommand")
        public var installCommand: String?
        @Named("skipGitConnectDuringLink")
        public var skipGitConnectDuringLink: Bool?
        @Named("ssoProtection")
        public var ssoProtection: VercelContracts6.V11.Projects.Request.Create.SsoProtection?
        public var sandbox: Vercel.Sandbox2?
        @Named("outputDirectory")
        public var outputDirectory: String?
        @Named("publicSource")
        public var publicSource: Bool?
        @Named("rootDirectory")
        public var rootDirectory: String?
        @Named("serverlessFunctionRegion")
        public var serverlessFunctionRegion: String?
        @Named("serverlessFunctionZeroConfigFailover")
        public var serverlessFunctionZeroConfigFailover: Bool?
        @Named("oidcTokenConfig")
        public var oidcTokenConfig: Vercel.OidcTokenConfig2?
        @Named("enableAffectedProjectsDeployments")
        public var enableAffectedProjectsDeployments: Bool?
        @Named("resourceConfig")
        public var resourceConfig: VercelContracts6.V11.Projects.Request.Create.ResourceConfig?

        @inline(never)
        public init(
            name: String,
            enablePreviewFeedback: Bool? = nil,
            enableProductionFeedback: Bool? = nil,
            expiration: VercelContracts6.V11.Projects.Request.Create.Expiration? = nil,
            previewDeploymentsDisabled: Bool? = nil,
            previewDeploymentSuffix: String? = nil,
            buildCommand: String? = nil,
            commandForIgnoringBuildStep: String? = nil,
            devCommand: String? = nil,
            environmentVariables: [VercelContracts6.V11.Projects.Request.Create.EnvironmentVariables]? = nil,
            framework: JSON? = nil,
            gitRepository: VercelContracts6.V11.Projects.Request.Create.GitRepository? = nil,
            installCommand: String? = nil,
            skipGitConnectDuringLink: Bool? = nil,
            ssoProtection: VercelContracts6.V11.Projects.Request.Create.SsoProtection? = nil,
            sandbox: Vercel.Sandbox2? = nil,
            outputDirectory: String? = nil,
            publicSource: Bool? = nil,
            rootDirectory: String? = nil,
            serverlessFunctionRegion: String? = nil,
            serverlessFunctionZeroConfigFailover: Bool? = nil,
            oidcTokenConfig: Vercel.OidcTokenConfig2? = nil,
            enableAffectedProjectsDeployments: Bool? = nil,
            resourceConfig: VercelContracts6.V11.Projects.Request.Create.ResourceConfig? = nil
        ) {
            self.name = name
            self.enablePreviewFeedback = enablePreviewFeedback
            self.enableProductionFeedback = enableProductionFeedback
            self.expiration = expiration
            self.previewDeploymentsDisabled = previewDeploymentsDisabled
            self.previewDeploymentSuffix = previewDeploymentSuffix
            self.buildCommand = buildCommand
            self.commandForIgnoringBuildStep = commandForIgnoringBuildStep
            self.devCommand = devCommand
            self.environmentVariables = environmentVariables
            self.framework = framework
            self.gitRepository = gitRepository
            self.installCommand = installCommand
            self.skipGitConnectDuringLink = skipGitConnectDuringLink
            self.ssoProtection = ssoProtection
            self.sandbox = sandbox
            self.outputDirectory = outputDirectory
            self.publicSource = publicSource
            self.rootDirectory = rootDirectory
            self.serverlessFunctionRegion = serverlessFunctionRegion
            self.serverlessFunctionZeroConfigFailover = serverlessFunctionZeroConfigFailover
            self.oidcTokenConfig = oidcTokenConfig
            self.enableAffectedProjectsDeployments = enableAffectedProjectsDeployments
            self.resourceConfig = resourceConfig
        }
    }
}

extension VercelContracts6.V11.Projects.Request.Create.Expiration.Timeframe {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1-hour": ._1Hour
            case "1-day": ._1Day
            case "1-week": ._1Week
            case "2-week": ._2Week
            case "1-month": ._1Month
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1Hour: "1-hour"
        case ._1Day: "1-day"
        case ._1Week: "1-week"
        case ._2Week: "2-week"
        case ._1Month: "1-month"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V11.Projects.Request.Create.Expiration {
    public enum Timeframe: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1Hour
        case _1Day
        case _1Week
        case _2Week
        case _1Month
        case other(String)
    }
}

extension VercelContracts6.V11.Projects.Request.Create.EnvironmentVariables.Target.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "preview": .preview
            case "development": .development
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .preview: "preview"
        case .development: "development"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V11.Projects.Request.Create.EnvironmentVariables.Target.List {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "preview": .preview
            case "development": .development
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .preview: "preview"
        case .development: "development"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V11.Projects.Request.Create.EnvironmentVariables.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("production"), .string("preview"), .string("development")].contains(json) {
                    return .choice(try VercelContracts6.V11.Projects.Request.Create.EnvironmentVariables.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts6.V11.Projects.Request.Create.EnvironmentVariables.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try VercelContracts6.V11.Projects.Request.Create.EnvironmentVariables.Target.Choice.coder.json(value)
                case .list(let value): try JSON.Array(VercelContracts6.V11.Projects.Request.Create.EnvironmentVariables.Target.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V11.Projects.Request.Create.EnvironmentVariables.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case development
        case other(String)
    }
}

extension VercelContracts6.V11.Projects.Request.Create.EnvironmentVariables.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case development
        case other(String)
    }
}

extension VercelContracts6.V11.Projects.Request.Create.EnvironmentVariables.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "encrypted": .encrypted
            case "plain": .plain
            case "sensitive": .sensitive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .encrypted: "encrypted"
        case .plain: "plain"
        case .sensitive: "sensitive"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V11.Projects.Request.Create.EnvironmentVariables {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case choice(VercelContracts6.V11.Projects.Request.Create.EnvironmentVariables.Target.Choice)
        indirect case list([VercelContracts6.V11.Projects.Request.Create.EnvironmentVariables.Target.List])
        case other(JSON)
    }
}

extension VercelContracts6.V11.Projects.Request.Create.EnvironmentVariables {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case encrypted
        case plain
        case sensitive
        case other(String)
    }
}

extension VercelContracts6.V11.Projects.Request.Create.GitRepository.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "github": .github
            case "github-limited": .githubLimited
            case "gitlab": .gitlab
            case "bitbucket": .bitbucket
            case "vercel": .vercel
            case "cursor-origin": .cursorOrigin
            case "entire": .entire
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .github: "github"
        case .githubLimited: "github-limited"
        case .gitlab: "gitlab"
        case .bitbucket: "bitbucket"
        case .vercel: "vercel"
        case .cursorOrigin: "cursor-origin"
        case .entire: "entire"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V11.Projects.Request.Create.GitRepository {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case github
        case githubLimited
        case gitlab
        case bitbucket
        case vercel
        case cursorOrigin
        case entire
        case other(String)
    }
}

extension VercelContracts6.V11.Projects.Request.Create.SsoProtection.DeploymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "preview": .preview
            case "prod_deployment_urls_and_all_previews": .prodDeploymentUrlsAndAllPreviews
            case "all_except_custom_domains": .allExceptCustomDomains
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .preview: "preview"
        case .prodDeploymentUrlsAndAllPreviews: "prod_deployment_urls_and_all_previews"
        case .allExceptCustomDomains: "all_except_custom_domains"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V11.Projects.Request.Create.SsoProtection {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case allExceptCustomDomains
        case other(String)
    }
}

extension VercelContracts6.V11.Projects.Request.Create.ResourceConfig.BuildMachineType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "basic": .basic
            case "enhanced": .enhanced
            case "turbo": .turbo
            case "elastic": .elastic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .basic: "basic"
        case .enhanced: "enhanced"
        case .turbo: "turbo"
        case .elastic: "elastic"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V11.Projects.Request.Create.ResourceConfig.FunctionDefaultMemoryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard_legacy": .standardLegacy
            case "standard": .standard
            case "performance": .performance
            case "performance_xl": .performanceXl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standardLegacy: "standard_legacy"
        case .standard: "standard"
        case .performance: "performance"
        case .performanceXl: "performance_xl"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V11.Projects.Request.Create.ResourceConfig.BuildMachineSelection {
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

extension VercelContracts6.V11.Projects.Request.Create.ResourceConfig.BuildMachineElasticReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oom-failure": .oomFailure
            case "enospc-failure": .enospcFailure
            case "build-timeout-failure": .buildTimeoutFailure
            case "basic-floor": .basicFloor
            case "high-peak-memory": .highPeakMemory
            case "sustained-high-cpu": .sustainedHighCpu
            case "high-peak-disk": .highPeakDisk
            case "long-build-duration": .longBuildDuration
            case "short-build-duration": .shortBuildDuration
            case "low-utilization": .lowUtilization
            case "enterprise-floor": .enterpriseFloor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oomFailure: "oom-failure"
        case .enospcFailure: "enospc-failure"
        case .buildTimeoutFailure: "build-timeout-failure"
        case .basicFloor: "basic-floor"
        case .highPeakMemory: "high-peak-memory"
        case .sustainedHighCpu: "sustained-high-cpu"
        case .highPeakDisk: "high-peak-disk"
        case .longBuildDuration: "long-build-duration"
        case .shortBuildDuration: "short-build-duration"
        case .lowUtilization: "low-utilization"
        case .enterpriseFloor: "enterprise-floor"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V11.Projects.Request.Create.ResourceConfig {
    public enum BuildMachineType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case basic
        case enhanced
        case turbo
        case elastic
        case other(String)
    }
}

extension VercelContracts6.V11.Projects.Request.Create.ResourceConfig {
    public enum FunctionDefaultMemoryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standardLegacy
        case standard
        case performance
        case performanceXl
        case other(String)
    }
}

extension VercelContracts6.V11.Projects.Request.Create.ResourceConfig {
    public enum BuildMachineSelection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elastic
        case fixed
        case other(String)
    }
}

extension VercelContracts6.V11.Projects.Request.Create.ResourceConfig {
    public enum BuildMachineElasticReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oomFailure
        case enospcFailure
        case buildTimeoutFailure
        case basicFloor
        case highPeakMemory
        case sustainedHighCpu
        case highPeakDisk
        case longBuildDuration
        case shortBuildDuration
        case lowUtilization
        case enterpriseFloor
        case other(String)
    }
}

extension VercelContracts6.V11.Projects.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expiration: Hashable, Sendable, JSON.Coded {
        public var timeframe: VercelContracts6.V11.Projects.Request.Create.Expiration.Timeframe

        public init(timeframe: VercelContracts6.V11.Projects.Request.Create.Expiration.Timeframe) {
            self.timeframe = timeframe
        }
    }
}

extension VercelContracts6.V11.Projects.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentVariables: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var target: VercelContracts6.V11.Projects.Request.Create.EnvironmentVariables.Target
        public var value: String
        @Named("gitBranch")
        public var gitBranch: String?
        public var type: VercelContracts6.V11.Projects.Request.Create.EnvironmentVariables.TypeValue?

        public init(
            key: String,
            target: VercelContracts6.V11.Projects.Request.Create.EnvironmentVariables.Target,
            value: String,
            gitBranch: String? = nil,
            type: VercelContracts6.V11.Projects.Request.Create.EnvironmentVariables.TypeValue? = nil
        ) {
            self.key = key
            self.target = target
            self.value = value
            self.gitBranch = gitBranch
            self.type = type
        }
    }
}

extension VercelContracts6.V11.Projects.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitRepository: Hashable, Sendable, JSON.Coded {
        public var repo: String
        public var type: VercelContracts6.V11.Projects.Request.Create.GitRepository.TypeValue

        public init(repo: String, type: VercelContracts6.V11.Projects.Request.Create.GitRepository.TypeValue) {
            self.repo = repo
            self.type = type
        }
    }
}

extension VercelContracts6.V11.Projects.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SsoProtection: Hashable, Sendable, JSON.Coded {
        @Named("deploymentType")
        public var deploymentType: VercelContracts6.V11.Projects.Request.Create.SsoProtection.DeploymentType

        public init(deploymentType: VercelContracts6.V11.Projects.Request.Create.SsoProtection.DeploymentType) {
            self.deploymentType = deploymentType
        }
    }
}

extension VercelContracts6.V11.Projects.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceConfig: Hashable, Sendable, JSON.Coded {
        @Named("buildMachineType")
        public var buildMachineType: VercelContracts6.V11.Projects.Request.Create.ResourceConfig.BuildMachineType?
        public var fluid: Bool?
        @Named("functionDefaultRegions")
        public var functionDefaultRegions: [String]?
        @Named("functionDefaultTimeout")
        public var functionDefaultTimeout: Double?
        @Named("functionDefaultMemoryType")
        public var functionDefaultMemoryType: VercelContracts6.V11.Projects.Request.Create.ResourceConfig.FunctionDefaultMemoryType?
        @Named("functionZeroConfigFailover")
        public var functionZeroConfigFailover: Bool?
        @Named("elasticConcurrencyEnabled")
        public var elasticConcurrencyEnabled: Bool?
        @Named("buildMachineSelection")
        public var buildMachineSelection: VercelContracts6.V11.Projects.Request.Create.ResourceConfig.BuildMachineSelection?
        @Named("buildMachineElasticLastUpdated")
        public var buildMachineElasticLastUpdated: Double?
        @Named("buildMachineElasticReason")
        public var buildMachineElasticReason: VercelContracts6.V11.Projects.Request.Create.ResourceConfig.BuildMachineElasticReason?
        @Named("buildMachineElasticTransition")
        public var buildMachineElasticTransition: Vercel.BuildMachineElasticTransition?
        @Named("isNSNBDisabled")
        public var isNsnbDisabled: Bool?
        @Named("buildQueue")
        public var buildQueue: Vercel.BuildQueue?
        @Named("enableFunctionsBeta")
        public var enableFunctionsBeta: Bool?
        @Named("buildMachine")
        public var buildMachine: Vercel.BuildMachine?

        public init(
            buildMachineType: VercelContracts6.V11.Projects.Request.Create.ResourceConfig.BuildMachineType? = nil,
            fluid: Bool? = nil,
            functionDefaultRegions: [String]? = nil,
            functionDefaultTimeout: Double? = nil,
            functionDefaultMemoryType: VercelContracts6.V11.Projects.Request.Create.ResourceConfig.FunctionDefaultMemoryType? = nil,
            functionZeroConfigFailover: Bool? = nil,
            elasticConcurrencyEnabled: Bool? = nil,
            buildMachineSelection: VercelContracts6.V11.Projects.Request.Create.ResourceConfig.BuildMachineSelection? = nil,
            buildMachineElasticLastUpdated: Double? = nil,
            buildMachineElasticReason: VercelContracts6.V11.Projects.Request.Create.ResourceConfig.BuildMachineElasticReason? = nil,
            buildMachineElasticTransition: Vercel.BuildMachineElasticTransition? = nil,
            isNsnbDisabled: Bool? = nil,
            buildQueue: Vercel.BuildQueue? = nil,
            enableFunctionsBeta: Bool? = nil,
            buildMachine: Vercel.BuildMachine? = nil
        ) {
            self.buildMachineType = buildMachineType
            self.fluid = fluid
            self.functionDefaultRegions = functionDefaultRegions
            self.functionDefaultTimeout = functionDefaultTimeout
            self.functionDefaultMemoryType = functionDefaultMemoryType
            self.functionZeroConfigFailover = functionZeroConfigFailover
            self.elasticConcurrencyEnabled = elasticConcurrencyEnabled
            self.buildMachineSelection = buildMachineSelection
            self.buildMachineElasticLastUpdated = buildMachineElasticLastUpdated
            self.buildMachineElasticReason = buildMachineElasticReason
            self.buildMachineElasticTransition = buildMachineElasticTransition
            self.isNsnbDisabled = isNsnbDisabled
            self.buildQueue = buildQueue
            self.enableFunctionsBeta = enableFunctionsBeta
            self.buildMachine = buildMachine
        }
    }
}
