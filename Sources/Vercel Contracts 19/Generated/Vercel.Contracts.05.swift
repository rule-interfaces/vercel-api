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

extension VercelContracts19.V1.Security.PageIntegrity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            var scriptSrcPreview: VercelContracts19.V1.Security.PageIntegrity.Config.ScriptSrcPreview { get }
            func get(_ query: VercelContracts19.V1.Security.PageIntegrity.Config.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get
            func replace(
                _ query: VercelContracts19.V1.Security.PageIntegrity.Config.Request.ReplaceQuery,
                _ request: VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace
            ) async throws(Vercel.Failure) -> VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config: HTTP.Interface {}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/security/page-integrity/config"
        HTTP.Query.form(VercelContracts19.V1.Security.PageIntegrity.Config.Request.GetQuery.self)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/security/page-integrity/config"
        HTTP.Query.form(VercelContracts19.V1.Security.PageIntegrity.Config.Request.ReplaceQuery.self)
        HTTP.Body.json(VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.self)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config {
    public enum Request {}
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var mode: VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.Mode
        @Named("enabledForPaths")
        public var enabledForPaths: [VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.EnabledForPaths]
        @Named("enforcementScope")
        public var enforcementScope: VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.EnforcementScope?
        @Named("enforcePercentage")
        public var enforcePercentage: Int64?
        @Named("newResourceBlockingPolicy")
        public var newResourceBlockingPolicy: VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.NewResourceBlockingPolicy?
        @Named("allowUnsafeScriptSrcKeywords")
        public var allowUnsafeScriptSrcKeywords: Bool?
        @Named("omitScriptNonce")
        public var omitScriptNonce: Bool?
        public var notifications: VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.Notifications?
        @Named("connectSrcNormalizationRules")
        public var connectSrcNormalizationRules: VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.ConnectSrcNormalizationRules?
        @Named("scriptApprovalRules")
        public var scriptApprovalRules: VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.ScriptApprovalRules?

        public init(
            enabled: Bool,
            mode: VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.Mode,
            enabledForPaths: [VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.EnabledForPaths],
            enforcementScope: VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.EnforcementScope? = nil,
            enforcePercentage: Int64? = nil,
            newResourceBlockingPolicy: VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.NewResourceBlockingPolicy? = nil,
            allowUnsafeScriptSrcKeywords: Bool? = nil,
            omitScriptNonce: Bool? = nil,
            notifications: VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.Notifications? = nil,
            connectSrcNormalizationRules: VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.ConnectSrcNormalizationRules? = nil,
            scriptApprovalRules: VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.ScriptApprovalRules? = nil
        ) {
            self.enabled = enabled
            self.mode = mode
            self.enabledForPaths = enabledForPaths
            self.enforcementScope = enforcementScope
            self.enforcePercentage = enforcePercentage
            self.newResourceBlockingPolicy = newResourceBlockingPolicy
            self.allowUnsafeScriptSrcKeywords = allowUnsafeScriptSrcKeywords
            self.omitScriptNonce = omitScriptNonce
            self.notifications = notifications
            self.connectSrcNormalizationRules = connectSrcNormalizationRules
            self.scriptApprovalRules = scriptApprovalRules
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config {
    public enum Reply {}
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("allowUnsafeScriptSrcKeywords")
        public var allowUnsafeScriptSrcKeywords: Bool
        @Named("computedConnectSrc")
        public var computedConnectSrc: String
        @Named("computedScriptSrc")
        public var computedScriptSrc: String
        @Named("connectSrcNormalizationRules")
        public var connectSrcNormalizationRules: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ConnectSrcNormalizationRules
        public var enabled: Bool
        @Named("enabledForPaths")
        public var enabledForPaths: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnabledForPaths]
        @Named("enforcementScope")
        public var enforcementScope: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnforcementScope
        @Named("enforcementWarnings")
        public var enforcementWarnings: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnforcementWarnings]
        @Named("enforcePercentage")
        public var enforcePercentage: Double
        public var mode: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.Mode
        @Named("newResourceBlockingPolicy")
        public var newResourceBlockingPolicy: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.NewResourceBlockingPolicy
        @Named("omitScriptNonce")
        public var omitScriptNonce: Bool
        @Named("runtimeFindings")
        public var runtimeFindings: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.RuntimeFindings]
        @Named("scriptApprovalRules")
        public var scriptApprovalRules: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ScriptApprovalRules
        @Named("compiledPathRegexes")
        public var compiledPathRegexes: [String]?
        public var notifications: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.Notifications?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var updater: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.Updater?

        public init(
            allowUnsafeScriptSrcKeywords: Bool,
            computedConnectSrc: String,
            computedScriptSrc: String,
            connectSrcNormalizationRules: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ConnectSrcNormalizationRules,
            enabled: Bool,
            enabledForPaths: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnabledForPaths],
            enforcementScope: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnforcementScope,
            enforcementWarnings: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnforcementWarnings],
            enforcePercentage: Double,
            mode: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.Mode,
            newResourceBlockingPolicy: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.NewResourceBlockingPolicy,
            omitScriptNonce: Bool,
            runtimeFindings: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.RuntimeFindings],
            scriptApprovalRules: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ScriptApprovalRules,
            compiledPathRegexes: [String]? = nil,
            notifications: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.Notifications? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            updater: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.Updater? = nil
        ) {
            self.allowUnsafeScriptSrcKeywords = allowUnsafeScriptSrcKeywords
            self.computedConnectSrc = computedConnectSrc
            self.computedScriptSrc = computedScriptSrc
            self.connectSrcNormalizationRules = connectSrcNormalizationRules
            self.enabled = enabled
            self.enabledForPaths = enabledForPaths
            self.enforcementScope = enforcementScope
            self.enforcementWarnings = enforcementWarnings
            self.enforcePercentage = enforcePercentage
            self.mode = mode
            self.newResourceBlockingPolicy = newResourceBlockingPolicy
            self.omitScriptNonce = omitScriptNonce
            self.runtimeFindings = runtimeFindings
            self.scriptApprovalRules = scriptApprovalRules
            self.compiledPathRegexes = compiledPathRegexes
            self.notifications = notifications
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.updater = updater
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("allowUnsafeScriptSrcKeywords")
        public var allowUnsafeScriptSrcKeywords: Bool
        @Named("computedScriptSrc")
        public var computedScriptSrc: String
        @Named("connectSrcNormalizationRules")
        public var connectSrcNormalizationRules: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ConnectSrcNormalizationRules
        public var enabled: Bool
        @Named("enabledForPaths")
        public var enabledForPaths: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.EnabledForPaths]
        @Named("enforcementScope")
        public var enforcementScope: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.EnforcementScope
        @Named("enforcePercentage")
        public var enforcePercentage: Double
        public var mode: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.Mode
        @Named("newResourceBlockingPolicy")
        public var newResourceBlockingPolicy: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.NewResourceBlockingPolicy
        @Named("omitScriptNonce")
        public var omitScriptNonce: Bool
        @Named("scriptApprovalRules")
        public var scriptApprovalRules: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ScriptApprovalRules
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("updatedBy")
        public var updatedBy: String
        public var updater: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.Updater
        @Named("compiledPathRegexes")
        public var compiledPathRegexes: [String]?
        public var notifications: JSON?

        public init(
            allowUnsafeScriptSrcKeywords: Bool,
            computedScriptSrc: String,
            connectSrcNormalizationRules: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ConnectSrcNormalizationRules,
            enabled: Bool,
            enabledForPaths: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.EnabledForPaths],
            enforcementScope: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.EnforcementScope,
            enforcePercentage: Double,
            mode: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.Mode,
            newResourceBlockingPolicy: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.NewResourceBlockingPolicy,
            omitScriptNonce: Bool,
            scriptApprovalRules: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ScriptApprovalRules,
            updatedAt: Double,
            updatedBy: String,
            updater: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.Updater,
            compiledPathRegexes: [String]? = nil,
            notifications: JSON? = nil
        ) {
            self.allowUnsafeScriptSrcKeywords = allowUnsafeScriptSrcKeywords
            self.computedScriptSrc = computedScriptSrc
            self.connectSrcNormalizationRules = connectSrcNormalizationRules
            self.enabled = enabled
            self.enabledForPaths = enabledForPaths
            self.enforcementScope = enforcementScope
            self.enforcePercentage = enforcePercentage
            self.mode = mode
            self.newResourceBlockingPolicy = newResourceBlockingPolicy
            self.omitScriptNonce = omitScriptNonce
            self.scriptApprovalRules = scriptApprovalRules
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.updater = updater
            self.compiledPathRegexes = compiledPathRegexes
            self.notifications = notifications
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ConnectSrcNormalizationRules {
    @Coded(keys: .snake)
    public struct Defaults: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool
        public var id: String
        public var justification: String?

        public init(disabled: Bool, id: String, justification: String? = nil) {
            self.disabled = disabled
            self.id = id
            self.justification = justification
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ConnectSrcNormalizationRules {
    @Coded(keys: .snake)
    public struct UserRules: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var justification: String?

        public init(pattern: String, justification: String? = nil) {
            self.pattern = pattern
            self.justification = justification
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnabledForPaths.Match {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "path-to-regexp": .pathToRegexp
            case "regex": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .pathToRegexp: "path-to-regexp"
        case .regex: "regex"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnabledForPaths {
    public enum Match: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case pathToRegexp
        case regex
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnforcementScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "preview": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .preview: "preview"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnforcementWarnings.Directive {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default-src": .defaultSrc
            case "script-src": .scriptSrc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .defaultSrc: "default-src"
        case .scriptSrc: "script-src"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnforcementWarnings.Reason {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnforcementWarnings.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnforcementWarnings {
    public enum Directive: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case defaultSrc
        case scriptSrc
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnforcementWarnings {
    public enum Reason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case strictDynamic = "strict_dynamic"
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnforcementWarnings {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case strictDynamicDetected = "strict_dynamic_detected"
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enforce": .enforce
            case "report-only": .reportOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enforce: "enforce"
        case .reportOnly: "report-only"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.NewResourceBlockingPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserPreferences: Hashable, Sendable, JSON.Coded {
        public var subscribed: Bool
        @Named("userId")
        public var userId: String

        public init(subscribed: Bool, userId: String) {
            self.subscribed = subscribed
            self.userId = userId
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.RuntimeFindings.Directive {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default-src": .defaultSrc
            case "script-src": .scriptSrc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .defaultSrc: "default-src"
        case .scriptSrc: "script-src"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.RuntimeFindings.PageIntegrityMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enforce": .enforce
            case "report-only": .reportOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enforce: "enforce"
        case .reportOnly: "report-only"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.RuntimeFindings.Reason {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.RuntimeFindings.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.RuntimeFindings {
    public enum Directive: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case defaultSrc
        case scriptSrc
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.RuntimeFindings {
    public enum PageIntegrityMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enforce
        case reportOnly
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.RuntimeFindings {
    public enum Reason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case strictDynamic = "strict_dynamic"
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.RuntimeFindings {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case strictDynamicDetected = "strict_dynamic_detected"
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ScriptApprovalRules.Rules.Creator.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ScriptApprovalRules.Rules.Creator {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ScriptApprovalRules.Rules.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "preview": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .preview: "preview"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ScriptApprovalRules.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ScriptApprovalRules.Rules.Creator.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ScriptApprovalRules.Rules.Creator.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ScriptApprovalRules.Rules {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ScriptApprovalRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        @Named("approvedRowCount")
        public var approvedRowCount: Double
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public var creator: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ScriptApprovalRules.Rules.Creator
        public var justification: String
        public var pattern: String
        @Named("reconciliationStatus")
        public var reconciliationStatus: String
        public var scope: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ScriptApprovalRules.Rules.Scope

        public init(
            approvedRowCount: Double,
            createdAt: Double,
            createdBy: String,
            creator: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ScriptApprovalRules.Rules.Creator,
            justification: String,
            pattern: String,
            reconciliationStatus: String,
            scope: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ScriptApprovalRules.Rules.Scope
        ) {
            self.approvedRowCount = approvedRowCount
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.creator = creator
            self.justification = justification
            self.pattern = pattern
            self.reconciliationStatus = reconciliationStatus
            self.scope = scope
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.Updater.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.Updater {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectSrcNormalizationRules: Hashable, Sendable, JSON.Coded {
        public var defaults: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ConnectSrcNormalizationRules.Defaults]
        @Named("disabledDefaults")
        public var disabledDefaults: [String]
        @Named("userRules")
        public var userRules: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ConnectSrcNormalizationRules.UserRules]

        public init(
            defaults: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ConnectSrcNormalizationRules.Defaults],
            disabledDefaults: [String],
            userRules: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ConnectSrcNormalizationRules.UserRules]
        ) {
            self.defaults = defaults
            self.disabledDefaults = disabledDefaults
            self.userRules = userRules
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnabledForPaths: Hashable, Sendable, JSON.Coded {
        public var match: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnabledForPaths.Match
        public var value: String

        public init(match: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnabledForPaths.Match, value: String) {
            self.match = match
            self.value = value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get {
    public enum EnforcementScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get {
    @Coded(keys: .snake)
    public struct EnforcementWarnings: Hashable, Sendable, JSON.Coded {
        @Named("firstSeen")
        public var firstSeen: Double
        @Named("lastSeen")
        public var lastSeen: Double
        @Named("observationCount")
        public var observationCount: Double
        public let reason: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnforcementWarnings.Reason
        public let type: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnforcementWarnings.TypeValue
        public var directive: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnforcementWarnings.Directive?
        @Named("sampleDeploymentId")
        public var sampleDeploymentId: String?
        @Named("samplePath")
        public var samplePath: String?

        public init(
            firstSeen: Double,
            lastSeen: Double,
            observationCount: Double,
            directive: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnforcementWarnings.Directive? = nil,
            sampleDeploymentId: String? = nil,
            samplePath: String? = nil
        ) {
            self.firstSeen = firstSeen
            self.lastSeen = lastSeen
            self.observationCount = observationCount
            self.directive = directive
            self.sampleDeploymentId = sampleDeploymentId
            self.samplePath = samplePath
            self.reason = .strictDynamic
            self.type = .strictDynamicDetected
        }

        private init(
            firstSeen: Double,
            lastSeen: Double,
            observationCount: Double,
            reason: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnforcementWarnings.Reason,
            type: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnforcementWarnings.TypeValue,
            directive: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.EnforcementWarnings.Directive?,
            sampleDeploymentId: String?,
            samplePath: String?
        ) {
            self.firstSeen = firstSeen
            self.lastSeen = lastSeen
            self.observationCount = observationCount
            self.reason = reason
            self.type = type
            self.directive = directive
            self.sampleDeploymentId = sampleDeploymentId
            self.samplePath = samplePath
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enforce
        case reportOnly
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get {
    public enum NewResourceBlockingPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notifications: Hashable, Sendable, JSON.Coded {
        @Named("autosubscribeOwners")
        public var autosubscribeOwners: Bool
        public var enabled: Bool
        @Named("userPreferences")
        public var userPreferences: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.Notifications.UserPreferences]
        @Named("connectSrcEnabled")
        public var connectSrcEnabled: Bool?

        public init(
            autosubscribeOwners: Bool,
            enabled: Bool,
            userPreferences: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.Notifications.UserPreferences],
            connectSrcEnabled: Bool? = nil
        ) {
            self.autosubscribeOwners = autosubscribeOwners
            self.enabled = enabled
            self.userPreferences = userPreferences
            self.connectSrcEnabled = connectSrcEnabled
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get {
    @Coded(keys: .snake)
    public struct RuntimeFindings: Hashable, Sendable, JSON.Coded {
        @Named("enforcementSkipped")
        public var enforcementSkipped: Bool
        @Named("firstSeen")
        public var firstSeen: Double
        @Named("lastNotifiedAt")
        public var lastNotifiedAt: Double
        @Named("lastSeen")
        public var lastSeen: Double
        @Named("observationCount")
        public var observationCount: Double
        @Named("ownerId")
        public var ownerId: String
        @Named("pageIntegrityMode")
        public var pageIntegrityMode: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.RuntimeFindings.PageIntegrityMode
        @Named("PK")
        public var pk: String
        public let reason: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.RuntimeFindings.Reason
        @Named("SK")
        public var sk: String
        public let type: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.RuntimeFindings.TypeValue
        public var directive: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.RuntimeFindings.Directive?
        @Named("sampleDeploymentId")
        public var sampleDeploymentId: String?
        @Named("samplePath")
        public var samplePath: String?

        public init(
            enforcementSkipped: Bool,
            firstSeen: Double,
            lastNotifiedAt: Double,
            lastSeen: Double,
            observationCount: Double,
            ownerId: String,
            pageIntegrityMode: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.RuntimeFindings.PageIntegrityMode,
            pk: String,
            sk: String,
            directive: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.RuntimeFindings.Directive? = nil,
            sampleDeploymentId: String? = nil,
            samplePath: String? = nil
        ) {
            self.enforcementSkipped = enforcementSkipped
            self.firstSeen = firstSeen
            self.lastNotifiedAt = lastNotifiedAt
            self.lastSeen = lastSeen
            self.observationCount = observationCount
            self.ownerId = ownerId
            self.pageIntegrityMode = pageIntegrityMode
            self.pk = pk
            self.sk = sk
            self.directive = directive
            self.sampleDeploymentId = sampleDeploymentId
            self.samplePath = samplePath
            self.reason = .strictDynamic
            self.type = .strictDynamicDetected
        }

        private init(
            enforcementSkipped: Bool,
            firstSeen: Double,
            lastNotifiedAt: Double,
            lastSeen: Double,
            observationCount: Double,
            ownerId: String,
            pageIntegrityMode: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.RuntimeFindings.PageIntegrityMode,
            pk: String,
            reason: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.RuntimeFindings.Reason,
            sk: String,
            type: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.RuntimeFindings.TypeValue,
            directive: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.RuntimeFindings.Directive?,
            sampleDeploymentId: String?,
            samplePath: String?
        ) {
            self.enforcementSkipped = enforcementSkipped
            self.firstSeen = firstSeen
            self.lastNotifiedAt = lastNotifiedAt
            self.lastSeen = lastSeen
            self.observationCount = observationCount
            self.ownerId = ownerId
            self.pageIntegrityMode = pageIntegrityMode
            self.pk = pk
            self.reason = reason
            self.sk = sk
            self.type = type
            self.directive = directive
            self.sampleDeploymentId = sampleDeploymentId
            self.samplePath = samplePath
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptApprovalRules: Hashable, Sendable, JSON.Coded {
        public var rules: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ScriptApprovalRules.Rules]

        public init(rules: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.ScriptApprovalRules.Rules]) {
            self.rules = rules
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Updater: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.Updater.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Get.Updater.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "report-only": .reportOnly
            case "enforce": .enforce
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reportOnly: "report-only"
        case .enforce: "enforce"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.EnforcementScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "preview": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .preview: "preview"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.NewResourceBlockingPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "allow": .allow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .allow: "allow"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.EnabledForPaths.Match {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "path-to-regexp": .pathToRegexp
            case "regex": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .pathToRegexp: "path-to-regexp"
        case .regex: "regex"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.EnabledForPaths {
    public enum Match: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case pathToRegexp
        case regex
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserPreferences: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String
        public var subscribed: Bool

        public init(userId: String, subscribed: Bool) {
            self.userId = userId
            self.subscribed = subscribed
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.ConnectSrcNormalizationRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserRules: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var justification: String

        public init(pattern: String, justification: String) {
            self.pattern = pattern
            self.justification = justification
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.ScriptApprovalRules.Rules.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "preview": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .preview: "preview"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.ScriptApprovalRules.Rules {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.ScriptApprovalRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var justification: String
        public var scope: VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.ScriptApprovalRules.Rules.Scope?

        public init(pattern: String, justification: String, scope: VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.ScriptApprovalRules.Rules.Scope? = nil) {
            self.pattern = pattern
            self.justification = justification
            self.scope = scope
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reportOnly
        case enforce
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace {
    public enum EnforcementScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace {
    public enum NewResourceBlockingPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case allow
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnabledForPaths: Hashable, Sendable, JSON.Coded {
        public var match: VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.EnabledForPaths.Match
        public var value: String

        public init(match: VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.EnabledForPaths.Match, value: String) {
            self.match = match
            self.value = value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notifications: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        @Named("autosubscribeOwners")
        public var autosubscribeOwners: Bool?
        @Named("connectSrcEnabled")
        public var connectSrcEnabled: Bool?
        @Named("userPreferences")
        public var userPreferences: [VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.Notifications.UserPreferences]?

        public init(
            enabled: Bool,
            autosubscribeOwners: Bool? = nil,
            connectSrcEnabled: Bool? = nil,
            userPreferences: [VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.Notifications.UserPreferences]? = nil
        ) {
            self.enabled = enabled
            self.autosubscribeOwners = autosubscribeOwners
            self.connectSrcEnabled = connectSrcEnabled
            self.userPreferences = userPreferences
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectSrcNormalizationRules: Hashable, Sendable, JSON.Coded {
        @Named("userRules")
        public var userRules: [VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.ConnectSrcNormalizationRules.UserRules]?
        @Named("disabledDefaults")
        public var disabledDefaults: [String]?

        public init(userRules: [VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.ConnectSrcNormalizationRules.UserRules]? = nil, disabledDefaults: [String]? = nil) {
            self.userRules = userRules
            self.disabledDefaults = disabledDefaults
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptApprovalRules: Hashable, Sendable, JSON.Coded {
        public var rules: [VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.ScriptApprovalRules.Rules]

        public init(rules: [VercelContracts19.V1.Security.PageIntegrity.Config.Request.Replace.ScriptApprovalRules.Rules]) {
            self.rules = rules
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ConnectSrcNormalizationRules {
    @Coded(keys: .snake)
    public struct Defaults: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool
        public var id: String
        public var justification: String?

        public init(disabled: Bool, id: String, justification: String? = nil) {
            self.disabled = disabled
            self.id = id
            self.justification = justification
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ConnectSrcNormalizationRules {
    @Coded(keys: .snake)
    public struct UserRules: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var justification: String?

        public init(pattern: String, justification: String? = nil) {
            self.pattern = pattern
            self.justification = justification
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.EnabledForPaths.Match {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "path-to-regexp": .pathToRegexp
            case "regex": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .pathToRegexp: "path-to-regexp"
        case .regex: "regex"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.EnabledForPaths {
    public enum Match: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case pathToRegexp
        case regex
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.EnforcementScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "preview": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .preview: "preview"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enforce": .enforce
            case "report-only": .reportOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enforce: "enforce"
        case .reportOnly: "report-only"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.NewResourceBlockingPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ScriptApprovalRules.Rules.Creator.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ScriptApprovalRules.Rules.Creator {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ScriptApprovalRules.Rules.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "preview": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .preview: "preview"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ScriptApprovalRules.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ScriptApprovalRules.Rules.Creator.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ScriptApprovalRules.Rules.Creator.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ScriptApprovalRules.Rules {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ScriptApprovalRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reconciliation: Hashable, Sendable, JSON.Coded {
        @Named("alreadyApproved")
        public var alreadyApproved: Double
        public var approved: Double
        @Named("awaitingContent")
        public var awaitingContent: Double
        @Named("leftForReview")
        public var leftForReview: Double
        public var pattern: String
        @Named("skippedRejected")
        public var skippedRejected: Double

        public init(alreadyApproved: Double, approved: Double, awaitingContent: Double, leftForReview: Double, pattern: String, skippedRejected: Double) {
            self.alreadyApproved = alreadyApproved
            self.approved = approved
            self.awaitingContent = awaitingContent
            self.leftForReview = leftForReview
            self.pattern = pattern
            self.skippedRejected = skippedRejected
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ScriptApprovalRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        @Named("approvedRowCount")
        public var approvedRowCount: Double
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public var creator: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ScriptApprovalRules.Rules.Creator
        public var justification: String
        public var pattern: String
        @Named("reconciliationStatus")
        public var reconciliationStatus: String
        public var scope: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ScriptApprovalRules.Rules.Scope

        public init(
            approvedRowCount: Double,
            createdAt: Double,
            createdBy: String,
            creator: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ScriptApprovalRules.Rules.Creator,
            justification: String,
            pattern: String,
            reconciliationStatus: String,
            scope: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ScriptApprovalRules.Rules.Scope
        ) {
            self.approvedRowCount = approvedRowCount
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.creator = creator
            self.justification = justification
            self.pattern = pattern
            self.reconciliationStatus = reconciliationStatus
            self.scope = scope
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.Updater.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.Updater {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectSrcNormalizationRules: Hashable, Sendable, JSON.Coded {
        public var defaults: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ConnectSrcNormalizationRules.Defaults]
        @Named("disabledDefaults")
        public var disabledDefaults: [String]
        @Named("userRules")
        public var userRules: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ConnectSrcNormalizationRules.UserRules]

        public init(
            defaults: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ConnectSrcNormalizationRules.Defaults],
            disabledDefaults: [String],
            userRules: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ConnectSrcNormalizationRules.UserRules]
        ) {
            self.defaults = defaults
            self.disabledDefaults = disabledDefaults
            self.userRules = userRules
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnabledForPaths: Hashable, Sendable, JSON.Coded {
        public var match: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.EnabledForPaths.Match
        public var value: String

        public init(match: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.EnabledForPaths.Match, value: String) {
            self.match = match
            self.value = value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace {
    public enum EnforcementScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enforce
        case reportOnly
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace {
    public enum NewResourceBlockingPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptApprovalRules: Hashable, Sendable, JSON.Coded {
        public var reconciliation: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ScriptApprovalRules.Reconciliation]
        public var rules: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ScriptApprovalRules.Rules]

        public init(
            reconciliation: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ScriptApprovalRules.Reconciliation],
            rules: [VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.ScriptApprovalRules.Rules]
        ) {
            self.reconciliation = reconciliation
            self.rules = rules
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Updater: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.Updater.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Config.Reply.Replace.Updater.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}
