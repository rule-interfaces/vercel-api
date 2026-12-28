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

extension VercelContracts6.V1.Installations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            var secrets: VercelContracts6.V1.Installations.Resources.Secrets { get }
            var experimentation: VercelContracts6.V1.Installations.Resources.Experimentation { get }
            func list(integrationConfigurationId: String) async throws(Vercel.Failure) -> VercelContracts6.V1.Installations.Resources.Reply.List
            func get(integrationConfigurationId: String, resourceId: String) async throws(Vercel.Failure) -> VercelContracts6.V1.Installations.Resources.Reply.Get
            func replace(
                integrationConfigurationId: String,
                resourceId: String,
                _ request: VercelContracts6.V1.Installations.Resources.Request.Replace
            ) async throws(Vercel.Failure) -> VercelContracts6.V1.Installations.Resources.Reply.Replace
            func update(
                integrationConfigurationId: String,
                resourceId: String,
                _ request: VercelContracts6.V1.Installations.Resources.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts6.V1.Installations.Resources.Reply.Update
            func delete(integrationConfigurationId: String, resourceId: String) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts6.V1.Installations.Resources: HTTP.Interface {}

extension VercelContracts6.V1.Installations.Resources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/installations"
        \.integrationConfigurationId
        "resources"
    }
}

extension VercelContracts6.V1.Installations.Resources.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/installations"
        \.integrationConfigurationId
        "resources"
        \.resourceId
    }
}

extension VercelContracts6.V1.Installations.Resources.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/installations"
        \.integrationConfigurationId
        "resources"
        \.resourceId
        HTTP.Body.json(VercelContracts6.V1.Installations.Resources.Request.Replace.self)
    }
}

extension VercelContracts6.V1.Installations.Resources.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/installations"
        \.integrationConfigurationId
        "resources"
        \.resourceId
        HTTP.Body.json(VercelContracts6.V1.Installations.Resources.Request.Update.self)
    }
}

extension VercelContracts6.V1.Installations.Resources.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/installations"
        \.integrationConfigurationId
        "resources"
        \.resourceId
    }
}

extension VercelContracts6.V1.Installations.Resources {
    public enum Request {}
}

extension VercelContracts6.V1.Installations.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("productId")
        public var productId: String
        public var name: String
        public var status: VercelContracts6.V1.Installations.Resources.Request.Replace.Status
        public var ownership: VercelContracts6.V1.Installations.Resources.Request.Replace.Ownership?
        public var metadata: JSON?
        @Named("billingPlan")
        public var billingPlan: VercelContracts6.V1.Installations.Resources.Request.Replace.BillingPlan?
        public var notification: VercelContracts6.V1.Installations.Resources.Request.Replace.Notification?
        public var extras: JSON?
        public var secrets: [VercelContracts6.V1.Installations.Resources.Request.Replace.Secrets]?
        @Named("customClaims")
        public var customClaims: VercelContracts6.V1.Installations.Resources.Request.Replace.CustomClaims?
        @Named("callerClaims")
        public var callerClaims: VercelContracts6.V1.Installations.Resources.Request.Replace.CallerClaims?

        public init(
            productId: String,
            name: String,
            status: VercelContracts6.V1.Installations.Resources.Request.Replace.Status,
            ownership: VercelContracts6.V1.Installations.Resources.Request.Replace.Ownership? = nil,
            metadata: JSON? = nil,
            billingPlan: VercelContracts6.V1.Installations.Resources.Request.Replace.BillingPlan? = nil,
            notification: VercelContracts6.V1.Installations.Resources.Request.Replace.Notification? = nil,
            extras: JSON? = nil,
            secrets: [VercelContracts6.V1.Installations.Resources.Request.Replace.Secrets]? = nil,
            customClaims: VercelContracts6.V1.Installations.Resources.Request.Replace.CustomClaims? = nil,
            callerClaims: VercelContracts6.V1.Installations.Resources.Request.Replace.CallerClaims? = nil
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

extension VercelContracts6.V1.Installations.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var ownership: VercelContracts6.V1.Installations.Resources.Request.Update.Ownership?
        public var name: String?
        public var status: VercelContracts6.V1.Installations.Resources.Request.Update.Status?
        public var metadata: JSON?
        @Named("billingPlan")
        public var billingPlan: VercelContracts6.V1.Installations.Resources.Request.Update.BillingPlan?
        public var notification: VercelContracts6.V1.Installations.Resources.Request.Update.Notification?
        public var extras: JSON?
        public var secrets: VercelContracts6.V1.Installations.Resources.Request.Update.Secrets?
        @Named("customClaims")
        public var customClaims: VercelContracts6.V1.Installations.Resources.Request.Update.CustomClaims?
        @Named("callerClaims")
        public var callerClaims: VercelContracts6.V1.Installations.Resources.Request.Update.CallerClaims?
        @Named("credentialTypes")
        public var credentialTypes: [VercelContracts6.V1.Installations.Resources.Request.Update.CredentialTypes]?

        public init(
            ownership: VercelContracts6.V1.Installations.Resources.Request.Update.Ownership? = nil,
            name: String? = nil,
            status: VercelContracts6.V1.Installations.Resources.Request.Update.Status? = nil,
            metadata: JSON? = nil,
            billingPlan: VercelContracts6.V1.Installations.Resources.Request.Update.BillingPlan? = nil,
            notification: VercelContracts6.V1.Installations.Resources.Request.Update.Notification? = nil,
            extras: JSON? = nil,
            secrets: VercelContracts6.V1.Installations.Resources.Request.Update.Secrets? = nil,
            customClaims: VercelContracts6.V1.Installations.Resources.Request.Update.CustomClaims? = nil,
            callerClaims: VercelContracts6.V1.Installations.Resources.Request.Update.CallerClaims? = nil,
            credentialTypes: [VercelContracts6.V1.Installations.Resources.Request.Update.CredentialTypes]? = nil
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

extension VercelContracts6.V1.Installations.Resources {
    public enum Reply {}
}

extension VercelContracts6.V1.Installations.Resources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var resources: [VercelContracts6.V1.Installations.Resources.Reply.List.Resources]

        public init(resources: [VercelContracts6.V1.Installations.Resources.Reply.List.Resources]) {
            self.resources = resources
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("credentialTypes")
        public var credentialTypes: [VercelContracts6.V1.Installations.Resources.Reply.Get.CredentialTypes]
        @Named("credentialTypesSource")
        public var credentialTypesSource: VercelContracts6.V1.Installations.Resources.Reply.Get.CredentialTypesSource
        public var id: String
        @Named("internalId")
        public var internalId: String
        public var name: String
        @Named("productId")
        public var productId: String
        @Named("billingPlanId")
        public var billingPlanId: String?
        @Named("callerClaims")
        public var callerClaims: VercelContracts6.V1.Installations.Resources.Reply.Get.CallerClaims?
        @Named("customClaims")
        public var customClaims: VercelContracts6.V1.Installations.Resources.Reply.Get.CustomClaims?
        public var metadata: [String: VercelContracts6.V1.Installations.Resources.Reply.Get.Metadata]?
        public var notification: VercelContracts6.V1.Installations.Resources.Reply.Get.Notification?
        @Named("protocolSettings")
        public var protocolSettings: VercelContracts6.V1.Installations.Resources.Reply.Get.ProtocolSettings?
        public var status: VercelContracts6.V1.Installations.Resources.Reply.Get.Status?

        public init(
            credentialTypes: [VercelContracts6.V1.Installations.Resources.Reply.Get.CredentialTypes],
            credentialTypesSource: VercelContracts6.V1.Installations.Resources.Reply.Get.CredentialTypesSource,
            id: String,
            internalId: String,
            name: String,
            productId: String,
            billingPlanId: String? = nil,
            callerClaims: VercelContracts6.V1.Installations.Resources.Reply.Get.CallerClaims? = nil,
            customClaims: VercelContracts6.V1.Installations.Resources.Reply.Get.CustomClaims? = nil,
            metadata: [String: VercelContracts6.V1.Installations.Resources.Reply.Get.Metadata]? = nil,
            notification: VercelContracts6.V1.Installations.Resources.Reply.Get.Notification? = nil,
            protocolSettings: VercelContracts6.V1.Installations.Resources.Reply.Get.ProtocolSettings? = nil,
            status: VercelContracts6.V1.Installations.Resources.Reply.Get.Status? = nil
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

extension VercelContracts6.V1.Installations.Resources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.List.Resources.Metadata {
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

extension VercelContracts6.V1.Installations.Resources.Reply.List.Resources.Notification.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "info": .info
            case "warn": .warn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .info: "info"
        case .warn: "warn"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.List.Resources.Notification {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case info
        case warn
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.List.Resources.ProtocolSettings.Authentication.AppUrls.Target {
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

extension VercelContracts6.V1.Installations.Resources.Reply.List.Resources.ProtocolSettings.Authentication.AppUrls {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.List.Resources.ProtocolSettings.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppUrls: Hashable, Sendable, JSON.Coded {
        public var target: VercelContracts6.V1.Installations.Resources.Reply.List.Resources.ProtocolSettings.Authentication.AppUrls.Target
        public var url: String

        public init(target: VercelContracts6.V1.Installations.Resources.Reply.List.Resources.ProtocolSettings.Authentication.AppUrls.Target, url: String) {
            self.target = target
            self.url = url
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.List.Resources.ProtocolSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Authentication: Hashable, Sendable, JSON.Coded {
        @Named("appUrls")
        public var appUrls: [VercelContracts6.V1.Installations.Resources.Reply.List.Resources.ProtocolSettings.Authentication.AppUrls]?

        public init(appUrls: [VercelContracts6.V1.Installations.Resources.Reply.List.Resources.ProtocolSettings.Authentication.AppUrls]? = nil) {
            self.appUrls = appUrls
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.List.Resources.ProtocolSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Experimentation: Hashable, Sendable, JSON.Coded {
        @Named("edgeConfigId")
        public var edgeConfigId: String?
        @Named("edgeConfigSyncingEnabled")
        public var edgeConfigSyncingEnabled: Bool?
        @Named("edgeConfigTokenId")
        public var edgeConfigTokenId: String?
        @Named("globalConfigId")
        public var globalConfigId: String?
        @Named("globalConfigSyncingEnabled")
        public var globalConfigSyncingEnabled: Bool?

        public init(edgeConfigId: String? = nil, edgeConfigSyncingEnabled: Bool? = nil, edgeConfigTokenId: String? = nil, globalConfigId: String? = nil, globalConfigSyncingEnabled: Bool? = nil) {
            self.edgeConfigId = edgeConfigId
            self.edgeConfigSyncingEnabled = edgeConfigSyncingEnabled
            self.edgeConfigTokenId = edgeConfigTokenId
            self.globalConfigId = globalConfigId
            self.globalConfigSyncingEnabled = globalConfigSyncingEnabled
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.List.Resources.Status {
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

extension VercelContracts6.V1.Installations.Resources.Reply.List.Resources {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case textList([String])
        indirect case numberList([Double])
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.List.Resources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notification: Hashable, Sendable, JSON.Coded {
        public var level: VercelContracts6.V1.Installations.Resources.Reply.List.Resources.Notification.Level
        public var title: String
        public var href: String?
        public var message: String?

        public init(level: VercelContracts6.V1.Installations.Resources.Reply.List.Resources.Notification.Level, title: String, href: String? = nil, message: String? = nil) {
            self.level = level
            self.title = title
            self.href = href
            self.message = message
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.List.Resources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtocolSettings: Hashable, Sendable, JSON.Coded {
        public var authentication: VercelContracts6.V1.Installations.Resources.Reply.List.Resources.ProtocolSettings.Authentication?
        public var experimentation: VercelContracts6.V1.Installations.Resources.Reply.List.Resources.ProtocolSettings.Experimentation?

        public init(
            authentication: VercelContracts6.V1.Installations.Resources.Reply.List.Resources.ProtocolSettings.Authentication? = nil,
            experimentation: VercelContracts6.V1.Installations.Resources.Reply.List.Resources.ProtocolSettings.Experimentation? = nil
        ) {
            self.authentication = authentication
            self.experimentation = experimentation
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.List.Resources {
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

extension VercelContracts6.V1.Installations.Resources.Reply.List {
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
        public var metadata: [String: VercelContracts6.V1.Installations.Resources.Reply.List.Resources.Metadata]?
        public var notification: VercelContracts6.V1.Installations.Resources.Reply.List.Resources.Notification?
        @Named("protocolSettings")
        public var protocolSettings: VercelContracts6.V1.Installations.Resources.Reply.List.Resources.ProtocolSettings?
        public var status: VercelContracts6.V1.Installations.Resources.Reply.List.Resources.Status?

        public init(
            internalId: String,
            name: String,
            partnerId: String,
            productId: String,
            billingPlanId: String? = nil,
            metadata: [String: VercelContracts6.V1.Installations.Resources.Reply.List.Resources.Metadata]? = nil,
            notification: VercelContracts6.V1.Installations.Resources.Reply.List.Resources.Notification? = nil,
            protocolSettings: VercelContracts6.V1.Installations.Resources.Reply.List.Resources.ProtocolSettings? = nil,
            status: VercelContracts6.V1.Installations.Resources.Reply.List.Resources.Status? = nil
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

extension VercelContracts6.V1.Installations.Resources.Reply.Get.CallerClaims.ClaimRules.When.UserRole {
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

extension VercelContracts6.V1.Installations.Resources.Reply.Get.CallerClaims.ClaimRules.When {
    public enum UserRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case user
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.Get.CallerClaims.ClaimRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct When: Hashable, Sendable, JSON.Coded {
        public var userRole: [VercelContracts6.V1.Installations.Resources.Reply.Get.CallerClaims.ClaimRules.When.UserRole]?

        public init(userRole: [VercelContracts6.V1.Installations.Resources.Reply.Get.CallerClaims.ClaimRules.When.UserRole]? = nil) {
            self.userRole = userRole
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.Get.CallerClaims {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimRules: Hashable, Sendable, JSON.Coded {
        @Named("allowedClaims")
        public var allowedClaims: [String]
        public var when: VercelContracts6.V1.Installations.Resources.Reply.Get.CallerClaims.ClaimRules.When?

        public init(allowedClaims: [String], when: VercelContracts6.V1.Installations.Resources.Reply.Get.CallerClaims.ClaimRules.When? = nil) {
            self.allowedClaims = allowedClaims
            self.when = when
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.Get.CredentialTypes {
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

extension VercelContracts6.V1.Installations.Resources.Reply.Get.CredentialTypesSource {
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

extension VercelContracts6.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules.Claims {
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

extension VercelContracts6.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules.When.UserRole {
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

extension VercelContracts6.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules.When {
    public enum UserRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case user
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules {
    public enum Claims: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct When: Hashable, Sendable, JSON.Coded {
        public var environment: [String]?
        public var role: [String]?
        public var userRole: [VercelContracts6.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules.When.UserRole]?

        public init(environment: [String]? = nil, role: [String]? = nil, userRole: [VercelContracts6.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules.When.UserRole]? = nil) {
            self.environment = environment
            self.role = role
            self.userRole = userRole
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.Get.CustomClaims {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimRules: Hashable, Sendable, JSON.Coded {
        public var claims: [String: VercelContracts6.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules.Claims]
        public var when: VercelContracts6.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules.When?

        public init(
            claims: [String: VercelContracts6.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules.Claims],
            when: VercelContracts6.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules.When? = nil
        ) {
            self.claims = claims
            self.when = when
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.Get.Metadata {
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

extension VercelContracts6.V1.Installations.Resources.Reply.Get.Notification.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "info": .info
            case "warn": .warn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .info: "info"
        case .warn: "warn"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.Get.Notification {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case info
        case warn
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.Get.ProtocolSettings.Authentication.AppUrls.Target {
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

extension VercelContracts6.V1.Installations.Resources.Reply.Get.ProtocolSettings.Authentication.AppUrls {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.Get.ProtocolSettings.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppUrls: Hashable, Sendable, JSON.Coded {
        public var target: VercelContracts6.V1.Installations.Resources.Reply.Get.ProtocolSettings.Authentication.AppUrls.Target
        public var url: String

        public init(target: VercelContracts6.V1.Installations.Resources.Reply.Get.ProtocolSettings.Authentication.AppUrls.Target, url: String) {
            self.target = target
            self.url = url
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.Get.ProtocolSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Authentication: Hashable, Sendable, JSON.Coded {
        @Named("appUrls")
        public var appUrls: [VercelContracts6.V1.Installations.Resources.Reply.Get.ProtocolSettings.Authentication.AppUrls]?

        public init(appUrls: [VercelContracts6.V1.Installations.Resources.Reply.Get.ProtocolSettings.Authentication.AppUrls]? = nil) {
            self.appUrls = appUrls
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.Get.ProtocolSettings {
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

extension VercelContracts6.V1.Installations.Resources.Reply.Get.Status {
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

extension VercelContracts6.V1.Installations.Resources.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallerClaims: Hashable, Sendable, JSON.Coded {
        @Named("claimRules")
        public var claimRules: [VercelContracts6.V1.Installations.Resources.Reply.Get.CallerClaims.ClaimRules]?

        public init(claimRules: [VercelContracts6.V1.Installations.Resources.Reply.Get.CallerClaims.ClaimRules]? = nil) {
            self.claimRules = claimRules
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.Get {
    public enum CredentialTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oidc
        case `static`
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.Get {
    public enum CredentialTypesSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case integration
        case resource
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomClaims: Hashable, Sendable, JSON.Coded {
        @Named("claimRules")
        public var claimRules: [VercelContracts6.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules]?
        @Named("defaultRole")
        public var defaultRole: String?
        public var roles: [String]?

        public init(claimRules: [VercelContracts6.V1.Installations.Resources.Reply.Get.CustomClaims.ClaimRules]? = nil, defaultRole: String? = nil, roles: [String]? = nil) {
            self.claimRules = claimRules
            self.defaultRole = defaultRole
            self.roles = roles
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.Get {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case textList([String])
        indirect case numberList([Double])
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notification: Hashable, Sendable, JSON.Coded {
        public var level: VercelContracts6.V1.Installations.Resources.Reply.Get.Notification.Level
        public var title: String
        public var href: String?
        public var message: String?

        public init(level: VercelContracts6.V1.Installations.Resources.Reply.Get.Notification.Level, title: String, href: String? = nil, message: String? = nil) {
            self.level = level
            self.title = title
            self.href = href
            self.message = message
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtocolSettings: Hashable, Sendable, JSON.Coded {
        public var authentication: VercelContracts6.V1.Installations.Resources.Reply.Get.ProtocolSettings.Authentication?
        public var experimentation: VercelContracts6.V1.Installations.Resources.Reply.Get.ProtocolSettings.Experimentation?

        public init(
            authentication: VercelContracts6.V1.Installations.Resources.Reply.Get.ProtocolSettings.Authentication? = nil,
            experimentation: VercelContracts6.V1.Installations.Resources.Reply.Get.ProtocolSettings.Experimentation? = nil
        ) {
            self.authentication = authentication
            self.experimentation = experimentation
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Reply.Get {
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

extension VercelContracts6.V1.Installations.Resources.Request.Replace.Ownership {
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

extension VercelContracts6.V1.Installations.Resources.Request.Replace.Status {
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

extension VercelContracts6.V1.Installations.Resources.Request.Replace.BillingPlan.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "prepayment": .prepayment
            case "subscription": .subscription
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prepayment: "prepayment"
        case .subscription: "subscription"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Replace.BillingPlan {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prepayment
        case subscription
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Replace.BillingPlan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String?

        public init(label: String, value: String? = nil) {
            self.label = label
            self.value = value
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Replace.BillingPlan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HighlightedDetails: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String?

        public init(label: String, value: String? = nil) {
            self.label = label
            self.value = value
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Replace.Notification.Level {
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

extension VercelContracts6.V1.Installations.Resources.Request.Replace.Notification {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case warn
        case error
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Replace.Secrets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentOverrides: Hashable, Sendable, JSON.Coded {
        public var development: String?
        public var preview: String?
        public var production: String?

        public init(development: String? = nil, preview: String? = nil, production: String? = nil) {
            self.development = development
            self.preview = preview
            self.production = production
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Replace.CustomClaims.ClaimRules.When.UserRole {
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

extension VercelContracts6.V1.Installations.Resources.Request.Replace.CustomClaims.ClaimRules.When {
    public enum UserRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case user
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Replace.CustomClaims.ClaimRules.Claims.`Any` {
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

extension VercelContracts6.V1.Installations.Resources.Request.Replace.CustomClaims.ClaimRules.Claims {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString || json.isNumber || json.isBool {
                    return .any(try VercelContracts6.V1.Installations.Resources.Request.Replace.CustomClaims.ClaimRules.Claims.`Any`.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try VercelContracts6.V1.Installations.Resources.Request.Replace.CustomClaims.ClaimRules.Claims.`Any`.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Replace.CustomClaims.ClaimRules.Claims {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Replace.CustomClaims.ClaimRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct When: Hashable, Sendable, JSON.Coded {
        public var role: [String]?
        public var environment: [String]?
        public var userRole: [VercelContracts6.V1.Installations.Resources.Request.Replace.CustomClaims.ClaimRules.When.UserRole]?

        public init(role: [String]? = nil, environment: [String]? = nil, userRole: [VercelContracts6.V1.Installations.Resources.Request.Replace.CustomClaims.ClaimRules.When.UserRole]? = nil) {
            self.role = role
            self.environment = environment
            self.userRole = userRole
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Replace.CustomClaims.ClaimRules {
    public enum Claims: Hashable, Sendable, JSON.Coded {
        indirect case any(VercelContracts6.V1.Installations.Resources.Request.Replace.CustomClaims.ClaimRules.Claims.`Any`)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Replace.CustomClaims {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimRules: Hashable, Sendable, JSON.Coded {
        public var claims: [String: VercelContracts6.V1.Installations.Resources.Request.Replace.CustomClaims.ClaimRules.Claims]
        public var when: VercelContracts6.V1.Installations.Resources.Request.Replace.CustomClaims.ClaimRules.When?

        public init(
            claims: [String: VercelContracts6.V1.Installations.Resources.Request.Replace.CustomClaims.ClaimRules.Claims],
            when: VercelContracts6.V1.Installations.Resources.Request.Replace.CustomClaims.ClaimRules.When? = nil
        ) {
            self.claims = claims
            self.when = when
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Replace.CallerClaims.ClaimRules.When.UserRole {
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

extension VercelContracts6.V1.Installations.Resources.Request.Replace.CallerClaims.ClaimRules.When {
    public enum UserRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case user
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Replace.CallerClaims.ClaimRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct When: Hashable, Sendable, JSON.Coded {
        public var userRole: [VercelContracts6.V1.Installations.Resources.Request.Replace.CallerClaims.ClaimRules.When.UserRole]?

        public init(userRole: [VercelContracts6.V1.Installations.Resources.Request.Replace.CallerClaims.ClaimRules.When.UserRole]? = nil) {
            self.userRole = userRole
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Replace.CallerClaims {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimRules: Hashable, Sendable, JSON.Coded {
        @Named("allowedClaims")
        public var allowedClaims: [String]
        public var when: VercelContracts6.V1.Installations.Resources.Request.Replace.CallerClaims.ClaimRules.When?

        public init(allowedClaims: [String], when: VercelContracts6.V1.Installations.Resources.Request.Replace.CallerClaims.ClaimRules.When? = nil) {
            self.allowedClaims = allowedClaims
            self.when = when
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Replace {
    public enum Ownership: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owned
        case linked
        case sandbox
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Replace {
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

extension VercelContracts6.V1.Installations.Resources.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingPlan: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts6.V1.Installations.Resources.Request.Replace.BillingPlan.TypeValue
        public var name: String
        public var description: String?
        @Named("paymentMethodRequired")
        public var paymentMethodRequired: Bool?
        public var cost: String?
        public var details: [VercelContracts6.V1.Installations.Resources.Request.Replace.BillingPlan.Details]?
        @Named("highlightedDetails")
        public var highlightedDetails: [VercelContracts6.V1.Installations.Resources.Request.Replace.BillingPlan.HighlightedDetails]?
        @Named("effectiveDate")
        public var effectiveDate: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String,
            type: VercelContracts6.V1.Installations.Resources.Request.Replace.BillingPlan.TypeValue,
            name: String,
            description: String? = nil,
            paymentMethodRequired: Bool? = nil,
            cost: String? = nil,
            details: [VercelContracts6.V1.Installations.Resources.Request.Replace.BillingPlan.Details]? = nil,
            highlightedDetails: [VercelContracts6.V1.Installations.Resources.Request.Replace.BillingPlan.HighlightedDetails]? = nil,
            effectiveDate: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.type = type
            self.name = name
            self.description = description
            self.paymentMethodRequired = paymentMethodRequired
            self.cost = cost
            self.details = details
            self.highlightedDetails = highlightedDetails
            self.effectiveDate = effectiveDate
            self.additional = additional
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notification: Hashable, Sendable, JSON.Coded {
        public var level: VercelContracts6.V1.Installations.Resources.Request.Replace.Notification.Level
        public var title: String
        public var message: String?
        public var href: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(level: VercelContracts6.V1.Installations.Resources.Request.Replace.Notification.Level, title: String, message: String? = nil, href: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.level = level
            self.title = title
            self.message = message
            self.href = href
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Secrets: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String
        public var prefix: String?
        @Named("environmentOverrides")
        public var environmentOverrides: VercelContracts6.V1.Installations.Resources.Request.Replace.Secrets.EnvironmentOverrides?

        public init(name: String, value: String, prefix: String? = nil, environmentOverrides: VercelContracts6.V1.Installations.Resources.Request.Replace.Secrets.EnvironmentOverrides? = nil) {
            self.name = name
            self.value = value
            self.prefix = prefix
            self.environmentOverrides = environmentOverrides
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomClaims: Hashable, Sendable, JSON.Coded {
        public var roles: [String]?
        @Named("defaultRole")
        public var defaultRole: String?
        @Named("claimRules")
        public var claimRules: [VercelContracts6.V1.Installations.Resources.Request.Replace.CustomClaims.ClaimRules]?

        public init(roles: [String]? = nil, defaultRole: String? = nil, claimRules: [VercelContracts6.V1.Installations.Resources.Request.Replace.CustomClaims.ClaimRules]? = nil) {
            self.roles = roles
            self.defaultRole = defaultRole
            self.claimRules = claimRules
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallerClaims: Hashable, Sendable, JSON.Coded {
        @Named("claimRules")
        public var claimRules: [VercelContracts6.V1.Installations.Resources.Request.Replace.CallerClaims.ClaimRules]?

        public init(claimRules: [VercelContracts6.V1.Installations.Resources.Request.Replace.CallerClaims.ClaimRules]? = nil) {
            self.claimRules = claimRules
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update.Ownership {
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

extension VercelContracts6.V1.Installations.Resources.Request.Update.Status {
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

extension VercelContracts6.V1.Installations.Resources.Request.Update.BillingPlan.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "prepayment": .prepayment
            case "subscription": .subscription
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prepayment: "prepayment"
        case .subscription: "subscription"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update.BillingPlan {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prepayment
        case subscription
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update.BillingPlan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String?

        public init(label: String, value: String? = nil) {
            self.label = label
            self.value = value
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update.BillingPlan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HighlightedDetails: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String?

        public init(label: String, value: String? = nil) {
            self.label = label
            self.value = value
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update.Notification.Object.Level {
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

extension VercelContracts6.V1.Installations.Resources.Request.Update.Notification.Object {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case warn
        case error
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update.Notification {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["level", "title"]) { return .object(try VercelContracts6.V1.Installations.Resources.Request.Update.Notification.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Installations.Resources.Request.Update.Notification.Object.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update.Notification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var level: VercelContracts6.V1.Installations.Resources.Request.Update.Notification.Object.Level
        public var title: String
        public var message: String?
        public var href: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            level: VercelContracts6.V1.Installations.Resources.Request.Update.Notification.Object.Level,
            title: String,
            message: String? = nil,
            href: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.level = level
            self.title = title
            self.message = message
            self.href = href
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update.Secrets.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentOverrides: Hashable, Sendable, JSON.Coded {
        public var development: String?
        public var preview: String?
        public var production: String?

        public init(development: String? = nil, preview: String? = nil, production: String? = nil) {
            self.development = development
            self.preview = preview
            self.production = production
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update.Secrets.Object.Secrets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentOverrides: Hashable, Sendable, JSON.Coded {
        public var development: String?
        public var preview: String?
        public var production: String?

        public init(development: String? = nil, preview: String? = nil, production: String? = nil) {
            self.development = development
            self.preview = preview
            self.production = production
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update.Secrets.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Secrets: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String
        public var prefix: String?
        @Named("environmentOverrides")
        public var environmentOverrides: VercelContracts6.V1.Installations.Resources.Request.Update.Secrets.Object.Secrets.EnvironmentOverrides?

        public init(
            name: String,
            value: String,
            prefix: String? = nil,
            environmentOverrides: VercelContracts6.V1.Installations.Resources.Request.Update.Secrets.Object.Secrets.EnvironmentOverrides? = nil
        ) {
            self.name = name
            self.value = value
            self.prefix = prefix
            self.environmentOverrides = environmentOverrides
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update.Secrets {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["secrets"]) { return .object(try VercelContracts6.V1.Installations.Resources.Request.Update.Secrets.Object.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(VercelContracts6.V1.Installations.Resources.Request.Update.Secrets.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts6.V1.Installations.Resources.Request.Update.Secrets.List.coder).json(value)
                case .object(let value): try VercelContracts6.V1.Installations.Resources.Request.Update.Secrets.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update.Secrets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String
        public var prefix: String?
        @Named("environmentOverrides")
        public var environmentOverrides: VercelContracts6.V1.Installations.Resources.Request.Update.Secrets.List.EnvironmentOverrides?

        public init(name: String, value: String, prefix: String? = nil, environmentOverrides: VercelContracts6.V1.Installations.Resources.Request.Update.Secrets.List.EnvironmentOverrides? = nil) {
            self.name = name
            self.value = value
            self.prefix = prefix
            self.environmentOverrides = environmentOverrides
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update.Secrets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var secrets: [VercelContracts6.V1.Installations.Resources.Request.Update.Secrets.Object.Secrets]
        public var partial: Bool?

        public init(secrets: [VercelContracts6.V1.Installations.Resources.Request.Update.Secrets.Object.Secrets], partial: Bool? = nil) {
            self.secrets = secrets
            self.partial = partial
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update.CustomClaims.ClaimRules.When.UserRole {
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

extension VercelContracts6.V1.Installations.Resources.Request.Update.CustomClaims.ClaimRules.When {
    public enum UserRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case user
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update.CustomClaims.ClaimRules.Claims.`Any` {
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

extension VercelContracts6.V1.Installations.Resources.Request.Update.CustomClaims.ClaimRules.Claims {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString || json.isNumber || json.isBool {
                    return .any(try VercelContracts6.V1.Installations.Resources.Request.Update.CustomClaims.ClaimRules.Claims.`Any`.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try VercelContracts6.V1.Installations.Resources.Request.Update.CustomClaims.ClaimRules.Claims.`Any`.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update.CustomClaims.ClaimRules.Claims {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update.CustomClaims.ClaimRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct When: Hashable, Sendable, JSON.Coded {
        public var role: [String]?
        public var environment: [String]?
        public var userRole: [VercelContracts6.V1.Installations.Resources.Request.Update.CustomClaims.ClaimRules.When.UserRole]?

        public init(role: [String]? = nil, environment: [String]? = nil, userRole: [VercelContracts6.V1.Installations.Resources.Request.Update.CustomClaims.ClaimRules.When.UserRole]? = nil) {
            self.role = role
            self.environment = environment
            self.userRole = userRole
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update.CustomClaims.ClaimRules {
    public enum Claims: Hashable, Sendable, JSON.Coded {
        indirect case any(VercelContracts6.V1.Installations.Resources.Request.Update.CustomClaims.ClaimRules.Claims.`Any`)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update.CustomClaims {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimRules: Hashable, Sendable, JSON.Coded {
        public var claims: [String: VercelContracts6.V1.Installations.Resources.Request.Update.CustomClaims.ClaimRules.Claims]
        public var when: VercelContracts6.V1.Installations.Resources.Request.Update.CustomClaims.ClaimRules.When?

        public init(
            claims: [String: VercelContracts6.V1.Installations.Resources.Request.Update.CustomClaims.ClaimRules.Claims],
            when: VercelContracts6.V1.Installations.Resources.Request.Update.CustomClaims.ClaimRules.When? = nil
        ) {
            self.claims = claims
            self.when = when
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update.CallerClaims.ClaimRules.When.UserRole {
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

extension VercelContracts6.V1.Installations.Resources.Request.Update.CallerClaims.ClaimRules.When {
    public enum UserRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case user
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update.CallerClaims.ClaimRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct When: Hashable, Sendable, JSON.Coded {
        public var userRole: [VercelContracts6.V1.Installations.Resources.Request.Update.CallerClaims.ClaimRules.When.UserRole]?

        public init(userRole: [VercelContracts6.V1.Installations.Resources.Request.Update.CallerClaims.ClaimRules.When.UserRole]? = nil) {
            self.userRole = userRole
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update.CallerClaims {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimRules: Hashable, Sendable, JSON.Coded {
        @Named("allowedClaims")
        public var allowedClaims: [String]
        public var when: VercelContracts6.V1.Installations.Resources.Request.Update.CallerClaims.ClaimRules.When?

        public init(allowedClaims: [String], when: VercelContracts6.V1.Installations.Resources.Request.Update.CallerClaims.ClaimRules.When? = nil) {
            self.allowedClaims = allowedClaims
            self.when = when
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update.CredentialTypes {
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

extension VercelContracts6.V1.Installations.Resources.Request.Update {
    public enum Ownership: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owned
        case linked
        case sandbox
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update {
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

extension VercelContracts6.V1.Installations.Resources.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingPlan: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts6.V1.Installations.Resources.Request.Update.BillingPlan.TypeValue
        public var name: String
        public var description: String?
        @Named("paymentMethodRequired")
        public var paymentMethodRequired: Bool?
        public var cost: String?
        public var details: [VercelContracts6.V1.Installations.Resources.Request.Update.BillingPlan.Details]?
        @Named("highlightedDetails")
        public var highlightedDetails: [VercelContracts6.V1.Installations.Resources.Request.Update.BillingPlan.HighlightedDetails]?
        @Named("effectiveDate")
        public var effectiveDate: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String,
            type: VercelContracts6.V1.Installations.Resources.Request.Update.BillingPlan.TypeValue,
            name: String,
            description: String? = nil,
            paymentMethodRequired: Bool? = nil,
            cost: String? = nil,
            details: [VercelContracts6.V1.Installations.Resources.Request.Update.BillingPlan.Details]? = nil,
            highlightedDetails: [VercelContracts6.V1.Installations.Resources.Request.Update.BillingPlan.HighlightedDetails]? = nil,
            effectiveDate: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.type = type
            self.name = name
            self.description = description
            self.paymentMethodRequired = paymentMethodRequired
            self.cost = cost
            self.details = details
            self.highlightedDetails = highlightedDetails
            self.effectiveDate = effectiveDate
            self.additional = additional
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update {
    public enum Notification: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Installations.Resources.Request.Update.Notification.Object)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update {
    public enum Secrets: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts6.V1.Installations.Resources.Request.Update.Secrets.List])
        indirect case object(VercelContracts6.V1.Installations.Resources.Request.Update.Secrets.Object)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomClaims: Hashable, Sendable, JSON.Coded {
        public var roles: [String]?
        @Named("defaultRole")
        public var defaultRole: String?
        @Named("claimRules")
        public var claimRules: [VercelContracts6.V1.Installations.Resources.Request.Update.CustomClaims.ClaimRules]?

        public init(roles: [String]? = nil, defaultRole: String? = nil, claimRules: [VercelContracts6.V1.Installations.Resources.Request.Update.CustomClaims.ClaimRules]? = nil) {
            self.roles = roles
            self.defaultRole = defaultRole
            self.claimRules = claimRules
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallerClaims: Hashable, Sendable, JSON.Coded {
        @Named("claimRules")
        public var claimRules: [VercelContracts6.V1.Installations.Resources.Request.Update.CallerClaims.ClaimRules]?

        public init(claimRules: [VercelContracts6.V1.Installations.Resources.Request.Update.CallerClaims.ClaimRules]? = nil) {
            self.claimRules = claimRules
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Request.Update {
    public enum CredentialTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `static`
        case oidc
        case other(String)
    }
}
