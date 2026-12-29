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

extension VercelContracts4.V1.Security.Firewall {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var summary: VercelContracts4.V1.Security.Firewall.Events.Summary { get }
            func list(_ query: VercelContracts4.V1.Security.Firewall.Events.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.Firewall.Events.Reply.List
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Events: HTTP.Interface {}

extension VercelContracts4.V1.Security.Firewall.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/security/firewall/events"
        HTTP.Query.form(VercelContracts4.V1.Security.Firewall.Events.Request.ListQuery.self)
    }
}

extension VercelContracts4.V1.Security.Firewall.Events {
    public enum Request {}
}

extension VercelContracts4.V1.Security.Firewall.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        public var sort: VercelContracts4.V1.Security.Firewall.Events.Request.ListQuery.Sort?
        public var limit: Int64?
        public var cursor: String?
        @Named("startTimestamp")
        public var startTimestamp: Int64?
        @Named("endTimestamp")
        public var endTimestamp: Int64?
        public var hosts: String?
        public var ip: [String]?
        @Named("isActive")
        public var isActive: Bool?
        public var action: [VercelContracts4.V1.Security.Firewall.Events.Request.ListQuery.Action]?
        @Named("actionType")
        public var actionType: [VercelContracts4.V1.Security.Firewall.Events.Request.ListQuery.ActionType]?
        @Named("ruleKind")
        public var ruleKind: VercelContracts4.V1.Security.Firewall.Events.Request.ListQuery.RuleKind?
        @Named("ruleId")
        public var ruleId: [String]?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            projectId: String,
            sort: VercelContracts4.V1.Security.Firewall.Events.Request.ListQuery.Sort? = nil,
            limit: Int64? = nil,
            cursor: String? = nil,
            startTimestamp: Int64? = nil,
            endTimestamp: Int64? = nil,
            hosts: String? = nil,
            ip: [String]? = nil,
            isActive: Bool? = nil,
            action: [VercelContracts4.V1.Security.Firewall.Events.Request.ListQuery.Action]? = nil,
            actionType: [VercelContracts4.V1.Security.Firewall.Events.Request.ListQuery.ActionType]? = nil,
            ruleKind: VercelContracts4.V1.Security.Firewall.Events.Request.ListQuery.RuleKind? = nil,
            ruleId: [String]? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.projectId = projectId
            self.sort = sort
            self.limit = limit
            self.cursor = cursor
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

extension VercelContracts4.V1.Security.Firewall.Events {
    public enum Reply {}
}

extension VercelContracts4.V1.Security.Firewall.Events.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var actions: [VercelContracts4.V1.Security.Firewall.Events.Reply.List.Actions]
        public var pagination: VercelContracts4.V1.Security.Firewall.Events.Reply.List.Pagination

        public init(actions: [VercelContracts4.V1.Security.Firewall.Events.Reply.List.Actions], pagination: VercelContracts4.V1.Security.Firewall.Events.Reply.List.Pagination) {
            self.actions = actions
            self.pagination = pagination
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Events.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.Events.Request.ListQuery.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.Events.Request.ListQuery.ActionType {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.Events.Request.ListQuery.RuleKind {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.Events.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case startTimeDesc = "startTime:desc"
        case startTimeAsc = "startTime:asc"
    }
}

extension VercelContracts4.V1.Security.Firewall.Events.Request.ListQuery {
    public enum Action: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case deny
        case challenge
        case log
        case rateLimit = "rate_limit"
        case bypass
    }
}

extension VercelContracts4.V1.Security.Firewall.Events.Request.ListQuery {
    public enum ActionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case systemAction = "system-action"
        case customerAction = "customer-action"
    }
}

extension VercelContracts4.V1.Security.Firewall.Events.Request.ListQuery {
    public enum RuleKind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case system
        case custom
    }
}

extension VercelContracts4.V1.Security.Firewall.Events.Reply.List {
    @Coded(keys: .snake)
    public struct Actions: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var actionType: String
        public var count: Double
        @Named("endTime")
        public var endTime: String
        public var host: String
        @Named("isActive")
        public var isActive: Bool
        public var publicIp: String
        @Named("startTime")
        public var startTime: String
        @Named("ruleId")
        public var ruleId: String?
        @Named("ruleName")
        public var ruleName: String?

        public init(
            action: String,
            actionType: String,
            count: Double,
            endTime: String,
            host: String,
            isActive: Bool,
            publicIp: String,
            startTime: String,
            ruleId: String? = nil,
            ruleName: String? = nil
        ) {
            self.action = action
            self.actionType = actionType
            self.count = count
            self.endTime = endTime
            self.host = host
            self.isActive = isActive
            self.publicIp = publicIp
            self.startTime = startTime
            self.ruleId = ruleId
            self.ruleName = ruleName
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Events.Reply.List {
    @Coded(keys: .snake)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        @Named("hasMore")
        public var hasMore: Bool
        public var next: String?

        public init(hasMore: Bool, next: String? = nil) {
            self.hasMore = hasMore
            self.next = next
        }
    }
}
