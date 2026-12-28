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

extension VercelContracts12.Web.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Toggle: Toggle.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts12.Web.Insights.Toggle.Request.CreateQuery,
                _ request: VercelContracts12.Web.Insights.Toggle.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts12.Web.Insights.Toggle.Reply.Create
        }
    }
}

extension VercelContracts12.Web.Insights.Toggle: HTTP.Interface {}

extension VercelContracts12.Web.Insights.Toggle.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "web/insights/toggle"
        HTTP.Query.form(VercelContracts12.Web.Insights.Toggle.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts12.Web.Insights.Toggle.Request.Create.self)
    }
}

extension VercelContracts12.Web.Insights.Toggle {
    public enum Request {}
}

extension VercelContracts12.Web.Insights.Toggle.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String

        public init(projectId: String) {
            self.projectId = projectId
        }
    }
}

extension VercelContracts12.Web.Insights.Toggle.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var value: Bool

        public init(value: Bool) {
            self.value = value
        }
    }
}

extension VercelContracts12.Web.Insights.Toggle {
    public enum Reply {}
}

extension VercelContracts12.Web.Insights.Toggle.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var value: Bool

        public init(value: Bool) {
            self.value = value
        }
    }
}
