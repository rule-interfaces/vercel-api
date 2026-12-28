import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Vercel_Types
public import Vercel_Types_2

extension VercelContracts10.AiGateway.Budgets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func get(_ query: VercelContracts10.AiGateway.Budgets.List.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.AiGatewayBudgetList
        }
    }
}

extension VercelContracts10.AiGateway.Budgets.List: HTTP.Interface {}

extension VercelContracts10.AiGateway.Budgets.List.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ai-gateway/budgets/list"
        HTTP.Query.form(VercelContracts10.AiGateway.Budgets.List.Request.GetQuery.self)
    }
}

extension VercelContracts10.AiGateway.Budgets.List {
    public enum Request {}
}

extension VercelContracts10.AiGateway.Budgets.List.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("scopeType")
        public var scopeType: VercelContracts10.AiGateway.Budgets.List.Request.GetQuery.ScopeType?
        @Named("includeDefaultCovered")
        public var includeDefaultCovered: VercelContracts10.AiGateway.Budgets.List.Request.GetQuery.IncludeDefaultCovered?
        public var limit: Int64?
        public var cursor: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            scopeType: VercelContracts10.AiGateway.Budgets.List.Request.GetQuery.ScopeType? = nil,
            includeDefaultCovered: VercelContracts10.AiGateway.Budgets.List.Request.GetQuery.IncludeDefaultCovered? = nil,
            limit: Int64? = nil,
            cursor: String? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.scopeType = scopeType
            self.includeDefaultCovered = includeDefaultCovered
            self.limit = limit
            self.cursor = cursor
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.AiGateway.Budgets.List.Request.GetQuery.ScopeType {
    public var description: String { rawValue }
}

extension VercelContracts10.AiGateway.Budgets.List.Request.GetQuery.IncludeDefaultCovered {
    public var description: String { rawValue }
}

extension VercelContracts10.AiGateway.Budgets.List.Request.GetQuery {
    public enum ScopeType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case team
        case project
        case user
        case app
        case apiKey = "api-key"
    }
}

extension VercelContracts10.AiGateway.Budgets.List.Request.GetQuery {
    public enum IncludeDefaultCovered: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}
