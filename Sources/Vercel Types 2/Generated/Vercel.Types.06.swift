import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectConnectorCreateResult: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("displayName")
        public var displayName: String
        public var id: String
        public var name: String
        public var service: String
        @Named("supportedSubjectTypes")
        public var supportedSubjectTypes: [String]
        @Named("supportsIcon")
        public var supportsIcon: JSON
        @Named("supportsInstallation")
        public var supportsInstallation: Bool
        @Named("supportsRevocation")
        public var supportsRevocation: Bool
        @Named("supportsTriggers")
        public var supportsTriggers: Bool
        public var type: Vercel.ConnectConnectorCreateResult.TypeValue
        @Named("typeName")
        public var typeName: String
        public var uid: String
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("accentColor")
        public var accentColor: String?
        @Named("appTokens")
        public var appTokens: Vercel.ConnectConnectorCreateResult.AppTokens?
        @Named("backgroundColor")
        public var backgroundColor: String?
        @Named("clientUrl")
        public var clientUrl: String?
        @Named("connectionMethod")
        public var connectionMethod: String?
        @Named("createdBy")
        public var createdBy: Vercel.ConnectConnectorCreateResult.CreatedBy?
        @Named("creationMode")
        public var creationMode: Vercel.ConnectConnectorCreateResult.CreationMode?
        @Named("defaultInstallationId")
        public var defaultInstallationId: String?
        public var devsite: String?
        public var docsite: String?
        public var events: [String]?
        @Named("hasMcpEventDeliveries")
        public var hasMcpEventDeliveries: Bool?
        public var icon: String?
        @Named("knownStale")
        public var knownStale: Bool?
        public var managed: Vercel.ConnectConnectorCreateResult.Managed?
        @Named("mcpEventsUiVisibility")
        public var mcpEventsUiVisibility: Vercel.ConnectConnectorCreateResult.McpEventsUiVisibility?
        @Named("redirectUri")
        public var redirectUri: String?
        @Named("reinstallAt")
        public var reinstallAt: Double?
        @Named("serviceIcon")
        public var serviceIcon: String?
        @Named("supportsManagedEjection")
        public var supportsManagedEjection: Bool?
        public var target: String?
        @Named("triggerDestinations")
        public var triggerDestinations: [Vercel.ConnectTriggerDestination]?
        public var triggers: Vercel.ConnectTriggerConfiguration?
        @Named("typeIcon")
        public var typeIcon: String?
        @Named("updatedBy")
        public var updatedBy: Vercel.ConnectConnectorCreateResult.UpdatedBy?
        @Named("userTokens")
        public var userTokens: Vercel.ConnectConnectorCreateResult.UserTokens?
        public var website: String?

        @inline(never)
        public init(
            createdAt: Double,
            displayName: String,
            id: String,
            name: String,
            service: String,
            supportedSubjectTypes: [String],
            supportsIcon: JSON,
            supportsInstallation: Bool,
            supportsRevocation: Bool,
            supportsTriggers: Bool,
            type: Vercel.ConnectConnectorCreateResult.TypeValue,
            typeName: String,
            uid: String,
            updatedAt: Double,
            accentColor: String? = nil,
            appTokens: Vercel.ConnectConnectorCreateResult.AppTokens? = nil,
            backgroundColor: String? = nil,
            clientUrl: String? = nil,
            connectionMethod: String? = nil,
            createdBy: Vercel.ConnectConnectorCreateResult.CreatedBy? = nil,
            creationMode: Vercel.ConnectConnectorCreateResult.CreationMode? = nil,
            defaultInstallationId: String? = nil,
            devsite: String? = nil,
            docsite: String? = nil,
            events: [String]? = nil,
            hasMcpEventDeliveries: Bool? = nil,
            icon: String? = nil,
            knownStale: Bool? = nil,
            managed: Vercel.ConnectConnectorCreateResult.Managed? = nil,
            mcpEventsUiVisibility: Vercel.ConnectConnectorCreateResult.McpEventsUiVisibility? = nil,
            redirectUri: String? = nil,
            reinstallAt: Double? = nil,
            serviceIcon: String? = nil,
            supportsManagedEjection: Bool? = nil,
            target: String? = nil,
            triggerDestinations: [Vercel.ConnectTriggerDestination]? = nil,
            triggers: Vercel.ConnectTriggerConfiguration? = nil,
            typeIcon: String? = nil,
            updatedBy: Vercel.ConnectConnectorCreateResult.UpdatedBy? = nil,
            userTokens: Vercel.ConnectConnectorCreateResult.UserTokens? = nil,
            website: String? = nil
        ) {
            self.createdAt = createdAt
            self.displayName = displayName
            self.id = id
            self.name = name
            self.service = service
            self.supportedSubjectTypes = supportedSubjectTypes
            self.supportsIcon = supportsIcon
            self.supportsInstallation = supportsInstallation
            self.supportsRevocation = supportsRevocation
            self.supportsTriggers = supportsTriggers
            self.type = type
            self.typeName = typeName
            self.uid = uid
            self.updatedAt = updatedAt
            self.accentColor = accentColor
            self.appTokens = appTokens
            self.backgroundColor = backgroundColor
            self.clientUrl = clientUrl
            self.connectionMethod = connectionMethod
            self.createdBy = createdBy
            self.creationMode = creationMode
            self.defaultInstallationId = defaultInstallationId
            self.devsite = devsite
            self.docsite = docsite
            self.events = events
            self.hasMcpEventDeliveries = hasMcpEventDeliveries
            self.icon = icon
            self.knownStale = knownStale
            self.managed = managed
            self.mcpEventsUiVisibility = mcpEventsUiVisibility
            self.redirectUri = redirectUri
            self.reinstallAt = reinstallAt
            self.serviceIcon = serviceIcon
            self.supportsManagedEjection = supportsManagedEjection
            self.target = target
            self.triggerDestinations = triggerDestinations
            self.triggers = triggers
            self.typeIcon = typeIcon
            self.updatedBy = updatedBy
            self.userTokens = userTokens
            self.website = website
        }
    }
}

extension Vercel.ConnectConnectorCreateResult.CreatedBy.App.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ConnectConnectorCreateResult.CreatedBy.App {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension Vercel.ConnectConnectorCreateResult.CreatedBy.User.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ConnectConnectorCreateResult.CreatedBy.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Vercel.ConnectConnectorCreateResult.CreatedBy.Project.Environment.Choice {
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

extension Vercel.ConnectConnectorCreateResult.CreatedBy.Project.Environment {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try Vercel.ConnectConnectorCreateResult.CreatedBy.Project.Environment.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try Vercel.ConnectConnectorCreateResult.CreatedBy.Project.Environment.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.ConnectConnectorCreateResult.CreatedBy.Project.Environment {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension Vercel.ConnectConnectorCreateResult.CreatedBy.Project.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ConnectConnectorCreateResult.CreatedBy.Project {
    public enum Environment: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(Vercel.ConnectConnectorCreateResult.CreatedBy.Project.Environment.Choice)
        case other(JSON)
    }
}

extension Vercel.ConnectConnectorCreateResult.CreatedBy.Project {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case project
    }
}

extension Vercel.ConnectConnectorCreateResult.CreatedBy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("project") { return .project(try Vercel.ConnectConnectorCreateResult.CreatedBy.Project.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("app") { return .app(try Vercel.ConnectConnectorCreateResult.CreatedBy.App.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("user") { return .user(try Vercel.ConnectConnectorCreateResult.CreatedBy.User.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .app(let value): try Vercel.ConnectConnectorCreateResult.CreatedBy.App.coder.json(value)
                case .user(let value): try Vercel.ConnectConnectorCreateResult.CreatedBy.User.coder.json(value)
                case .project(let value): try Vercel.ConnectConnectorCreateResult.CreatedBy.Project.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.ConnectConnectorCreateResult.CreatedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Vercel.ConnectConnectorCreateResult.CreatedBy.App.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .app
        }

        private init(id: String, type: Vercel.ConnectConnectorCreateResult.CreatedBy.App.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Vercel.ConnectConnectorCreateResult.CreatedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Vercel.ConnectConnectorCreateResult.CreatedBy.User.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .user
        }

        private init(id: String, type: Vercel.ConnectConnectorCreateResult.CreatedBy.User.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Vercel.ConnectConnectorCreateResult.CreatedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var environment: Vercel.ConnectConnectorCreateResult.CreatedBy.Project.Environment
        public var id: String
        public let type: Vercel.ConnectConnectorCreateResult.CreatedBy.Project.TypeValue

        public init(environment: Vercel.ConnectConnectorCreateResult.CreatedBy.Project.Environment, id: String) {
            self.environment = environment
            self.id = id
            self.type = .project
        }

        private init(environment: Vercel.ConnectConnectorCreateResult.CreatedBy.Project.Environment, id: String, type: Vercel.ConnectConnectorCreateResult.CreatedBy.Project.TypeValue) {
            self.environment = environment
            self.id = id
            self.type = type
        }
    }
}

extension Vercel.ConnectConnectorCreateResult.CreationMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "managed": .managed
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .managed: "managed"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension Vercel.ConnectConnectorCreateResult.McpEventsUiVisibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "hide": .hide
            case "show": .show
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .hide: "hide"
        case .show: "show"
        case .other(let value): value
        }
    }
}

extension Vercel.ConnectConnectorCreateResult.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api-key": .apiKey
            case "aws-oidc": .awsOidc
            case "custom": .custom
            case "discord": .discord
            case "github": .github
            case "linear": .linear
            case "linq": .linq
            case "microsoft-entra": .microsoftEntra
            case "microsoft-teams": .microsoftTeams
            case "oauth": .oauth
            case "photon": .photon
            case "salesforce": .salesforce
            case "sendblue": .sendblue
            case "slack": .slack
            case "snowflake": .snowflake
            case "snowflake-wif": .snowflakeWif
            case "stripe-api-key": .stripeApiKey
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiKey: "api-key"
        case .awsOidc: "aws-oidc"
        case .custom: "custom"
        case .discord: "discord"
        case .github: "github"
        case .linear: "linear"
        case .linq: "linq"
        case .microsoftEntra: "microsoft-entra"
        case .microsoftTeams: "microsoft-teams"
        case .oauth: "oauth"
        case .photon: "photon"
        case .salesforce: "salesforce"
        case .sendblue: "sendblue"
        case .slack: "slack"
        case .snowflake: "snowflake"
        case .snowflakeWif: "snowflake-wif"
        case .stripeApiKey: "stripe-api-key"
        case .other(let value): value
        }
    }
}

extension Vercel.ConnectConnectorCreateResult.UpdatedBy.App.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ConnectConnectorCreateResult.UpdatedBy.App {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension Vercel.ConnectConnectorCreateResult.UpdatedBy.User.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ConnectConnectorCreateResult.UpdatedBy.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Vercel.ConnectConnectorCreateResult.UpdatedBy.Project.Environment.Choice {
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

extension Vercel.ConnectConnectorCreateResult.UpdatedBy.Project.Environment {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try Vercel.ConnectConnectorCreateResult.UpdatedBy.Project.Environment.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try Vercel.ConnectConnectorCreateResult.UpdatedBy.Project.Environment.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.ConnectConnectorCreateResult.UpdatedBy.Project.Environment {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension Vercel.ConnectConnectorCreateResult.UpdatedBy.Project.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ConnectConnectorCreateResult.UpdatedBy.Project {
    public enum Environment: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(Vercel.ConnectConnectorCreateResult.UpdatedBy.Project.Environment.Choice)
        case other(JSON)
    }
}

extension Vercel.ConnectConnectorCreateResult.UpdatedBy.Project {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case project
    }
}

extension Vercel.ConnectConnectorCreateResult.UpdatedBy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("project") { return .project(try Vercel.ConnectConnectorCreateResult.UpdatedBy.Project.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("app") { return .app(try Vercel.ConnectConnectorCreateResult.UpdatedBy.App.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("user") { return .user(try Vercel.ConnectConnectorCreateResult.UpdatedBy.User.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .app(let value): try Vercel.ConnectConnectorCreateResult.UpdatedBy.App.coder.json(value)
                case .user(let value): try Vercel.ConnectConnectorCreateResult.UpdatedBy.User.coder.json(value)
                case .project(let value): try Vercel.ConnectConnectorCreateResult.UpdatedBy.Project.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.ConnectConnectorCreateResult.UpdatedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Vercel.ConnectConnectorCreateResult.UpdatedBy.App.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .app
        }

        private init(id: String, type: Vercel.ConnectConnectorCreateResult.UpdatedBy.App.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Vercel.ConnectConnectorCreateResult.UpdatedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Vercel.ConnectConnectorCreateResult.UpdatedBy.User.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .user
        }

        private init(id: String, type: Vercel.ConnectConnectorCreateResult.UpdatedBy.User.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Vercel.ConnectConnectorCreateResult.UpdatedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var environment: Vercel.ConnectConnectorCreateResult.UpdatedBy.Project.Environment
        public var id: String
        public let type: Vercel.ConnectConnectorCreateResult.UpdatedBy.Project.TypeValue

        public init(environment: Vercel.ConnectConnectorCreateResult.UpdatedBy.Project.Environment, id: String) {
            self.environment = environment
            self.id = id
            self.type = .project
        }

        private init(environment: Vercel.ConnectConnectorCreateResult.UpdatedBy.Project.Environment, id: String, type: Vercel.ConnectConnectorCreateResult.UpdatedBy.Project.TypeValue) {
            self.environment = environment
            self.id = id
            self.type = type
        }
    }
}

extension Vercel.ConnectConnectorCreateResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppTokens: Hashable, Sendable, JSON.Coded {
        @Named("crossInstallation")
        public var crossInstallation: Bool
        @Named("isStaticCredential")
        public var isStaticCredential: Bool
        @Named("supportsRefinement")
        public var supportsRefinement: Bool
        @Named("permissionsUrl")
        public var permissionsUrl: String?
        @Named("requiresReinstallation")
        public var requiresReinstallation: Bool?
        public var scopes: [String]?
        @Named("supportedAuthorizationDetails")
        public var supportedAuthorizationDetails: [String]?
        @Named("supportsResources")
        public var supportsResources: Bool?

        public init(
            crossInstallation: Bool,
            isStaticCredential: Bool,
            supportsRefinement: Bool,
            permissionsUrl: String? = nil,
            requiresReinstallation: Bool? = nil,
            scopes: [String]? = nil,
            supportedAuthorizationDetails: [String]? = nil,
            supportsResources: Bool? = nil
        ) {
            self.crossInstallation = crossInstallation
            self.isStaticCredential = isStaticCredential
            self.supportsRefinement = supportsRefinement
            self.permissionsUrl = permissionsUrl
            self.requiresReinstallation = requiresReinstallation
            self.scopes = scopes
            self.supportedAuthorizationDetails = supportedAuthorizationDetails
            self.supportsResources = supportsResources
        }
    }
}

extension Vercel.ConnectConnectorCreateResult {
    public enum CreatedBy: Hashable, Sendable, JSON.Coded {
        indirect case app(Vercel.ConnectConnectorCreateResult.CreatedBy.App)
        indirect case user(Vercel.ConnectConnectorCreateResult.CreatedBy.User)
        indirect case project(Vercel.ConnectConnectorCreateResult.CreatedBy.Project)
        case other(JSON)
    }
}

extension Vercel.ConnectConnectorCreateResult {
    public enum CreationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managed
        case manual
        case other(String)
    }
}

extension Vercel.ConnectConnectorCreateResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Managed: Hashable, Sendable, JSON.Coded {
        public var sync: Bool?

        public init(sync: Bool? = nil) {
            self.sync = sync
        }
    }
}

extension Vercel.ConnectConnectorCreateResult {
    public enum McpEventsUiVisibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case hide
        case show
        case other(String)
    }
}

extension Vercel.ConnectConnectorCreateResult {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiKey
        case awsOidc
        case custom
        case discord
        case github
        case linear
        case linq
        case microsoftEntra
        case microsoftTeams
        case oauth
        case photon
        case salesforce
        case sendblue
        case slack
        case snowflake
        case snowflakeWif
        case stripeApiKey
        case other(String)
    }
}

extension Vercel.ConnectConnectorCreateResult {
    public enum UpdatedBy: Hashable, Sendable, JSON.Coded {
        indirect case app(Vercel.ConnectConnectorCreateResult.UpdatedBy.App)
        indirect case user(Vercel.ConnectConnectorCreateResult.UpdatedBy.User)
        indirect case project(Vercel.ConnectConnectorCreateResult.UpdatedBy.Project)
        case other(JSON)
    }
}

extension Vercel.ConnectConnectorCreateResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserTokens: Hashable, Sendable, JSON.Coded {
        @Named("crossInstallation")
        public var crossInstallation: Bool
        @Named("isStaticCredential")
        public var isStaticCredential: Bool
        @Named("supportsRefinement")
        public var supportsRefinement: Bool
        @Named("manualCredentialInput")
        public var manualCredentialInput: Bool?
        public var scopes: [String]?
        @Named("supportedAuthorizationDetails")
        public var supportedAuthorizationDetails: [String]?
        @Named("supportsResources")
        public var supportsResources: Bool?

        public init(
            crossInstallation: Bool,
            isStaticCredential: Bool,
            supportsRefinement: Bool,
            manualCredentialInput: Bool? = nil,
            scopes: [String]? = nil,
            supportedAuthorizationDetails: [String]? = nil,
            supportsResources: Bool? = nil
        ) {
            self.crossInstallation = crossInstallation
            self.isStaticCredential = isStaticCredential
            self.supportsRefinement = supportsRefinement
            self.manualCredentialInput = manualCredentialInput
            self.scopes = scopes
            self.supportedAuthorizationDetails = supportedAuthorizationDetails
            self.supportsResources = supportsResources
        }
    }
}
