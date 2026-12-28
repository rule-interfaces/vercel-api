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

extension VercelContracts3.V1.Security.Firewall.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GenerateRule: GenerateRule.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Request.CreateQuery
            ) async throws(Vercel.Failure) -> VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.GenerateRule: HTTP.Interface {}

extension VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/security/firewall/config/generate-rule"
        HTTP.Query.form(VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Request.CreateQuery.self)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.GenerateRule {
    public enum Request {}
}

extension VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.GenerateRule {
    public enum Reply {}
}

extension VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var error: String?
        public var rule: VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule?

        public init(error: String? = nil, rule: VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule? = nil) {
            self.error = error
            self.rule = rule
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: String
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: String?

        public init(algo: String, keys: [String], limit: Double, window: Double, action: String? = nil) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Redirect: Hashable, Sendable, JSON.Coded {
        public var location: String
        public var permanent: Bool

        public init(location: String, permanent: Bool) {
            self.location = location
            self.permanent = permanent
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: String
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule.Action.Mitigate.Redirect?

        public init(
            action: String,
            actionDuration: String? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule.Action.Mitigate.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var neg: Bool
        public var op: String
        public var type: String
        public var key: String?
        public var value: VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule.ConditionGroup.Conditions.Value?

        public init(
            neg: Bool,
            op: String,
            type: String,
            key: String? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule.ConditionGroup.Conditions.Value? = nil
        ) {
            self.neg = neg
            self.op = op
            self.type = type
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rule: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule.Action
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule.ConditionGroup]
        public var name: String
        public var description: String?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Reply.Create.Rule.ConditionGroup],
            name: String,
            description: String? = nil
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.name = name
            self.description = description
        }
    }
}
