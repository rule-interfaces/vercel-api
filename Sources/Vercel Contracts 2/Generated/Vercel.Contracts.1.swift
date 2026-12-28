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

extension VercelContracts2.V1.Projects.Routes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Generate: Generate.Interface, Sendable {
        public protocol Interface {
            func create(
                idOrName: String,
                _ query: VercelContracts2.V1.Projects.Routes.Generate.Request.CreateQuery,
                _ request: VercelContracts2.V1.Projects.Routes.Generate.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Routes.Generate.Reply.Create
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate: HTTP.Interface {}

extension VercelContracts2.V1.Projects.Routes.Generate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.idOrName
        "routes/generate"
        HTTP.Query.form(VercelContracts2.V1.Projects.Routes.Generate.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Projects.Routes.Generate.Request.Create.self)
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.Routes.Generate.Request {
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

extension VercelContracts2.V1.Projects.Routes.Generate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var prompt: String
        @Named("currentRoute")
        public var currentRoute: VercelContracts2.V1.Projects.Routes.Generate.Request.Create.CurrentRoute?

        public init(prompt: String, currentRoute: VercelContracts2.V1.Projects.Routes.Generate.Request.Create.CurrentRoute? = nil) {
            self.prompt = prompt
            self.currentRoute = currentRoute
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate {
    public enum Reply {}
}

extension VercelContracts2.V1.Projects.Routes.Generate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var error: String?
        public var route: VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route?

        public init(error: String? = nil, route: VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route? = nil) {
            self.error = error
            self.route = route
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate.Request.Create.CurrentRoute.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var value: String?
        public var op: String?

        public init(key: String? = nil, value: String? = nil, op: String? = nil) {
            self.key = key
            self.value = value
            self.op = op
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate.Request.Create.CurrentRoute {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PathCondition: Hashable, Sendable, JSON.Coded {
        public var value: String?
        public var syntax: String?

        public init(value: String? = nil, syntax: String? = nil) {
            self.value = value
            self.syntax = syntax
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate.Request.Create.CurrentRoute {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var `operator`: String?
        public var key: String?
        public var value: String?
        public var missing: Bool?

        public init(field: String? = nil, operator: String? = nil, key: String? = nil, value: String? = nil, missing: Bool? = nil) {
            self.field = field
            self.`operator` = `operator`
            self.key = key
            self.value = value
            self.missing = missing
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate.Request.Create.CurrentRoute {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actions: Hashable, Sendable, JSON.Coded {
        public var type: String?
        @Named("subType")
        public var subType: String?
        public var dest: String?
        public var status: Int64?
        public var headers: [VercelContracts2.V1.Projects.Routes.Generate.Request.Create.CurrentRoute.Actions.Headers]?

        public init(
            type: String? = nil,
            subType: String? = nil,
            dest: String? = nil,
            status: Int64? = nil,
            headers: [VercelContracts2.V1.Projects.Routes.Generate.Request.Create.CurrentRoute.Actions.Headers]? = nil
        ) {
            self.type = type
            self.subType = subType
            self.dest = dest
            self.status = status
            self.headers = headers
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurrentRoute: Hashable, Sendable, JSON.Coded {
        @Named("pathCondition")
        public var pathCondition: VercelContracts2.V1.Projects.Routes.Generate.Request.Create.CurrentRoute.PathCondition
        public var actions: [VercelContracts2.V1.Projects.Routes.Generate.Request.Create.CurrentRoute.Actions]
        public var name: String?
        public var description: String?
        @Named("caseSensitive")
        public var caseSensitive: Bool?
        public var conditions: [VercelContracts2.V1.Projects.Routes.Generate.Request.Create.CurrentRoute.Conditions]?

        public init(
            pathCondition: VercelContracts2.V1.Projects.Routes.Generate.Request.Create.CurrentRoute.PathCondition,
            actions: [VercelContracts2.V1.Projects.Routes.Generate.Request.Create.CurrentRoute.Actions],
            name: String? = nil,
            description: String? = nil,
            caseSensitive: Bool? = nil,
            conditions: [VercelContracts2.V1.Projects.Routes.Generate.Request.Create.CurrentRoute.Conditions]? = nil
        ) {
            self.pathCondition = pathCondition
            self.actions = actions
            self.name = name
            self.description = description
            self.caseSensitive = caseSensitive
            self.conditions = conditions
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Actions.Headers.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "append": .append
            case "delete": .delete
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .append: "append"
        case .delete: "delete"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Actions.Headers {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case append
        case delete
        case set
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Actions.SubType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "response-headers": .responseHeaders
            case "transform-request-header": .transformRequestHeader
            case "transform-request-query": .transformRequestQuery
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .responseHeaders: "response-headers"
        case .transformRequestHeader: "transform-request-header"
        case .transformRequestQuery: "transform-request-query"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Actions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "modify": .modify
            case "redirect": .redirect
            case "rewrite": .rewrite
            case "set-status": .setStatus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .modify: "modify"
        case .redirect: "redirect"
        case .rewrite: "rewrite"
        case .setStatus: "set-status"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var op: VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Actions.Headers.Op
        public var value: String?

        public init(key: String, op: VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Actions.Headers.Op, value: String? = nil) {
            self.key = key
            self.op = op
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Actions {
    public enum SubType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case responseHeaders
        case transformRequestHeader
        case transformRequestQuery
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Actions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case modify
        case redirect
        case rewrite
        case setStatus
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Conditions.Field {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "header": .header
            case "host": .host
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .header: "header"
        case .host: "host"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Conditions.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contains": .contains
            case "eq": .eq
            case "exists": .exists
            case "re": .re
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contains: "contains"
        case .eq: "eq"
        case .exists: "exists"
        case .re: "re"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Conditions {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case header
        case host
        case query
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Conditions {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contains
        case eq
        case exists
        case re
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.PathCondition.Syntax {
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

extension VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.PathCondition {
    public enum Syntax: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case pathToRegexp
        case regex
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actions: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Actions.TypeValue
        public var dest: String?
        public var headers: [VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Actions.Headers]?
        public var status: Double?
        @Named("subType")
        public var subType: VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Actions.SubType?

        public init(
            type: VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Actions.TypeValue,
            dest: String? = nil,
            headers: [VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Actions.Headers]? = nil,
            status: Double? = nil,
            subType: VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Actions.SubType? = nil
        ) {
            self.type = type
            self.dest = dest
            self.headers = headers
            self.status = status
            self.subType = subType
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var field: VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Conditions.Field
        public var missing: Bool
        public var `operator`: VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Conditions.Operator
        public var key: String?
        public var value: String?

        public init(
            field: VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Conditions.Field,
            missing: Bool,
            operator: VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Conditions.Operator,
            key: String? = nil,
            value: String? = nil
        ) {
            self.field = field
            self.missing = missing
            self.`operator` = `operator`
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PathCondition: Hashable, Sendable, JSON.Coded {
        public var syntax: VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.PathCondition.Syntax
        public var value: String

        public init(syntax: VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.PathCondition.Syntax, value: String) {
            self.syntax = syntax
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Generate.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Route: Hashable, Sendable, JSON.Coded {
        public var actions: [VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Actions]
        public var description: String
        public var name: String
        @Named("pathCondition")
        public var pathCondition: VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.PathCondition
        @Named("caseSensitive")
        public var caseSensitive: Bool?
        public var conditions: [VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Conditions]?

        public init(
            actions: [VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Actions],
            description: String,
            name: String,
            pathCondition: VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.PathCondition,
            caseSensitive: Bool? = nil,
            conditions: [VercelContracts2.V1.Projects.Routes.Generate.Reply.Create.Route.Conditions]? = nil
        ) {
            self.actions = actions
            self.description = description
            self.name = name
            self.pathCondition = pathCondition
            self.caseSensitive = caseSensitive
            self.conditions = conditions
        }
    }
}
