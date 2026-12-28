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
public import Vercel_Types_1
public import Vercel_Types_2

extension VercelContracts10.AiGateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts10.AiGateway.Rules.Request.ListQuery) async throws(Vercel.Failure) -> Vercel.AiGatewayRuleList
            func create(
                _ query: VercelContracts10.AiGateway.Rules.Request.CreateQuery,
                _ request: VercelContracts10.AiGateway.Rules.Request.Create
            ) async throws(Vercel.Failure) -> Vercel.AiGatewayRule
            func update(
                _ query: VercelContracts10.AiGateway.Rules.Request.UpdateQuery,
                _ request: VercelContracts10.AiGateway.Rules.Request.Update
            ) async throws(Vercel.Failure) -> Vercel.AiGatewayRule
            func delete(_ query: VercelContracts10.AiGateway.Rules.Request.DeleteQuery) async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts10.AiGateway.Rules: HTTP.Interface {}

extension VercelContracts10.AiGateway.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ai-gateway/rules"
        HTTP.Query.form(VercelContracts10.AiGateway.Rules.Request.ListQuery.self)
    }
}

extension VercelContracts10.AiGateway.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ai-gateway/rules"
        HTTP.Query.form(VercelContracts10.AiGateway.Rules.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts10.AiGateway.Rules.Request.Create.self)
    }
}

extension VercelContracts10.AiGateway.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "ai-gateway/rules"
        HTTP.Query.form(VercelContracts10.AiGateway.Rules.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts10.AiGateway.Rules.Request.Update.self)
    }
}

extension VercelContracts10.AiGateway.Rules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "ai-gateway/rules"
        HTTP.Query.form(VercelContracts10.AiGateway.Rules.Request.DeleteQuery.self)
    }
}

extension VercelContracts10.AiGateway.Rules {
    public enum Request {}
}

extension VercelContracts10.AiGateway.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("includeDisabled")
        public var includeDisabled: VercelContracts10.AiGateway.Rules.Request.ListQuery.IncludeDisabled?
        public var limit: Int64?
        public var cursor: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            includeDisabled: VercelContracts10.AiGateway.Rules.Request.ListQuery.IncludeDisabled? = nil,
            limit: Int64? = nil,
            cursor: String? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.includeDisabled = includeDisabled
            self.limit = limit
            self.cursor = cursor
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.AiGateway.Rules.Request {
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

extension VercelContracts10.AiGateway.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts10.AiGateway.Rules.Request.Create.TypeValue
        public var match: VercelContracts10.AiGateway.Rules.Request.Create.Match
        public var action: VercelContracts10.AiGateway.Rules.Request.Create.Action?
        public var enabled: Bool?
        public var description: String?

        public init(
            type: VercelContracts10.AiGateway.Rules.Request.Create.TypeValue,
            match: VercelContracts10.AiGateway.Rules.Request.Create.Match,
            action: VercelContracts10.AiGateway.Rules.Request.Create.Action? = nil,
            enabled: Bool? = nil,
            description: String? = nil
        ) {
            self.type = type
            self.match = match
            self.action = action
            self.enabled = enabled
            self.description = description
        }
    }
}

extension VercelContracts10.AiGateway.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.AiGateway.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("ruleId")
        public var ruleId: String
        public var enabled: Bool?
        public var description: String?
        public var action: VercelContracts10.AiGateway.Rules.Request.Update.Action?

        public init(ruleId: String, enabled: Bool? = nil, description: String? = nil, action: VercelContracts10.AiGateway.Rules.Request.Update.Action? = nil) {
            self.ruleId = ruleId
            self.enabled = enabled
            self.description = description
            self.action = action
        }
    }
}

extension VercelContracts10.AiGateway.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("ruleId")
        public var ruleId: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(ruleId: String, teamId: String? = nil, slug: String? = nil) {
            self.ruleId = ruleId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.AiGateway.Rules.Request.ListQuery.IncludeDisabled {
    public var description: String { rawValue }
}

extension VercelContracts10.AiGateway.Rules.Request.ListQuery {
    public enum IncludeDisabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension VercelContracts10.AiGateway.Rules.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rewrite": .rewrite
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rewrite: "rewrite"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.AiGateway.Rules.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rewrite
        case deny
        case other(String)
    }
}

extension VercelContracts10.AiGateway.Rules.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var model: String

        public init(model: String) {
            self.model = model
        }
    }
}

extension VercelContracts10.AiGateway.Rules.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        @Named("rewriteModel")
        public var rewriteModel: String?
        public var reason: String?

        public init(rewriteModel: String? = nil, reason: String? = nil) {
            self.rewriteModel = rewriteModel
            self.reason = reason
        }
    }
}

extension VercelContracts10.AiGateway.Rules.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        @Named("rewriteModel")
        public var rewriteModel: String?
        public var reason: String?

        public init(rewriteModel: String? = nil, reason: String? = nil) {
            self.rewriteModel = rewriteModel
            self.reason = reason
        }
    }
}
