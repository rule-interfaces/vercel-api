import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts12.V11.Projects {
    public enum Request {}
}

extension VercelContracts12.V11.Projects.Request {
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

extension VercelContracts12.V11.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("enablePreviewFeedback")
        public var enablePreviewFeedback: Bool?
        @Named("enableProductionFeedback")
        public var enableProductionFeedback: Bool?
        public var expiration: VercelContracts12.V11.Projects.Request.Create.Expiration?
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
        public var environmentVariables: [VercelContracts12.V11.Projects.Request.Create.EnvironmentVariables]?
        public var framework: JSON?
        @Named("gitRepository")
        public var gitRepository: VercelContracts12.V11.Projects.Request.Create.GitRepository?
        @Named("installCommand")
        public var installCommand: String?
        @Named("skipGitConnectDuringLink")
        public var skipGitConnectDuringLink: Bool?
        @Named("ssoProtection")
        public var ssoProtection: VercelContracts12.V11.Projects.Request.Create.SsoProtection?
        public var sandbox: VercelContracts12.V11.Projects.Request.Create.Sandbox?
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
        public var oidcTokenConfig: VercelContracts12.V11.Projects.Request.Create.OidcTokenConfig?
        @Named("enableAffectedProjectsDeployments")
        public var enableAffectedProjectsDeployments: Bool?
        @Named("resourceConfig")
        public var resourceConfig: VercelContracts12.V11.Projects.Request.Create.ResourceConfig?

        @inline(never)
        public init(
            name: String,
            enablePreviewFeedback: Bool? = nil,
            enableProductionFeedback: Bool? = nil,
            expiration: VercelContracts12.V11.Projects.Request.Create.Expiration? = nil,
            previewDeploymentsDisabled: Bool? = nil,
            previewDeploymentSuffix: String? = nil,
            buildCommand: String? = nil,
            commandForIgnoringBuildStep: String? = nil,
            devCommand: String? = nil,
            environmentVariables: [VercelContracts12.V11.Projects.Request.Create.EnvironmentVariables]? = nil,
            framework: JSON? = nil,
            gitRepository: VercelContracts12.V11.Projects.Request.Create.GitRepository? = nil,
            installCommand: String? = nil,
            skipGitConnectDuringLink: Bool? = nil,
            ssoProtection: VercelContracts12.V11.Projects.Request.Create.SsoProtection? = nil,
            sandbox: VercelContracts12.V11.Projects.Request.Create.Sandbox? = nil,
            outputDirectory: String? = nil,
            publicSource: Bool? = nil,
            rootDirectory: String? = nil,
            serverlessFunctionRegion: String? = nil,
            serverlessFunctionZeroConfigFailover: Bool? = nil,
            oidcTokenConfig: VercelContracts12.V11.Projects.Request.Create.OidcTokenConfig? = nil,
            enableAffectedProjectsDeployments: Bool? = nil,
            resourceConfig: VercelContracts12.V11.Projects.Request.Create.ResourceConfig? = nil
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

extension VercelContracts12.V11.Projects.Request.Create.Expiration.Timeframe {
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

extension VercelContracts12.V11.Projects.Request.Create.Expiration {
    public enum Timeframe: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1Hour
        case _1Day
        case _1Week
        case _2Week
        case _1Month
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Request.Create.EnvironmentVariables.Target.Choice {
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

extension VercelContracts12.V11.Projects.Request.Create.EnvironmentVariables.Target.List {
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

extension VercelContracts12.V11.Projects.Request.Create.EnvironmentVariables.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("production"), .string("preview"), .string("development")].contains(json) {
                    return .choice(try VercelContracts12.V11.Projects.Request.Create.EnvironmentVariables.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts12.V11.Projects.Request.Create.EnvironmentVariables.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try VercelContracts12.V11.Projects.Request.Create.EnvironmentVariables.Target.Choice.coder.json(value)
                case .list(let value): try JSON.Array(VercelContracts12.V11.Projects.Request.Create.EnvironmentVariables.Target.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Request.Create.EnvironmentVariables.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case development
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Request.Create.EnvironmentVariables.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case development
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Request.Create.EnvironmentVariables.TypeValue {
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

extension VercelContracts12.V11.Projects.Request.Create.EnvironmentVariables {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case choice(VercelContracts12.V11.Projects.Request.Create.EnvironmentVariables.Target.Choice)
        indirect case list([VercelContracts12.V11.Projects.Request.Create.EnvironmentVariables.Target.List])
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Request.Create.EnvironmentVariables {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case encrypted
        case plain
        case sensitive
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Request.Create.GitRepository.TypeValue {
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

extension VercelContracts12.V11.Projects.Request.Create.GitRepository {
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

extension VercelContracts12.V11.Projects.Request.Create.SsoProtection.DeploymentType {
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

extension VercelContracts12.V11.Projects.Request.Create.SsoProtection {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case allExceptCustomDomains
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Request.Create.Sandbox.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "iad1": .iad1
            case "sfo1": .sfo1
            case "cle1": .cle1
            case "cdg1": .cdg1
            case "fra1": .fra1
            case "arn1": .arn1
            case "sin1": .sin1
            case "pdx1": .pdx1
            case "lhr1": .lhr1
            case "icn1": .icn1
            case "bom1": .bom1
            case "cpt1": .cpt1
            case "dub1": .dub1
            case "gru1": .gru1
            case "hkg1": .hkg1
            case "syd1": .syd1
            case "yul1": .yul1
            case "hnd1": .hnd1
            case "kix1": .kix1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .iad1: "iad1"
        case .sfo1: "sfo1"
        case .cle1: "cle1"
        case .cdg1: "cdg1"
        case .fra1: "fra1"
        case .arn1: "arn1"
        case .sin1: "sin1"
        case .pdx1: "pdx1"
        case .lhr1: "lhr1"
        case .icn1: "icn1"
        case .bom1: "bom1"
        case .cpt1: "cpt1"
        case .dub1: "dub1"
        case .gru1: "gru1"
        case .hkg1: "hkg1"
        case .syd1: "syd1"
        case .yul1: "yul1"
        case .hnd1: "hnd1"
        case .kix1: "kix1"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Request.Create.Sandbox.FailoverRegions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "iad1": .iad1
            case "sfo1": .sfo1
            case "cle1": .cle1
            case "cdg1": .cdg1
            case "fra1": .fra1
            case "arn1": .arn1
            case "sin1": .sin1
            case "pdx1": .pdx1
            case "lhr1": .lhr1
            case "icn1": .icn1
            case "bom1": .bom1
            case "cpt1": .cpt1
            case "dub1": .dub1
            case "gru1": .gru1
            case "hkg1": .hkg1
            case "syd1": .syd1
            case "yul1": .yul1
            case "hnd1": .hnd1
            case "kix1": .kix1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .iad1: "iad1"
        case .sfo1: "sfo1"
        case .cle1: "cle1"
        case .cdg1: "cdg1"
        case .fra1: "fra1"
        case .arn1: "arn1"
        case .sin1: "sin1"
        case .pdx1: "pdx1"
        case .lhr1: "lhr1"
        case .icn1: "icn1"
        case .bom1: "bom1"
        case .cpt1: "cpt1"
        case .dub1: "dub1"
        case .gru1: "gru1"
        case .hkg1: "hkg1"
        case .syd1: "syd1"
        case .yul1: "yul1"
        case .hnd1: "hnd1"
        case .kix1: "kix1"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Request.Create.Sandbox {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case iad1
        case sfo1
        case cle1
        case cdg1
        case fra1
        case arn1
        case sin1
        case pdx1
        case lhr1
        case icn1
        case bom1
        case cpt1
        case dub1
        case gru1
        case hkg1
        case syd1
        case yul1
        case hnd1
        case kix1
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Request.Create.Sandbox {
    public enum FailoverRegions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case iad1
        case sfo1
        case cle1
        case cdg1
        case fra1
        case arn1
        case sin1
        case pdx1
        case lhr1
        case icn1
        case bom1
        case cpt1
        case dub1
        case gru1
        case hkg1
        case syd1
        case yul1
        case hnd1
        case kix1
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Request.Create.OidcTokenConfig.IssuerMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "global": .global
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "team"
        case .global: "global"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Request.Create.OidcTokenConfig {
    public enum IssuerMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case global
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildMachineType {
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

extension VercelContracts12.V11.Projects.Request.Create.ResourceConfig.FunctionDefaultMemoryType {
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

extension VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildMachineSelection {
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

extension VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildMachineElasticReason {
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

extension VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildMachineElasticTransition.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "upgrade": .upgrade
            case "downgrade": .downgrade
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .upgrade: "upgrade"
        case .downgrade: "downgrade"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildMachineElasticTransition {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case upgrade
        case downgrade
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildQueue.Configuration {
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

extension VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildQueue {
    public enum Configuration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skipNamespaceQueue
        case waitForNamespaceQueue
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildMachine.Architecture {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "x86_64": .x8664
            case "arm64": .arm64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .x8664: "x86_64"
        case .arm64: "arm64"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildMachine {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case x8664
        case arm64
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Request.Create.ResourceConfig {
    public enum BuildMachineType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case basic
        case enhanced
        case turbo
        case elastic
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Request.Create.ResourceConfig {
    public enum FunctionDefaultMemoryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standardLegacy
        case standard
        case performance
        case performanceXl
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Request.Create.ResourceConfig {
    public enum BuildMachineSelection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elastic
        case fixed
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Request.Create.ResourceConfig {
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

extension VercelContracts12.V11.Projects.Request.Create.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildMachineElasticTransition: Hashable, Sendable, JSON.Coded {
        public var at: Double
        public var direction: VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildMachineElasticTransition.Direction
        @Named("algorithmVersion")
        public var algorithmVersion: String

        public init(at: Double, direction: VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildMachineElasticTransition.Direction, algorithmVersion: String) {
            self.at = at
            self.direction = direction
            self.algorithmVersion = algorithmVersion
        }
    }
}

extension VercelContracts12.V11.Projects.Request.Create.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildQueue: Hashable, Sendable, JSON.Coded {
        public var configuration: VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildQueue.Configuration?

        public init(configuration: VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildQueue.Configuration? = nil) {
            self.configuration = configuration
        }
    }
}

extension VercelContracts12.V11.Projects.Request.Create.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildMachine: Hashable, Sendable, JSON.Coded {
        public var architecture: VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildMachine.Architecture?

        public init(architecture: VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildMachine.Architecture? = nil) {
            self.architecture = architecture
        }
    }
}

extension VercelContracts12.V11.Projects.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expiration: Hashable, Sendable, JSON.Coded {
        public var timeframe: VercelContracts12.V11.Projects.Request.Create.Expiration.Timeframe

        public init(timeframe: VercelContracts12.V11.Projects.Request.Create.Expiration.Timeframe) {
            self.timeframe = timeframe
        }
    }
}

extension VercelContracts12.V11.Projects.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentVariables: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var target: VercelContracts12.V11.Projects.Request.Create.EnvironmentVariables.Target
        public var value: String
        @Named("gitBranch")
        public var gitBranch: String?
        public var type: VercelContracts12.V11.Projects.Request.Create.EnvironmentVariables.TypeValue?

        public init(
            key: String,
            target: VercelContracts12.V11.Projects.Request.Create.EnvironmentVariables.Target,
            value: String,
            gitBranch: String? = nil,
            type: VercelContracts12.V11.Projects.Request.Create.EnvironmentVariables.TypeValue? = nil
        ) {
            self.key = key
            self.target = target
            self.value = value
            self.gitBranch = gitBranch
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitRepository: Hashable, Sendable, JSON.Coded {
        public var repo: String
        public var type: VercelContracts12.V11.Projects.Request.Create.GitRepository.TypeValue

        public init(repo: String, type: VercelContracts12.V11.Projects.Request.Create.GitRepository.TypeValue) {
            self.repo = repo
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SsoProtection: Hashable, Sendable, JSON.Coded {
        @Named("deploymentType")
        public var deploymentType: VercelContracts12.V11.Projects.Request.Create.SsoProtection.DeploymentType

        public init(deploymentType: VercelContracts12.V11.Projects.Request.Create.SsoProtection.DeploymentType) {
            self.deploymentType = deploymentType
        }
    }
}

extension VercelContracts12.V11.Projects.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sandbox: Hashable, Sendable, JSON.Coded {
        public var region: VercelContracts12.V11.Projects.Request.Create.Sandbox.Region?
        @Named("failoverRegions")
        public var failoverRegions: [VercelContracts12.V11.Projects.Request.Create.Sandbox.FailoverRegions]?

        public init(region: VercelContracts12.V11.Projects.Request.Create.Sandbox.Region? = nil, failoverRegions: [VercelContracts12.V11.Projects.Request.Create.Sandbox.FailoverRegions]? = nil) {
            self.region = region
            self.failoverRegions = failoverRegions
        }
    }
}

extension VercelContracts12.V11.Projects.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcTokenConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        @Named("issuerMode")
        public var issuerMode: VercelContracts12.V11.Projects.Request.Create.OidcTokenConfig.IssuerMode?

        public init(enabled: Bool? = nil, issuerMode: VercelContracts12.V11.Projects.Request.Create.OidcTokenConfig.IssuerMode? = nil) {
            self.enabled = enabled
            self.issuerMode = issuerMode
        }
    }
}

extension VercelContracts12.V11.Projects.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceConfig: Hashable, Sendable, JSON.Coded {
        @Named("buildMachineType")
        public var buildMachineType: VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildMachineType?
        public var fluid: Bool?
        @Named("functionDefaultRegions")
        public var functionDefaultRegions: [String]?
        @Named("functionDefaultTimeout")
        public var functionDefaultTimeout: Double?
        @Named("functionDefaultMemoryType")
        public var functionDefaultMemoryType: VercelContracts12.V11.Projects.Request.Create.ResourceConfig.FunctionDefaultMemoryType?
        @Named("functionZeroConfigFailover")
        public var functionZeroConfigFailover: Bool?
        @Named("elasticConcurrencyEnabled")
        public var elasticConcurrencyEnabled: Bool?
        @Named("buildMachineSelection")
        public var buildMachineSelection: VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildMachineSelection?
        @Named("buildMachineElasticLastUpdated")
        public var buildMachineElasticLastUpdated: Double?
        @Named("buildMachineElasticReason")
        public var buildMachineElasticReason: VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildMachineElasticReason?
        @Named("buildMachineElasticTransition")
        public var buildMachineElasticTransition: VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildMachineElasticTransition?
        @Named("isNSNBDisabled")
        public var isNsnbDisabled: Bool?
        @Named("buildQueue")
        public var buildQueue: VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildQueue?
        @Named("enableFunctionsBeta")
        public var enableFunctionsBeta: Bool?
        @Named("buildMachine")
        public var buildMachine: VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildMachine?

        public init(
            buildMachineType: VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildMachineType? = nil,
            fluid: Bool? = nil,
            functionDefaultRegions: [String]? = nil,
            functionDefaultTimeout: Double? = nil,
            functionDefaultMemoryType: VercelContracts12.V11.Projects.Request.Create.ResourceConfig.FunctionDefaultMemoryType? = nil,
            functionZeroConfigFailover: Bool? = nil,
            elasticConcurrencyEnabled: Bool? = nil,
            buildMachineSelection: VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildMachineSelection? = nil,
            buildMachineElasticLastUpdated: Double? = nil,
            buildMachineElasticReason: VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildMachineElasticReason? = nil,
            buildMachineElasticTransition: VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildMachineElasticTransition? = nil,
            isNsnbDisabled: Bool? = nil,
            buildQueue: VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildQueue? = nil,
            enableFunctionsBeta: Bool? = nil,
            buildMachine: VercelContracts12.V11.Projects.Request.Create.ResourceConfig.BuildMachine? = nil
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
