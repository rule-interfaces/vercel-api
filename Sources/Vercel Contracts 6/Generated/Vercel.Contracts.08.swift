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

extension VercelContracts6.V1.Env {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unlink: Unlink.Interface, Sendable {
        public protocol Interface {
            func update(id: String, projectId: String, _ query: VercelContracts6.V1.Env.Unlink.Request.UpdateQuery) async throws(Vercel.Failure) -> VercelContracts6.V1.Env.Unlink.Reply.Update
        }
    }
}

extension VercelContracts6.V1.Env.Unlink: HTTP.Interface {}

extension VercelContracts6.V1.Env.Unlink.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/env"
        \.id
        "unlink"
        \.projectId
        HTTP.Query.form(VercelContracts6.V1.Env.Unlink.Request.UpdateQuery.self)
    }
}

extension VercelContracts6.V1.Env.Unlink {
    public enum Request {}
}

extension VercelContracts6.V1.Env.Unlink.Request {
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

extension VercelContracts6.V1.Env.Unlink {
    public enum Reply {}
}

extension VercelContracts6.V1.Env.Unlink.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
