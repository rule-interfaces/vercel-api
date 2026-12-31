public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_1
public import Vercel_Types_2
public import Vercel_Types_3

extension VercelContracts3.V1.Installations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            var secrets: VercelContracts3.V1.Installations.Resources.Secrets { get }
            var experimentation: VercelContracts3.V1.Installations.Resources.Experimentation { get }
            func list(integrationConfigurationId: String) async throws(Vercel.Failure) -> VercelContracts3.V1.Installations.Resources.Reply.List
            func get(integrationConfigurationId: String, resourceId: String) async throws(Vercel.Failure) -> VercelContracts3.V1.Installations.Resources.Reply.Get
            func replace(integrationConfigurationId: String, resourceId: String, _ request: VercelContracts3.V1.Installations.Resources.Request.Replace) async throws(Vercel.Failure) -> Vercel.NewTeam
            func update(integrationConfigurationId: String, resourceId: String, _ request: VercelContracts3.V1.Installations.Resources.Request.Update) async throws(Vercel.Failure) -> Vercel.NewTeam
            func delete(integrationConfigurationId: String, resourceId: String) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts3.V1.Installations.Resources: HTTP.Interface {}

extension VercelContracts3.V1.Installations.Resources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/installations"
        \.integrationConfigurationId
        "resources"
    }
}

extension VercelContracts3.V1.Installations.Resources.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/installations"
        \.integrationConfigurationId
        "resources"
        \.resourceId
    }
}

extension VercelContracts3.V1.Installations.Resources.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/installations"
        \.integrationConfigurationId
        "resources"
        \.resourceId
        HTTP.Body.json(VercelContracts3.V1.Installations.Resources.Request.Replace.self)
    }
}

extension VercelContracts3.V1.Installations.Resources.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/installations"
        \.integrationConfigurationId
        "resources"
        \.resourceId
        HTTP.Body.json(VercelContracts3.V1.Installations.Resources.Request.Update.self)
    }
}

extension VercelContracts3.V1.Installations.Resources.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/installations"
        \.integrationConfigurationId
        "resources"
        \.resourceId
    }
}

extension VercelContracts3.V1.Installations.Resources {
    public enum Request {}
}

extension VercelContracts3.V1.Installations.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("productId")
        public var productId: String
        public var name: String
        public var status: VercelContracts3.V1.Installations.Resources.Request.Replace.Status
        public var ownership: VercelContracts3.V1.Installations.Resources.Request.Replace.Ownership?
        public var metadata: JSON?
        @Named("billingPlan")
        public var billingPlan: Vercel.BillingPlan?
        public var notification: VercelContracts3.V1.Installations.Resources.Request.Replace.Notification?
        public var extras: JSON?
        public var secrets: [Vercel.Secrets]?
        @Named("customClaims")
        public var customClaims: Vercel.CustomClaims?
        @Named("callerClaims")
        public var callerClaims: Vercel.CallerClaims?

        public init(
            productId: String,
            name: String,
            status: VercelContracts3.V1.Installations.Resources.Request.Replace.Status,
            ownership: VercelContracts3.V1.Installations.Resources.Request.Replace.Ownership? = nil,
            metadata: JSON? = nil,
            billingPlan: Vercel.BillingPlan? = nil,
            notification: VercelContracts3.V1.Installations.Resources.Request.Replace.Notification? = nil,
            extras: JSON? = nil,
            secrets: [Vercel.Secrets]? = nil,
            customClaims: Vercel.CustomClaims? = nil,
            callerClaims: Vercel.CallerClaims? = nil
        ) {
            self.productId = productId
            self.name = name
            self.status = status
            self.ownership = ownership
            self.metadata = metadata
            self.billingPlan = billingPlan
            self.notification = notification
            self.extras = extras
            self.secrets = secrets
            self.customClaims = customClaims
            self.callerClaims = callerClaims
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var ownership: VercelContracts3.V1.Installations.Resources.Request.Update.Ownership?
        public var name: String?
        public var status: VercelContracts3.V1.Installations.Resources.Request.Update.Status?
        public var metadata: JSON?
        @Named("billingPlan")
        public var billingPlan: Vercel.BillingPlan?
        public var notification: Vercel.Notification?
        public var extras: JSON?
        public var secrets: VercelContracts3.V1.Installations.Resources.Request.Update.Secrets?
        @Named("customClaims")
        public var customClaims: Vercel.CustomClaims?
        @Named("callerClaims")
        public var callerClaims: Vercel.CallerClaims?
        @Named("credentialTypes")
        public var credentialTypes: [VercelContracts3.V1.Installations.Resources.Request.Update.CredentialTypes]?

        public init(
            ownership: VercelContracts3.V1.Installations.Resources.Request.Update.Ownership? = nil,
            name: String? = nil,
            status: VercelContracts3.V1.Installations.Resources.Request.Update.Status? = nil,
            metadata: JSON? = nil,
            billingPlan: Vercel.BillingPlan? = nil,
            notification: Vercel.Notification? = nil,
            extras: JSON? = nil,
            secrets: VercelContracts3.V1.Installations.Resources.Request.Update.Secrets? = nil,
            customClaims: Vercel.CustomClaims? = nil,
            callerClaims: Vercel.CallerClaims? = nil,
            credentialTypes: [VercelContracts3.V1.Installations.Resources.Request.Update.CredentialTypes]? = nil
        ) {
            self.ownership = ownership
            self.name = name
            self.status = status
            self.metadata = metadata
            self.billingPlan = billingPlan
            self.notification = notification
            self.extras = extras
            self.secrets = secrets
            self.customClaims = customClaims
            self.callerClaims = callerClaims
            self.credentialTypes = credentialTypes
        }
    }
}

extension VercelContracts3.V1.Installations.Resources {
    public enum Reply {}
}

extension VercelContracts3.V1.Installations.Resources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var resources: [VercelContracts3.V1.Installations.Resources.Reply.List.Resources]

        public init(resources: [VercelContracts3.V1.Installations.Resources.Reply.List.Resources]) {
            self.resources = resources
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("credentialTypes")
        public var credentialTypes: [VercelContracts3.V1.Installations.Resources.Reply.Get.CredentialTypes]
        @Named("credentialTypesSource")
        public var credentialTypesSource: VercelContracts3.V1.Installations.Resources.Reply.Get.CredentialTypesSource
        public var id: String
        @Named("internalId")
        public var internalId: String
        public var name: String
        @Named("productId")
        public var productId: String
        @Named("billingPlanId")
        public var billingPlanId: String?
        @Named("callerClaims")
        public var callerClaims: VercelContracts3.V1.Installations.Resources.Reply.Get.CallerClaims?
        @Named("customClaims")
        public var customClaims: VercelContracts3.V1.Installations.Resources.Reply.Get.CustomClaims?
        public var metadata: [String: VercelContracts3.V1.Installations.Resources.Reply.Get.Metadata]?
        public var notification: Vercel.Notification2?
        @Named("protocolSettings")
        public var protocolSettings: VercelContracts3.V1.Installations.Resources.Reply.Get.ProtocolSettings?
        public var status: VercelContracts3.V1.Installations.Resources.Reply.Get.Status?

        public init(
            credentialTypes: [VercelContracts3.V1.Installations.Resources.Reply.Get.CredentialTypes],
            credentialTypesSource: VercelContracts3.V1.Installations.Resources.Reply.Get.CredentialTypesSource,
            id: String,
            internalId: String,
            name: String,
            productId: String,
            billingPlanId: String? = nil,
            callerClaims: VercelContracts3.V1.Installations.Resources.Reply.Get.CallerClaims? = nil,
            customClaims: VercelContracts3.V1.Installations.Resources.Reply.Get.CustomClaims? = nil,
            metadata: [String: VercelContracts3.V1.Installations.Resources.Reply.Get.Metadata]? = nil,
            notification: Vercel.Notification2? = nil,
            protocolSettings: VercelContracts3.V1.Installations.Resources.Reply.Get.ProtocolSettings? = nil,
            status: VercelContracts3.V1.Installations.Resources.Reply.Get.Status? = nil
        ) {
            self.credentialTypes = credentialTypes
            self.credentialTypesSource = credentialTypesSource
            self.id = id
            self.internalId = internalId
            self.name = name
            self.productId = productId
            self.billingPlanId = billingPlanId
            self.callerClaims = callerClaims
            self.customClaims = customClaims
            self.metadata = metadata
            self.notification = notification
            self.protocolSettings = protocolSettings
            self.status = status
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.List.Resources.Metadata {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textList(try JSON.Array(String.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .numberList(try JSON.Array(Double.coder).parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .numberList(let value): try JSON.Array(Double.coder).json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.List.Resources.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "onboarding": .onboarding
            case "pending": .pending
            case "ready": .ready
            case "resumed": .resumed
            case "suspended": .suspended
            case "uninstalled": .uninstalled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .onboarding: "onboarding"
        case .pending: "pending"
        case .ready: "ready"
        case .resumed: "resumed"
        case .suspended: "suspended"
        case .uninstalled: "uninstalled"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.List.Resources {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case textList([String])
        indirect case numberList([Double])
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.List.Resources {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case onboarding
        case pending
        case ready
        case resumed
        case suspended
        case uninstalled
        case other(String)
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resources: Hashable, Sendable, JSON.Coded {
        @Named("internalId")
        public var internalId: String
        public var name: String
        @Named("partnerId")
        public var partnerId: String
        @Named("productId")
        public var productId: String
        @Named("billingPlanId")
        public var billingPlanId: String?
        public var metadata: [String: VercelContracts3.V1.Installations.Resources.Reply.List.Resources.Metadata]?
        public var notification: Vercel.Notification2?
        @Named("protocolSettings")
        public var protocolSettings: Vercel.ProtocolSettings?
        public var status: VercelContracts3.V1.Installations.Resources.Reply.List.Resources.Status?

        public init(
            internalId: String,
            name: String,
            partnerId: String,
            productId: String,
            billingPlanId: String? = nil,
            metadata: [String: VercelContracts3.V1.Installations.Resources.Reply.List.Resources.Metadata]? = nil,
            notification: Vercel.Notification2? = nil,
            protocolSettings: Vercel.ProtocolSettings? = nil,
            status: VercelContracts3.V1.Installations.Resources.Reply.List.Resources.Status? = nil
        ) {
            self.internalId = internalId
            self.name = name
            self.partnerId = partnerId
            self.productId = productId
            self.billingPlanId = billingPlanId
            self.metadata = metadata
            self.notification = notification
            self.protocolSettings = protocolSettings
            self.status = status
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.Get.CallerClaims.ClaimRules.When.UserRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADMIN": .admin
            case "USER": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "ADMIN"
        case .user: "USER"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.Get.CallerClaims.ClaimRules.When {
    public enum UserRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case user
        case other(String)
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.Get.CallerClaims.ClaimRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct When: Hashable, Sendable, JSON.Coded {
        public var userRole: [VercelContracts3.V1.Installations.Resources.Reply.Get.CallerClaims.ClaimRules.When.UserRole]?

        public init(userRole: [VercelContracts3.V1.Installations.Resources.Reply.Get.CallerClaims.ClaimRules.When.UserRole]? = nil) {
            self.userRole = userRole
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.Get.CallerClaims {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimRules: Hashable, Sendable, JSON.Coded {
        @Named("allowedClaims")
        public var allowedClaims: [String]
        public var when: VercelContracts3.V1.Installations.Resources.Reply.Get.CallerClaims.ClaimRules.When?

        public init(allowedClaims: [String], when: VercelContracts3.V1.Installations.Resources.Reply.Get.CallerClaims.ClaimRules.When? = nil) {
            self.allowedClaims = allowedClaims
            self.when = when
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.Get.CredentialTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oidc": .oidc
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oidc: "oidc"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.Get.CredentialTypesSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "global": .global
            case "integration": .integration
            case "resource": .resource
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "global"
        case .integration: "integration"
        case .resource: "resource"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules.Claims {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules.When.UserRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADMIN": .admin
            case "USER": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "ADMIN"
        case .user: "USER"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules.When {
    public enum UserRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case user
        case other(String)
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules {
    public enum Claims: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct When: Hashable, Sendable, JSON.Coded {
        public var environment: [String]?
        public var role: [String]?
        public var userRole: [VercelContracts3.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules.When.UserRole]?

        public init(environment: [String]? = nil, role: [String]? = nil, userRole: [VercelContracts3.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules.When.UserRole]? = nil) {
            self.environment = environment
            self.role = role
            self.userRole = userRole
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.Get.CustomClaims {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimRules: Hashable, Sendable, JSON.Coded {
        public var claims: [String: VercelContracts3.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules.Claims?]
        public var when: VercelContracts3.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules.When?

        public init(
            claims: [String: VercelContracts3.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules.Claims?],
            when: VercelContracts3.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules.When? = nil
        ) {
            self.claims = claims
            self.when = when
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.Get.Metadata {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textList(try JSON.Array(String.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .numberList(try JSON.Array(Double.coder).parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .numberList(let value): try JSON.Array(Double.coder).json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.Get.ProtocolSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Experimentation: Hashable, Sendable, JSON.Coded {
        @Named("edgeConfigId")
        public var edgeConfigId: String?
        @Named("globalConfigId")
        public var globalConfigId: String?

        public init(edgeConfigId: String? = nil, globalConfigId: String? = nil) {
            self.edgeConfigId = edgeConfigId
            self.globalConfigId = globalConfigId
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.Get.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "onboarding": .onboarding
            case "pending": .pending
            case "ready": .ready
            case "resumed": .resumed
            case "suspended": .suspended
            case "uninstalled": .uninstalled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .onboarding: "onboarding"
        case .pending: "pending"
        case .ready: "ready"
        case .resumed: "resumed"
        case .suspended: "suspended"
        case .uninstalled: "uninstalled"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallerClaims: Hashable, Sendable, JSON.Coded {
        @Named("claimRules")
        public var claimRules: [VercelContracts3.V1.Installations.Resources.Reply.Get.CallerClaims.ClaimRules]?

        public init(claimRules: [VercelContracts3.V1.Installations.Resources.Reply.Get.CallerClaims.ClaimRules]? = nil) {
            self.claimRules = claimRules
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.Get {
    public enum CredentialTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oidc
        case `static`
        case other(String)
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.Get {
    public enum CredentialTypesSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case integration
        case resource
        case other(String)
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomClaims: Hashable, Sendable, JSON.Coded {
        @Named("claimRules")
        public var claimRules: [VercelContracts3.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules]?
        @Named("defaultRole")
        public var defaultRole: String?
        public var roles: [String]?

        public init(claimRules: [VercelContracts3.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules]? = nil, defaultRole: String? = nil, roles: [String]? = nil) {
            self.claimRules = claimRules
            self.defaultRole = defaultRole
            self.roles = roles
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.Get {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case textList([String])
        indirect case numberList([Double])
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtocolSettings: Hashable, Sendable, JSON.Coded {
        public var authentication: Vercel.Authentication?
        public var experimentation: VercelContracts3.V1.Installations.Resources.Reply.Get.ProtocolSettings.Experimentation?

        public init(authentication: Vercel.Authentication? = nil, experimentation: VercelContracts3.V1.Installations.Resources.Reply.Get.ProtocolSettings.Experimentation? = nil) {
            self.authentication = authentication
            self.experimentation = experimentation
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case onboarding
        case pending
        case ready
        case resumed
        case suspended
        case uninstalled
        case other(String)
    }
}

extension VercelContracts3.V1.Installations.Resources.Request.Replace.Ownership {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "owned": .owned
            case "linked": .linked
            case "sandbox": .sandbox
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owned: "owned"
        case .linked: "linked"
        case .sandbox: "sandbox"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Request.Replace.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ready": .ready
            case "pending": .pending
            case "onboarding": .onboarding
            case "suspended": .suspended
            case "resumed": .resumed
            case "uninstalled": .uninstalled
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ready: "ready"
        case .pending: "pending"
        case .onboarding: "onboarding"
        case .suspended: "suspended"
        case .resumed: "resumed"
        case .uninstalled: "uninstalled"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Request.Replace.Notification.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "info": .info
            case "warn": .warn
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .info: "info"
        case .warn: "warn"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Request.Replace.Notification {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case warn
        case error
        case other(String)
    }
}

extension VercelContracts3.V1.Installations.Resources.Request.Replace {
    public enum Ownership: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owned
        case linked
        case sandbox
        case other(String)
    }
}

extension VercelContracts3.V1.Installations.Resources.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ready
        case pending
        case onboarding
        case suspended
        case resumed
        case uninstalled
        case error
        case other(String)
    }
}

extension VercelContracts3.V1.Installations.Resources.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notification: Hashable, Sendable, JSON.Coded {
        public var level: VercelContracts3.V1.Installations.Resources.Request.Replace.Notification.Level
        public var title: String
        public var message: String?
        public var href: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(level: VercelContracts3.V1.Installations.Resources.Request.Replace.Notification.Level, title: String, message: String? = nil, href: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.level = level
            self.title = title
            self.message = message
            self.href = href
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Request.Update.Ownership {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "owned": .owned
            case "linked": .linked
            case "sandbox": .sandbox
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owned: "owned"
        case .linked: "linked"
        case .sandbox: "sandbox"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ready": .ready
            case "pending": .pending
            case "onboarding": .onboarding
            case "suspended": .suspended
            case "resumed": .resumed
            case "uninstalled": .uninstalled
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ready: "ready"
        case .pending: "pending"
        case .onboarding: "onboarding"
        case .suspended: "suspended"
        case .resumed: "resumed"
        case .uninstalled: "uninstalled"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Request.Update.Secrets {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["secrets"]) { return .object(try VercelContracts3.V1.Installations.Resources.Request.Update.Secrets.Object.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Vercel.Secrets.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Vercel.Secrets.coder).json(value)
                case .object(let value): try VercelContracts3.V1.Installations.Resources.Request.Update.Secrets.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Installations.Resources.Request.Update.Secrets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var secrets: [Vercel.Secrets]
        public var partial: Bool?

        public init(secrets: [Vercel.Secrets], partial: Bool? = nil) {
            self.secrets = secrets
            self.partial = partial
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Request.Update.CredentialTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "static": .`static`
            case "oidc": .oidc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`static`: "static"
        case .oidc: "oidc"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Request.Update {
    public enum Ownership: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owned
        case linked
        case sandbox
        case other(String)
    }
}

extension VercelContracts3.V1.Installations.Resources.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ready
        case pending
        case onboarding
        case suspended
        case resumed
        case uninstalled
        case error
        case other(String)
    }
}

extension VercelContracts3.V1.Installations.Resources.Request.Update {
    public enum Secrets: Hashable, Sendable, JSON.Coded {
        indirect case list([Vercel.Secrets])
        indirect case object(VercelContracts3.V1.Installations.Resources.Request.Update.Secrets.Object)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Installations.Resources.Request.Update {
    public enum CredentialTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `static`
        case oidc
        case other(String)
    }
}
