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

extension VercelContracts10.AiGateway.Budgets.Defaults {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func get(_ query: VercelContracts10.AiGateway.Budgets.Defaults.List.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.AiGatewayBudgetDefaultList
        }
    }
}

extension VercelContracts10.AiGateway.Budgets.Defaults.List: HTTP.Interface {}

extension VercelContracts10.AiGateway.Budgets.Defaults.List.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ai-gateway/budgets/defaults/list"
        HTTP.Query.form(VercelContracts10.AiGateway.Budgets.Defaults.List.Request.GetQuery.self)
    }
}

extension VercelContracts10.AiGateway.Budgets.Defaults.List {
    public enum Request {}
}

extension VercelContracts10.AiGateway.Budgets.Defaults.List.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}
