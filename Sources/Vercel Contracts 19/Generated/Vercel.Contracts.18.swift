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
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            var connectSrc: VercelContracts19.V1.Security.PageIntegrity.Resources.ConnectSrc { get }
            var scriptSrc: VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc { get }
            var approve: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve { get }
            var reject: VercelContracts19.V1.Security.PageIntegrity.Resources.Reject { get }
            var delete: VercelContracts19.V1.Security.PageIntegrity.Resources.Delete { get }
            func list(_ query: VercelContracts19.V1.Security.PageIntegrity.Resources.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources: HTTP.Interface {}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/security/page-integrity/resources"
        HTTP.Query.form(VercelContracts19.V1.Security.PageIntegrity.Resources.Request.ListQuery.self)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources {
    public enum Request {}
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        public var kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Request.ListQuery.Kind?
        public var status: String?
        public var environment: VercelContracts19.V1.Security.PageIntegrity.Resources.Request.ListQuery.Environment?
        @Named("approvalScope")
        public var approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Request.ListQuery.ApprovalScope?
        public var q: String?
        @Named("approvalRuleKey")
        public var approvalRuleKey: String?
        public var limit: Int64?
        public var cursor: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            projectId: String,
            kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Request.ListQuery.Kind? = nil,
            status: String? = nil,
            environment: VercelContracts19.V1.Security.PageIntegrity.Resources.Request.ListQuery.Environment? = nil,
            approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Request.ListQuery.ApprovalScope? = nil,
            q: String? = nil,
            approvalRuleKey: String? = nil,
            limit: Int64? = nil,
            cursor: String? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.projectId = projectId
            self.kind = kind
            self.status = status
            self.environment = environment
            self.approvalScope = approvalScope
            self.q = q
            self.approvalRuleKey = approvalRuleKey
            self.limit = limit
            self.cursor = cursor
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources {
    public enum Reply {}
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue])
        indirect case object(VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object)
        case other(JSON)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Request.ListQuery.Kind {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Request.ListQuery.Environment {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Request.ListQuery.ApprovalScope {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Request.ListQuery {
    public enum Kind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case script
        case header
        case connectSrc
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Request.ListQuery {
    public enum Environment: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case production
        case preview
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Request.ListQuery {
    public enum ApprovalScope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case preview
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.ApprovalScope {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.DecisionHistory.Actor.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.DecisionHistory.Actor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.DecisionHistory.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.DecisionHistory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.DecisionHistory.Actor.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.DecisionHistory.Actor.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.DecisionHistory {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.Kind {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.Modifier.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.Modifier {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto-imported": .autoImported
            case "crawler": .crawler
            case "csp-report": .cspReport
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .autoImported: "auto-imported"
        case .crawler: "crawler"
        case .cspReport: "csp-report"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.StaticSignals {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Obfuscation: Hashable, Sendable, JSON.Coded {
        @Named("computedMemberRatio")
        public var computedMemberRatio: Double
        @Named("encodedExecutionDensity")
        public var encodedExecutionDensity: Double
        @Named("hexIdentifierRatio")
        public var hexIdentifierRatio: Double
        @Named("highEntropyLiteralRatio")
        public var highEntropyLiteralRatio: Double
        @Named("indirectExecutionChain")
        public var indirectExecutionChain: Double
        @Named("stringArrayIndirection")
        public var stringArrayIndirection: Double

        public init(
            computedMemberRatio: Double,
            encodedExecutionDensity: Double,
            hexIdentifierRatio: Double,
            highEntropyLiteralRatio: Double,
            indirectExecutionChain: Double,
            stringArrayIndirection: Double
        ) {
            self.computedMemberRatio = computedMemberRatio
            self.encodedExecutionDensity = encodedExecutionDensity
            self.hexIdentifierRatio = hexIdentifierRatio
            self.highEntropyLiteralRatio = highEntropyLiteralRatio
            self.indirectExecutionChain = indirectExecutionChain
            self.stringArrayIndirection = stringArrayIndirection
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "pending": .pending
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .pending: "pending"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script {
    public enum ApprovalScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionHistory: Hashable, Sendable, JSON.Coded {
        public var actor: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.DecisionHistory.Actor
        public var status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.DecisionHistory.Status
        public var timestamp: Double
        @Named("userId")
        public var userId: String
        @Named("approvalRuleKey")
        public var approvalRuleKey: String?
        public var hash: String?
        public var justification: String?
        @Named("ruleCreatedAt")
        public var ruleCreatedAt: Double?
        public var source: String?

        public init(
            actor: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.DecisionHistory.Actor,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.DecisionHistory.Status,
            timestamp: Double,
            userId: String,
            approvalRuleKey: String? = nil,
            hash: String? = nil,
            justification: String? = nil,
            ruleCreatedAt: Double? = nil,
            source: String? = nil
        ) {
            self.actor = actor
            self.status = status
            self.timestamp = timestamp
            self.userId = userId
            self.approvalRuleKey = approvalRuleKey
            self.hash = hash
            self.justification = justification
            self.ruleCreatedAt = ruleCreatedAt
            self.source = source
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case script
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Modifier: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.Modifier.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.Modifier.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoImported
        case crawler
        case cspReport
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticSignals: Hashable, Sendable, JSON.Coded {
        @Named("destinationHosts")
        public var destinationHosts: [String]
        @Named("hasDynamicDestinations")
        public var hasDynamicDestinations: Bool
        @Named("inputCapture")
        public var inputCapture: [String]
        @Named("networkApis")
        public var networkApis: [String]
        @Named("targetingKeywords")
        public var targetingKeywords: [String]
        public var obfuscation: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.StaticSignals.Obfuscation?

        public init(
            destinationHosts: [String],
            hasDynamicDestinations: Bool,
            inputCapture: [String],
            networkApis: [String],
            targetingKeywords: [String],
            obfuscation: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.StaticSignals.Obfuscation? = nil
        ) {
            self.destinationHosts = destinationHosts
            self.hasDynamicDestinations = hasDynamicDestinations
            self.inputCapture = inputCapture
            self.networkApis = networkApis
            self.targetingKeywords = targetingKeywords
            self.obfuscation = obfuscation
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case pending
        case rejected
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved.DecisionHistory.Actor.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved.DecisionHistory.Actor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved.DecisionHistory.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved.DecisionHistory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved.DecisionHistory.Actor.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved.DecisionHistory.Actor.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved.DecisionHistory {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved.Modifier.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved.Modifier {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionHistory: Hashable, Sendable, JSON.Coded {
        public var actor: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved.DecisionHistory.Actor
        public var status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved.DecisionHistory.Status
        public var timestamp: Double
        @Named("userId")
        public var userId: String
        @Named("approvalRuleKey")
        public var approvalRuleKey: String?
        public var hash: String?
        public var justification: String?
        @Named("ruleCreatedAt")
        public var ruleCreatedAt: Double?
        public var source: String?

        public init(
            actor: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved.DecisionHistory.Actor,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved.DecisionHistory.Status,
            timestamp: Double,
            userId: String,
            approvalRuleKey: String? = nil,
            hash: String? = nil,
            justification: String? = nil,
            ruleCreatedAt: Double? = nil,
            source: String? = nil
        ) {
            self.actor = actor
            self.status = status
            self.timestamp = timestamp
            self.userId = userId
            self.approvalRuleKey = approvalRuleKey
            self.hash = hash
            self.justification = justification
            self.ruleCreatedAt = ruleCreatedAt
            self.source = source
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Modifier: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved.Modifier.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved.Modifier.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Kind {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Pending.DecisionHistory.Actor.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Pending.DecisionHistory.Actor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Pending.DecisionHistory.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Pending.DecisionHistory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Pending.DecisionHistory.Actor.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Pending.DecisionHistory.Actor.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Pending.DecisionHistory {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Pending {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionHistory: Hashable, Sendable, JSON.Coded {
        public var actor: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Pending.DecisionHistory.Actor
        public var status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Pending.DecisionHistory.Status
        public var timestamp: Double
        @Named("userId")
        public var userId: String
        @Named("approvalRuleKey")
        public var approvalRuleKey: String?
        public var hash: String?
        public var justification: String?
        @Named("ruleCreatedAt")
        public var ruleCreatedAt: Double?
        public var source: String?

        public init(
            actor: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Pending.DecisionHistory.Actor,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Pending.DecisionHistory.Status,
            timestamp: Double,
            userId: String,
            approvalRuleKey: String? = nil,
            hash: String? = nil,
            justification: String? = nil,
            ruleCreatedAt: Double? = nil,
            source: String? = nil
        ) {
            self.actor = actor
            self.status = status
            self.timestamp = timestamp
            self.userId = userId
            self.approvalRuleKey = approvalRuleKey
            self.hash = hash
            self.justification = justification
            self.ruleCreatedAt = ruleCreatedAt
            self.source = source
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected.DecisionHistory.Actor.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected.DecisionHistory.Actor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected.DecisionHistory.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected.DecisionHistory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected.DecisionHistory.Actor.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected.DecisionHistory.Actor.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected.DecisionHistory {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected.Modifier.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected.Modifier {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionHistory: Hashable, Sendable, JSON.Coded {
        public var actor: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected.DecisionHistory.Actor
        public var status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected.DecisionHistory.Status
        public var timestamp: Double
        @Named("userId")
        public var userId: String
        @Named("approvalRuleKey")
        public var approvalRuleKey: String?
        public var hash: String?
        public var justification: String?
        @Named("ruleCreatedAt")
        public var ruleCreatedAt: Double?
        public var source: String?

        public init(
            actor: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected.DecisionHistory.Actor,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected.DecisionHistory.Status,
            timestamp: Double,
            userId: String,
            approvalRuleKey: String? = nil,
            hash: String? = nil,
            justification: String? = nil,
            ruleCreatedAt: Double? = nil,
            source: String? = nil
        ) {
            self.actor = actor
            self.status = status
            self.timestamp = timestamp
            self.userId = userId
            self.approvalRuleKey = approvalRuleKey
            self.hash = hash
            self.justification = justification
            self.ruleCreatedAt = ruleCreatedAt
            self.source = source
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Modifier: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected.Modifier.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected.Modifier.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Approved: Hashable, Sendable, JSON.Coded {
        @Named("decisionHistory")
        public var decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved.DecisionHistory]
        public var hash: String
        @Named("modifiedAt")
        public var modifiedAt: Double?
        @Named("modifiedBy")
        public var modifiedBy: String?
        public var modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved.Modifier?
        public var value: String?

        public init(
            decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved.DecisionHistory],
            hash: String,
            modifiedAt: Double? = nil,
            modifiedBy: String? = nil,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved.Modifier? = nil,
            value: String? = nil
        ) {
            self.decisionHistory = decisionHistory
            self.hash = hash
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.value = value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case header
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header {
    @Coded(keys: .snake)
    public struct Pending: Hashable, Sendable, JSON.Coded {
        @Named("decisionHistory")
        public var decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Pending.DecisionHistory]
        @Named("firstSeen")
        public var firstSeen: Double
        public var hash: String
        @Named("lastSeen")
        public var lastSeen: Double
        @Named("observationCount")
        public var observationCount: Double
        @Named("sampleDeploymentId")
        public var sampleDeploymentId: String?
        @Named("samplePath")
        public var samplePath: String?
        public var value: String?

        public init(
            decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Pending.DecisionHistory],
            firstSeen: Double,
            hash: String,
            lastSeen: Double,
            observationCount: Double,
            sampleDeploymentId: String? = nil,
            samplePath: String? = nil,
            value: String? = nil
        ) {
            self.decisionHistory = decisionHistory
            self.firstSeen = firstSeen
            self.hash = hash
            self.lastSeen = lastSeen
            self.observationCount = observationCount
            self.sampleDeploymentId = sampleDeploymentId
            self.samplePath = samplePath
            self.value = value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rejected: Hashable, Sendable, JSON.Coded {
        @Named("decisionHistory")
        public var decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected.DecisionHistory]
        public var hash: String
        @Named("modifiedAt")
        public var modifiedAt: Double?
        @Named("modifiedBy")
        public var modifiedBy: String?
        public var modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected.Modifier?
        public var value: String?

        public init(
            decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected.DecisionHistory],
            hash: String,
            modifiedAt: Double? = nil,
            modifiedBy: String? = nil,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected.Modifier? = nil,
            value: String? = nil
        ) {
            self.decisionHistory = decisionHistory
            self.hash = hash
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.value = value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.AllowlistScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "origin": .origin
            case "url": .url
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .origin: "origin"
        case .url: "url"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.ApprovalScope {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.DecisionHistory.Actor.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.DecisionHistory.Actor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.DecisionHistory.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.DecisionHistory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.DecisionHistory.Actor.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.DecisionHistory.Actor.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.DecisionHistory {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Kind {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Modifier.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Modifier {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Normalization.RuleSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Normalization {
    public enum RuleSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto-imported": .autoImported
            case "crawler": .crawler
            case "csp-report": .cspReport
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .autoImported: "auto-imported"
        case .crawler: "crawler"
        case .cspReport: "csp-report"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "pending": .pending
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .pending: "pending"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc {
    public enum AllowlistScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case origin
        case url
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc {
    public enum ApprovalScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionHistory: Hashable, Sendable, JSON.Coded {
        public var actor: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.DecisionHistory.Actor
        public var status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.DecisionHistory.Status
        public var timestamp: Double
        @Named("userId")
        public var userId: String
        @Named("approvalRuleKey")
        public var approvalRuleKey: String?
        public var hash: String?
        public var justification: String?
        @Named("ruleCreatedAt")
        public var ruleCreatedAt: Double?
        public var source: String?

        public init(
            actor: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.DecisionHistory.Actor,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.DecisionHistory.Status,
            timestamp: Double,
            userId: String,
            approvalRuleKey: String? = nil,
            hash: String? = nil,
            justification: String? = nil,
            ruleCreatedAt: Double? = nil,
            source: String? = nil
        ) {
            self.actor = actor
            self.status = status
            self.timestamp = timestamp
            self.userId = userId
            self.approvalRuleKey = approvalRuleKey
            self.hash = hash
            self.justification = justification
            self.ruleCreatedAt = ruleCreatedAt
            self.source = source
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectSrc
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Modifier: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Modifier.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Modifier.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Normalization: Hashable, Sendable, JSON.Coded {
        public var normalized: Bool
        @Named("appliedDomain")
        public var appliedDomain: String?
        public var justification: String?
        @Named("pathPattern")
        public var pathPattern: String?
        @Named("ruleSource")
        public var ruleSource: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Normalization.RuleSource?

        public init(
            normalized: Bool,
            appliedDomain: String? = nil,
            justification: String? = nil,
            pathPattern: String? = nil,
            ruleSource: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Normalization.RuleSource? = nil
        ) {
            self.normalized = normalized
            self.appliedDomain = appliedDomain
            self.justification = justification
            self.pathPattern = pathPattern
            self.ruleSource = ruleSource
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoImported
        case crawler
        case cspReport
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case pending
        case rejected
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("script") { return .script(try VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("connectSrc") {
                    return .connectSrc(try VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("header") { return .header(try VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .script(let value): try VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.coder.json(value)
                case .header(let value): try VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.coder.json(value)
                case .connectSrc(let value): try VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Script: Hashable, Sendable, JSON.Coded {
        @Named("decisionHistory")
        public var decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.DecisionHistory]
        @Named("firstSeen")
        public var firstSeen: Double
        public var id: String
        public let kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.Kind
        @Named("lastChecked")
        public var lastChecked: Double
        @Named("lastSeen")
        public var lastSeen: Double
        @Named("seenInPreview")
        public var seenInPreview: Bool
        @Named("seenInProduction")
        public var seenInProduction: Bool
        @Named("seenOnPages")
        public var seenOnPages: [String]
        public var source: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.Source
        public var status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.Status
        @Named("approvalRuleKey")
        public var approvalRuleKey: String?
        @Named("approvalScope")
        public var approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.ApprovalScope?
        @Named("astHash")
        public var astHash: String?
        @Named("contentHash")
        public var contentHash: String?
        public var justification: String?
        @Named("modifiedAt")
        public var modifiedAt: Double?
        @Named("modifiedBy")
        public var modifiedBy: String?
        public var modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.Modifier?
        @Named("staticSignals")
        public var staticSignals: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.StaticSignals?

        public init(
            decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.DecisionHistory],
            firstSeen: Double,
            id: String,
            lastChecked: Double,
            lastSeen: Double,
            seenInPreview: Bool,
            seenInProduction: Bool,
            seenOnPages: [String],
            source: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.Source,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.Status,
            approvalRuleKey: String? = nil,
            approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.ApprovalScope? = nil,
            astHash: String? = nil,
            contentHash: String? = nil,
            justification: String? = nil,
            modifiedAt: Double? = nil,
            modifiedBy: String? = nil,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.Modifier? = nil,
            staticSignals: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.StaticSignals? = nil
        ) {
            self.decisionHistory = decisionHistory
            self.firstSeen = firstSeen
            self.id = id
            self.lastChecked = lastChecked
            self.lastSeen = lastSeen
            self.seenInPreview = seenInPreview
            self.seenInProduction = seenInProduction
            self.seenOnPages = seenOnPages
            self.source = source
            self.status = status
            self.approvalRuleKey = approvalRuleKey
            self.approvalScope = approvalScope
            self.astHash = astHash
            self.contentHash = contentHash
            self.justification = justification
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.staticSignals = staticSignals
            self.kind = .script
        }

        private init(
            decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.DecisionHistory],
            firstSeen: Double,
            id: String,
            kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.Kind,
            lastChecked: Double,
            lastSeen: Double,
            seenInPreview: Bool,
            seenInProduction: Bool,
            seenOnPages: [String],
            source: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.Source,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.Status,
            approvalRuleKey: String?,
            approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.ApprovalScope?,
            astHash: String?,
            contentHash: String?,
            justification: String?,
            modifiedAt: Double?,
            modifiedBy: String?,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.Modifier?,
            staticSignals: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script.StaticSignals?
        ) {
            self.decisionHistory = decisionHistory
            self.firstSeen = firstSeen
            self.id = id
            self.kind = kind
            self.lastChecked = lastChecked
            self.lastSeen = lastSeen
            self.seenInPreview = seenInPreview
            self.seenInProduction = seenInProduction
            self.seenOnPages = seenOnPages
            self.source = source
            self.status = status
            self.approvalRuleKey = approvalRuleKey
            self.approvalScope = approvalScope
            self.astHash = astHash
            self.contentHash = contentHash
            self.justification = justification
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.staticSignals = staticSignals
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Header: Hashable, Sendable, JSON.Coded {
        public var approved: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved]
        @Named("headerName")
        public var headerName: String
        public var id: String
        public let kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Kind
        public var pending: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Pending]
        public var rejected: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected]

        public init(
            approved: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved],
            headerName: String,
            id: String,
            pending: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Pending],
            rejected: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected]
        ) {
            self.approved = approved
            self.headerName = headerName
            self.id = id
            self.pending = pending
            self.rejected = rejected
            self.kind = .header
        }

        private init(
            approved: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Approved],
            headerName: String,
            id: String,
            kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Kind,
            pending: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Pending],
            rejected: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header.Rejected]
        ) {
            self.approved = approved
            self.headerName = headerName
            self.id = id
            self.kind = kind
            self.pending = pending
            self.rejected = rejected
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectSrc: Hashable, Sendable, JSON.Coded {
        @Named("decisionHistory")
        public var decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.DecisionHistory]
        @Named("firstSeen")
        public var firstSeen: Double
        public var id: String
        @Named("initiatingScripts")
        public var initiatingScripts: [String]
        public let kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Kind
        @Named("lastSeen")
        public var lastSeen: Double
        @Named("seenInPreview")
        public var seenInPreview: Bool
        @Named("seenInProduction")
        public var seenInProduction: Bool
        @Named("seenOnPages")
        public var seenOnPages: [String]
        public var source: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Source
        public var status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Status
        @Named("allowlistedValue")
        public var allowlistedValue: String?
        @Named("allowlistScope")
        public var allowlistScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.AllowlistScope?
        @Named("approvalScope")
        public var approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.ApprovalScope?
        public var justification: String?
        @Named("modifiedAt")
        public var modifiedAt: Double?
        @Named("modifiedBy")
        public var modifiedBy: String?
        public var modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Modifier?
        public var normalization: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Normalization?

        public init(
            decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.DecisionHistory],
            firstSeen: Double,
            id: String,
            initiatingScripts: [String],
            lastSeen: Double,
            seenInPreview: Bool,
            seenInProduction: Bool,
            seenOnPages: [String],
            source: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Source,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Status,
            allowlistedValue: String? = nil,
            allowlistScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.AllowlistScope? = nil,
            approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.ApprovalScope? = nil,
            justification: String? = nil,
            modifiedAt: Double? = nil,
            modifiedBy: String? = nil,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Modifier? = nil,
            normalization: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Normalization? = nil
        ) {
            self.decisionHistory = decisionHistory
            self.firstSeen = firstSeen
            self.id = id
            self.initiatingScripts = initiatingScripts
            self.lastSeen = lastSeen
            self.seenInPreview = seenInPreview
            self.seenInProduction = seenInProduction
            self.seenOnPages = seenOnPages
            self.source = source
            self.status = status
            self.allowlistedValue = allowlistedValue
            self.allowlistScope = allowlistScope
            self.approvalScope = approvalScope
            self.justification = justification
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.normalization = normalization
            self.kind = .connectSrc
        }

        private init(
            decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.DecisionHistory],
            firstSeen: Double,
            id: String,
            initiatingScripts: [String],
            kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Kind,
            lastSeen: Double,
            seenInPreview: Bool,
            seenInProduction: Bool,
            seenOnPages: [String],
            source: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Source,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Status,
            allowlistedValue: String?,
            allowlistScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.AllowlistScope?,
            approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.ApprovalScope?,
            justification: String?,
            modifiedAt: Double?,
            modifiedBy: String?,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Modifier?,
            normalization: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc.Normalization?
        ) {
            self.decisionHistory = decisionHistory
            self.firstSeen = firstSeen
            self.id = id
            self.initiatingScripts = initiatingScripts
            self.kind = kind
            self.lastSeen = lastSeen
            self.seenInPreview = seenInPreview
            self.seenInProduction = seenInProduction
            self.seenOnPages = seenOnPages
            self.source = source
            self.status = status
            self.allowlistedValue = allowlistedValue
            self.allowlistScope = allowlistScope
            self.approvalScope = approvalScope
            self.justification = justification
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.normalization = normalization
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.ApprovalScope {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.DecisionHistory.Actor.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.DecisionHistory.Actor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.DecisionHistory.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.DecisionHistory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.DecisionHistory.Actor.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.DecisionHistory.Actor.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.DecisionHistory {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.Kind {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.Modifier.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.Modifier {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto-imported": .autoImported
            case "crawler": .crawler
            case "csp-report": .cspReport
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .autoImported: "auto-imported"
        case .crawler: "crawler"
        case .cspReport: "csp-report"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.StaticSignals {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Obfuscation: Hashable, Sendable, JSON.Coded {
        @Named("computedMemberRatio")
        public var computedMemberRatio: Double
        @Named("encodedExecutionDensity")
        public var encodedExecutionDensity: Double
        @Named("hexIdentifierRatio")
        public var hexIdentifierRatio: Double
        @Named("highEntropyLiteralRatio")
        public var highEntropyLiteralRatio: Double
        @Named("indirectExecutionChain")
        public var indirectExecutionChain: Double
        @Named("stringArrayIndirection")
        public var stringArrayIndirection: Double

        public init(
            computedMemberRatio: Double,
            encodedExecutionDensity: Double,
            hexIdentifierRatio: Double,
            highEntropyLiteralRatio: Double,
            indirectExecutionChain: Double,
            stringArrayIndirection: Double
        ) {
            self.computedMemberRatio = computedMemberRatio
            self.encodedExecutionDensity = encodedExecutionDensity
            self.hexIdentifierRatio = hexIdentifierRatio
            self.highEntropyLiteralRatio = highEntropyLiteralRatio
            self.indirectExecutionChain = indirectExecutionChain
            self.stringArrayIndirection = stringArrayIndirection
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "pending": .pending
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .pending: "pending"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script {
    public enum ApprovalScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionHistory: Hashable, Sendable, JSON.Coded {
        public var actor: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.DecisionHistory.Actor
        public var status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.DecisionHistory.Status
        public var timestamp: Double
        @Named("userId")
        public var userId: String
        @Named("approvalRuleKey")
        public var approvalRuleKey: String?
        public var hash: String?
        public var justification: String?
        @Named("ruleCreatedAt")
        public var ruleCreatedAt: Double?
        public var source: String?

        public init(
            actor: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.DecisionHistory.Actor,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.DecisionHistory.Status,
            timestamp: Double,
            userId: String,
            approvalRuleKey: String? = nil,
            hash: String? = nil,
            justification: String? = nil,
            ruleCreatedAt: Double? = nil,
            source: String? = nil
        ) {
            self.actor = actor
            self.status = status
            self.timestamp = timestamp
            self.userId = userId
            self.approvalRuleKey = approvalRuleKey
            self.hash = hash
            self.justification = justification
            self.ruleCreatedAt = ruleCreatedAt
            self.source = source
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case script
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Modifier: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.Modifier.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.Modifier.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoImported
        case crawler
        case cspReport
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticSignals: Hashable, Sendable, JSON.Coded {
        @Named("destinationHosts")
        public var destinationHosts: [String]
        @Named("hasDynamicDestinations")
        public var hasDynamicDestinations: Bool
        @Named("inputCapture")
        public var inputCapture: [String]
        @Named("networkApis")
        public var networkApis: [String]
        @Named("targetingKeywords")
        public var targetingKeywords: [String]
        public var obfuscation: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.StaticSignals.Obfuscation?

        public init(
            destinationHosts: [String],
            hasDynamicDestinations: Bool,
            inputCapture: [String],
            networkApis: [String],
            targetingKeywords: [String],
            obfuscation: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.StaticSignals.Obfuscation? = nil
        ) {
            self.destinationHosts = destinationHosts
            self.hasDynamicDestinations = hasDynamicDestinations
            self.inputCapture = inputCapture
            self.networkApis = networkApis
            self.targetingKeywords = targetingKeywords
            self.obfuscation = obfuscation
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case pending
        case rejected
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved.DecisionHistory.Actor.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved.DecisionHistory.Actor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved.DecisionHistory.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved.DecisionHistory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved.DecisionHistory.Actor.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved.DecisionHistory.Actor.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved.DecisionHistory {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved.Modifier.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved.Modifier {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionHistory: Hashable, Sendable, JSON.Coded {
        public var actor: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved.DecisionHistory.Actor
        public var status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved.DecisionHistory.Status
        public var timestamp: Double
        @Named("userId")
        public var userId: String
        @Named("approvalRuleKey")
        public var approvalRuleKey: String?
        public var hash: String?
        public var justification: String?
        @Named("ruleCreatedAt")
        public var ruleCreatedAt: Double?
        public var source: String?

        public init(
            actor: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved.DecisionHistory.Actor,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved.DecisionHistory.Status,
            timestamp: Double,
            userId: String,
            approvalRuleKey: String? = nil,
            hash: String? = nil,
            justification: String? = nil,
            ruleCreatedAt: Double? = nil,
            source: String? = nil
        ) {
            self.actor = actor
            self.status = status
            self.timestamp = timestamp
            self.userId = userId
            self.approvalRuleKey = approvalRuleKey
            self.hash = hash
            self.justification = justification
            self.ruleCreatedAt = ruleCreatedAt
            self.source = source
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Modifier: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved.Modifier.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved.Modifier.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Kind {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Pending.DecisionHistory.Actor.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Pending.DecisionHistory.Actor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Pending.DecisionHistory.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Pending.DecisionHistory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Pending.DecisionHistory.Actor.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Pending.DecisionHistory.Actor.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Pending.DecisionHistory {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Pending {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionHistory: Hashable, Sendable, JSON.Coded {
        public var actor: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Pending.DecisionHistory.Actor
        public var status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Pending.DecisionHistory.Status
        public var timestamp: Double
        @Named("userId")
        public var userId: String
        @Named("approvalRuleKey")
        public var approvalRuleKey: String?
        public var hash: String?
        public var justification: String?
        @Named("ruleCreatedAt")
        public var ruleCreatedAt: Double?
        public var source: String?

        public init(
            actor: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Pending.DecisionHistory.Actor,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Pending.DecisionHistory.Status,
            timestamp: Double,
            userId: String,
            approvalRuleKey: String? = nil,
            hash: String? = nil,
            justification: String? = nil,
            ruleCreatedAt: Double? = nil,
            source: String? = nil
        ) {
            self.actor = actor
            self.status = status
            self.timestamp = timestamp
            self.userId = userId
            self.approvalRuleKey = approvalRuleKey
            self.hash = hash
            self.justification = justification
            self.ruleCreatedAt = ruleCreatedAt
            self.source = source
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected.DecisionHistory.Actor.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected.DecisionHistory.Actor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected.DecisionHistory.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected.DecisionHistory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected.DecisionHistory.Actor.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected.DecisionHistory.Actor.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected.DecisionHistory {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected.Modifier.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected.Modifier {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionHistory: Hashable, Sendable, JSON.Coded {
        public var actor: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected.DecisionHistory.Actor
        public var status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected.DecisionHistory.Status
        public var timestamp: Double
        @Named("userId")
        public var userId: String
        @Named("approvalRuleKey")
        public var approvalRuleKey: String?
        public var hash: String?
        public var justification: String?
        @Named("ruleCreatedAt")
        public var ruleCreatedAt: Double?
        public var source: String?

        public init(
            actor: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected.DecisionHistory.Actor,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected.DecisionHistory.Status,
            timestamp: Double,
            userId: String,
            approvalRuleKey: String? = nil,
            hash: String? = nil,
            justification: String? = nil,
            ruleCreatedAt: Double? = nil,
            source: String? = nil
        ) {
            self.actor = actor
            self.status = status
            self.timestamp = timestamp
            self.userId = userId
            self.approvalRuleKey = approvalRuleKey
            self.hash = hash
            self.justification = justification
            self.ruleCreatedAt = ruleCreatedAt
            self.source = source
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Modifier: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected.Modifier.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected.Modifier.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Approved: Hashable, Sendable, JSON.Coded {
        @Named("decisionHistory")
        public var decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved.DecisionHistory]
        public var hash: String
        @Named("modifiedAt")
        public var modifiedAt: Double?
        @Named("modifiedBy")
        public var modifiedBy: String?
        public var modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved.Modifier?
        public var value: String?

        public init(
            decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved.DecisionHistory],
            hash: String,
            modifiedAt: Double? = nil,
            modifiedBy: String? = nil,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved.Modifier? = nil,
            value: String? = nil
        ) {
            self.decisionHistory = decisionHistory
            self.hash = hash
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.value = value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case header
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header {
    @Coded(keys: .snake)
    public struct Pending: Hashable, Sendable, JSON.Coded {
        @Named("decisionHistory")
        public var decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Pending.DecisionHistory]
        @Named("firstSeen")
        public var firstSeen: Double
        public var hash: String
        @Named("lastSeen")
        public var lastSeen: Double
        @Named("observationCount")
        public var observationCount: Double
        @Named("sampleDeploymentId")
        public var sampleDeploymentId: String?
        @Named("samplePath")
        public var samplePath: String?
        public var value: String?

        public init(
            decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Pending.DecisionHistory],
            firstSeen: Double,
            hash: String,
            lastSeen: Double,
            observationCount: Double,
            sampleDeploymentId: String? = nil,
            samplePath: String? = nil,
            value: String? = nil
        ) {
            self.decisionHistory = decisionHistory
            self.firstSeen = firstSeen
            self.hash = hash
            self.lastSeen = lastSeen
            self.observationCount = observationCount
            self.sampleDeploymentId = sampleDeploymentId
            self.samplePath = samplePath
            self.value = value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rejected: Hashable, Sendable, JSON.Coded {
        @Named("decisionHistory")
        public var decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected.DecisionHistory]
        public var hash: String
        @Named("modifiedAt")
        public var modifiedAt: Double?
        @Named("modifiedBy")
        public var modifiedBy: String?
        public var modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected.Modifier?
        public var value: String?

        public init(
            decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected.DecisionHistory],
            hash: String,
            modifiedAt: Double? = nil,
            modifiedBy: String? = nil,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected.Modifier? = nil,
            value: String? = nil
        ) {
            self.decisionHistory = decisionHistory
            self.hash = hash
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.value = value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.AllowlistScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "origin": .origin
            case "url": .url
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .origin: "origin"
        case .url: "url"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.ApprovalScope {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.DecisionHistory.Actor.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.DecisionHistory.Actor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.DecisionHistory.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.DecisionHistory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.DecisionHistory.Actor.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.DecisionHistory.Actor.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.DecisionHistory {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Kind {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Modifier.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Modifier {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Normalization.RuleSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Normalization {
    public enum RuleSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto-imported": .autoImported
            case "crawler": .crawler
            case "csp-report": .cspReport
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .autoImported: "auto-imported"
        case .crawler: "crawler"
        case .cspReport: "csp-report"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "pending": .pending
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .pending: "pending"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc {
    public enum AllowlistScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case origin
        case url
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc {
    public enum ApprovalScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionHistory: Hashable, Sendable, JSON.Coded {
        public var actor: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.DecisionHistory.Actor
        public var status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.DecisionHistory.Status
        public var timestamp: Double
        @Named("userId")
        public var userId: String
        @Named("approvalRuleKey")
        public var approvalRuleKey: String?
        public var hash: String?
        public var justification: String?
        @Named("ruleCreatedAt")
        public var ruleCreatedAt: Double?
        public var source: String?

        public init(
            actor: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.DecisionHistory.Actor,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.DecisionHistory.Status,
            timestamp: Double,
            userId: String,
            approvalRuleKey: String? = nil,
            hash: String? = nil,
            justification: String? = nil,
            ruleCreatedAt: Double? = nil,
            source: String? = nil
        ) {
            self.actor = actor
            self.status = status
            self.timestamp = timestamp
            self.userId = userId
            self.approvalRuleKey = approvalRuleKey
            self.hash = hash
            self.justification = justification
            self.ruleCreatedAt = ruleCreatedAt
            self.source = source
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectSrc
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Modifier: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Modifier.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Modifier.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Normalization: Hashable, Sendable, JSON.Coded {
        public var normalized: Bool
        @Named("appliedDomain")
        public var appliedDomain: String?
        public var justification: String?
        @Named("pathPattern")
        public var pathPattern: String?
        @Named("ruleSource")
        public var ruleSource: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Normalization.RuleSource?

        public init(
            normalized: Bool,
            appliedDomain: String? = nil,
            justification: String? = nil,
            pathPattern: String? = nil,
            ruleSource: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Normalization.RuleSource? = nil
        ) {
            self.normalized = normalized
            self.appliedDomain = appliedDomain
            self.justification = justification
            self.pathPattern = pathPattern
            self.ruleSource = ruleSource
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoImported
        case crawler
        case cspReport
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case pending
        case rejected
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("script") {
                    return .script(try VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("connectSrc") {
                    return .connectSrc(try VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("header") {
                    return .header(try VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .script(let value): try VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.coder.json(value)
                case .header(let value): try VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.coder.json(value)
                case .connectSrc(let value): try VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Script: Hashable, Sendable, JSON.Coded {
        @Named("decisionHistory")
        public var decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.DecisionHistory]
        @Named("firstSeen")
        public var firstSeen: Double
        public var id: String
        public let kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.Kind
        @Named("lastChecked")
        public var lastChecked: Double
        @Named("lastSeen")
        public var lastSeen: Double
        @Named("seenInPreview")
        public var seenInPreview: Bool
        @Named("seenInProduction")
        public var seenInProduction: Bool
        @Named("seenOnPages")
        public var seenOnPages: [String]
        public var source: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.Source
        public var status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.Status
        @Named("approvalRuleKey")
        public var approvalRuleKey: String?
        @Named("approvalScope")
        public var approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.ApprovalScope?
        @Named("astHash")
        public var astHash: String?
        @Named("contentHash")
        public var contentHash: String?
        public var justification: String?
        @Named("modifiedAt")
        public var modifiedAt: Double?
        @Named("modifiedBy")
        public var modifiedBy: String?
        public var modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.Modifier?
        @Named("staticSignals")
        public var staticSignals: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.StaticSignals?

        public init(
            decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.DecisionHistory],
            firstSeen: Double,
            id: String,
            lastChecked: Double,
            lastSeen: Double,
            seenInPreview: Bool,
            seenInProduction: Bool,
            seenOnPages: [String],
            source: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.Source,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.Status,
            approvalRuleKey: String? = nil,
            approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.ApprovalScope? = nil,
            astHash: String? = nil,
            contentHash: String? = nil,
            justification: String? = nil,
            modifiedAt: Double? = nil,
            modifiedBy: String? = nil,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.Modifier? = nil,
            staticSignals: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.StaticSignals? = nil
        ) {
            self.decisionHistory = decisionHistory
            self.firstSeen = firstSeen
            self.id = id
            self.lastChecked = lastChecked
            self.lastSeen = lastSeen
            self.seenInPreview = seenInPreview
            self.seenInProduction = seenInProduction
            self.seenOnPages = seenOnPages
            self.source = source
            self.status = status
            self.approvalRuleKey = approvalRuleKey
            self.approvalScope = approvalScope
            self.astHash = astHash
            self.contentHash = contentHash
            self.justification = justification
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.staticSignals = staticSignals
            self.kind = .script
        }

        private init(
            decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.DecisionHistory],
            firstSeen: Double,
            id: String,
            kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.Kind,
            lastChecked: Double,
            lastSeen: Double,
            seenInPreview: Bool,
            seenInProduction: Bool,
            seenOnPages: [String],
            source: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.Source,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.Status,
            approvalRuleKey: String?,
            approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.ApprovalScope?,
            astHash: String?,
            contentHash: String?,
            justification: String?,
            modifiedAt: Double?,
            modifiedBy: String?,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.Modifier?,
            staticSignals: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script.StaticSignals?
        ) {
            self.decisionHistory = decisionHistory
            self.firstSeen = firstSeen
            self.id = id
            self.kind = kind
            self.lastChecked = lastChecked
            self.lastSeen = lastSeen
            self.seenInPreview = seenInPreview
            self.seenInProduction = seenInProduction
            self.seenOnPages = seenOnPages
            self.source = source
            self.status = status
            self.approvalRuleKey = approvalRuleKey
            self.approvalScope = approvalScope
            self.astHash = astHash
            self.contentHash = contentHash
            self.justification = justification
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.staticSignals = staticSignals
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Header: Hashable, Sendable, JSON.Coded {
        public var approved: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved]
        @Named("headerName")
        public var headerName: String
        public var id: String
        public let kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Kind
        public var pending: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Pending]
        public var rejected: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected]

        public init(
            approved: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved],
            headerName: String,
            id: String,
            pending: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Pending],
            rejected: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected]
        ) {
            self.approved = approved
            self.headerName = headerName
            self.id = id
            self.pending = pending
            self.rejected = rejected
            self.kind = .header
        }

        private init(
            approved: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Approved],
            headerName: String,
            id: String,
            kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Kind,
            pending: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Pending],
            rejected: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header.Rejected]
        ) {
            self.approved = approved
            self.headerName = headerName
            self.id = id
            self.kind = kind
            self.pending = pending
            self.rejected = rejected
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectSrc: Hashable, Sendable, JSON.Coded {
        @Named("decisionHistory")
        public var decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.DecisionHistory]
        @Named("firstSeen")
        public var firstSeen: Double
        public var id: String
        @Named("initiatingScripts")
        public var initiatingScripts: [String]
        public let kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Kind
        @Named("lastSeen")
        public var lastSeen: Double
        @Named("seenInPreview")
        public var seenInPreview: Bool
        @Named("seenInProduction")
        public var seenInProduction: Bool
        @Named("seenOnPages")
        public var seenOnPages: [String]
        public var source: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Source
        public var status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Status
        @Named("allowlistedValue")
        public var allowlistedValue: String?
        @Named("allowlistScope")
        public var allowlistScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.AllowlistScope?
        @Named("approvalScope")
        public var approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.ApprovalScope?
        public var justification: String?
        @Named("modifiedAt")
        public var modifiedAt: Double?
        @Named("modifiedBy")
        public var modifiedBy: String?
        public var modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Modifier?
        public var normalization: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Normalization?

        public init(
            decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.DecisionHistory],
            firstSeen: Double,
            id: String,
            initiatingScripts: [String],
            lastSeen: Double,
            seenInPreview: Bool,
            seenInProduction: Bool,
            seenOnPages: [String],
            source: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Source,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Status,
            allowlistedValue: String? = nil,
            allowlistScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.AllowlistScope? = nil,
            approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.ApprovalScope? = nil,
            justification: String? = nil,
            modifiedAt: Double? = nil,
            modifiedBy: String? = nil,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Modifier? = nil,
            normalization: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Normalization? = nil
        ) {
            self.decisionHistory = decisionHistory
            self.firstSeen = firstSeen
            self.id = id
            self.initiatingScripts = initiatingScripts
            self.lastSeen = lastSeen
            self.seenInPreview = seenInPreview
            self.seenInProduction = seenInProduction
            self.seenOnPages = seenOnPages
            self.source = source
            self.status = status
            self.allowlistedValue = allowlistedValue
            self.allowlistScope = allowlistScope
            self.approvalScope = approvalScope
            self.justification = justification
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.normalization = normalization
            self.kind = .connectSrc
        }

        private init(
            decisionHistory: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.DecisionHistory],
            firstSeen: Double,
            id: String,
            initiatingScripts: [String],
            kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Kind,
            lastSeen: Double,
            seenInPreview: Bool,
            seenInProduction: Bool,
            seenOnPages: [String],
            source: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Source,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Status,
            allowlistedValue: String?,
            allowlistScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.AllowlistScope?,
            approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.ApprovalScope?,
            justification: String?,
            modifiedAt: Double?,
            modifiedBy: String?,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Modifier?,
            normalization: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc.Normalization?
        ) {
            self.decisionHistory = decisionHistory
            self.firstSeen = firstSeen
            self.id = id
            self.initiatingScripts = initiatingScripts
            self.kind = kind
            self.lastSeen = lastSeen
            self.seenInPreview = seenInPreview
            self.seenInProduction = seenInProduction
            self.seenOnPages = seenOnPages
            self.source = source
            self.status = status
            self.allowlistedValue = allowlistedValue
            self.allowlistScope = allowlistScope
            self.approvalScope = approvalScope
            self.justification = justification
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.normalization = normalization
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object {
    public enum Items: Hashable, Sendable, JSON.Coded {
        indirect case script(VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Script)
        indirect case header(VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.Header)
        indirect case connectSrc(VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items.ConnectSrc)
        case other(JSON)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object {
    @Coded(keys: .snake)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var count: Double
        public var total: Double
        public var next: String?

        public init(count: Double, total: Double, next: String? = nil) {
            self.count = count
            self.total = total
            self.next = next
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["items", "pagination"]) { return .object(try VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.coder).json(value)
                case .object(let value): try VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List {
    public enum ListValue: Hashable, Sendable, JSON.Coded {
        indirect case script(VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Script)
        indirect case header(VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.Header)
        indirect case connectSrc(VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.ListValue.ConnectSrc)
        case other(JSON)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var items: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items]
        public var pagination: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Pagination

        public init(
            items: [VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Items],
            pagination: VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List.Object.Pagination
        ) {
            self.items = items
            self.pagination = pagination
        }
    }
}
