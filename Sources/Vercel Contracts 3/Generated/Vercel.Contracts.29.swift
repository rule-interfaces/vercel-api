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
public import Vercel_Types_3

extension VercelContracts3.V1.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Types: Types.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts3.V1.Events.Types.Request.ListQuery) async throws(Vercel.Failure) -> Vercel.ListEventTypesResponse
        }
    }
}

extension VercelContracts3.V1.Events.Types: HTTP.Interface {}

extension VercelContracts3.V1.Events.Types.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/events/types"
        HTTP.Query.form(VercelContracts3.V1.Events.Types.Request.ListQuery.self)
    }
}

extension VercelContracts3.V1.Events.Types {
    public enum Request {}
}

extension VercelContracts3.V1.Events.Types.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}
