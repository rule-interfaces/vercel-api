import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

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
        public var appTokens: Vercel.AppTokens?
        @Named("backgroundColor")
        public var backgroundColor: String?
        @Named("clientUrl")
        public var clientUrl: String?
        @Named("connectionMethod")
        public var connectionMethod: String?
        @Named("createdBy")
        public var createdBy: Vercel.CreatedBy?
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
        public var managed: Vercel.Managed?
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
        public var updatedBy: Vercel.CreatedBy?
        @Named("userTokens")
        public var userTokens: Vercel.UserTokens?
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
            appTokens: Vercel.AppTokens? = nil,
            backgroundColor: String? = nil,
            clientUrl: String? = nil,
            connectionMethod: String? = nil,
            createdBy: Vercel.CreatedBy? = nil,
            creationMode: Vercel.ConnectConnectorCreateResult.CreationMode? = nil,
            defaultInstallationId: String? = nil,
            devsite: String? = nil,
            docsite: String? = nil,
            events: [String]? = nil,
            hasMcpEventDeliveries: Bool? = nil,
            icon: String? = nil,
            knownStale: Bool? = nil,
            managed: Vercel.Managed? = nil,
            mcpEventsUiVisibility: Vercel.ConnectConnectorCreateResult.McpEventsUiVisibility? = nil,
            redirectUri: String? = nil,
            reinstallAt: Double? = nil,
            serviceIcon: String? = nil,
            supportsManagedEjection: Bool? = nil,
            target: String? = nil,
            triggerDestinations: [Vercel.ConnectTriggerDestination]? = nil,
            triggers: Vercel.ConnectTriggerConfiguration? = nil,
            typeIcon: String? = nil,
            updatedBy: Vercel.CreatedBy? = nil,
            userTokens: Vercel.UserTokens? = nil,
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

extension Vercel.ConnectConnectorCreateResult {
    public enum CreationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managed
        case manual
        case other(String)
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
