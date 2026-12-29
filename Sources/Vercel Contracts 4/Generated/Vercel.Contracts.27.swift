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

extension VercelContracts4.V1.Security.Firewall.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(_ query: VercelContracts4.V1.Security.Firewall.Events.Summary.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.Firewall.Events.Summary.Reply.Get
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Events.Summary: HTTP.Interface {}

extension VercelContracts4.V1.Security.Firewall.Events.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/security/firewall/events/summary"
        HTTP.Query.form(VercelContracts4.V1.Security.Firewall.Events.Summary.Request.GetQuery.self)
    }
}

extension VercelContracts4.V1.Security.Firewall.Events.Summary {
    public enum Request {}
}

extension VercelContracts4.V1.Security.Firewall.Events.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("startTimestamp")
        public var startTimestamp: Int64?
        @Named("endTimestamp")
        public var endTimestamp: Int64?
        public var hosts: String?
        public var ip: [String]?
        @Named("isActive")
        public var isActive: Bool?
        public var action: [VercelContracts4.V1.Security.Firewall.Events.Summary.Request.GetQuery.Action]?
        @Named("actionType")
        public var actionType: [VercelContracts4.V1.Security.Firewall.Events.Summary.Request.GetQuery.ActionType]?
        @Named("ruleKind")
        public var ruleKind: VercelContracts4.V1.Security.Firewall.Events.Summary.Request.GetQuery.RuleKind?
        @Named("ruleId")
        public var ruleId: [String]?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            projectId: String,
            startTimestamp: Int64? = nil,
            endTimestamp: Int64? = nil,
            hosts: String? = nil,
            ip: [String]? = nil,
            isActive: Bool? = nil,
            action: [VercelContracts4.V1.Security.Firewall.Events.Summary.Request.GetQuery.Action]? = nil,
            actionType: [VercelContracts4.V1.Security.Firewall.Events.Summary.Request.GetQuery.ActionType]? = nil,
            ruleKind: VercelContracts4.V1.Security.Firewall.Events.Summary.Request.GetQuery.RuleKind? = nil,
            ruleId: [String]? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.projectId = projectId
            self.startTimestamp = startTimestamp
            self.endTimestamp = endTimestamp
            self.hosts = hosts
            self.ip = ip
            self.isActive = isActive
            self.action = action
            self.actionType = actionType
            self.ruleKind = ruleKind
            self.ruleId = ruleId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Events.Summary {
    public enum Reply {}
}

extension VercelContracts4.V1.Security.Firewall.Events.Summary.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("blockingIps")
        public var blockingIps: Double
        @Named("byAction")
        public var byAction: [String: Double]
        @Named("byActionType")
        public var byActionType: [String: Double]
        @Named("challengingIps")
        public var challengingIps: Double
        public var other: Double
        public var total: Double

        public init(blockingIps: Double, byAction: [String: Double], byActionType: [String: Double], challengingIps: Double, other: Double, total: Double) {
            self.blockingIps = blockingIps
            self.byAction = byAction
            self.byActionType = byActionType
            self.challengingIps = challengingIps
            self.other = other
            self.total = total
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Events.Summary.Request.GetQuery.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.Events.Summary.Request.GetQuery.ActionType {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.Events.Summary.Request.GetQuery.RuleKind {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.Events.Summary.Request.GetQuery {
    public enum Action: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case deny
        case challenge
        case log
        case rateLimit = "rate_limit"
        case bypass
    }
}

extension VercelContracts4.V1.Security.Firewall.Events.Summary.Request.GetQuery {
    public enum ActionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case systemAction = "system-action"
        case customerAction = "customer-action"
    }
}

extension VercelContracts4.V1.Security.Firewall.Events.Summary.Request.GetQuery {
    public enum RuleKind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case system
        case custom
    }
}
