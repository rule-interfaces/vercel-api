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

extension VercelContracts9.V2.Sandboxes.Sessions.Fs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mkdir: Mkdir.Interface, Sendable {
        public protocol Interface {
            func create(
                sessionId: String,
                _ query: VercelContracts9.V2.Sandboxes.Sessions.Fs.Mkdir.Request.CreateQuery,
                _ request: VercelContracts9.V2.Sandboxes.Sessions.Fs.Mkdir.Request.Create
            ) async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Fs.Mkdir: HTTP.Interface {}

extension VercelContracts9.V2.Sandboxes.Sessions.Fs.Mkdir.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sandboxes/sessions"
        \.sessionId
        "fs/mkdir"
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Sessions.Fs.Mkdir.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts9.V2.Sandboxes.Sessions.Fs.Mkdir.Request.Create.self)
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Fs.Mkdir {
    public enum Request {}
}

extension VercelContracts9.V2.Sandboxes.Sessions.Fs.Mkdir.Request {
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

extension VercelContracts9.V2.Sandboxes.Sessions.Fs.Mkdir.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var cwd: String?
        public var recursive: Bool?

        public init(path: String, cwd: String? = nil, recursive: Bool? = nil) {
            self.path = path
            self.cwd = cwd
            self.recursive = recursive
        }
    }
}
