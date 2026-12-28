public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts9.V2.Sandboxes.Sessions.Fs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Read: Read.Interface, Sendable {
        public protocol Interface {
            func create(
                sessionId: String,
                _ query: VercelContracts9.V2.Sandboxes.Sessions.Fs.Read.Request.CreateQuery,
                _ request: VercelContracts9.V2.Sandboxes.Sessions.Fs.Read.Request.Create
            ) async throws(Vercel.Failure) -> [Byte]
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Fs.Read: HTTP.Interface {}

extension VercelContracts9.V2.Sandboxes.Sessions.Fs.Read.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sandboxes/sessions"
        \.sessionId
        "fs/read"
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Sessions.Fs.Read.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts9.V2.Sandboxes.Sessions.Fs.Read.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Vercel.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Vercel.Failure.refusal)
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Fs.Read {
    public enum Request {}
}

extension VercelContracts9.V2.Sandboxes.Sessions.Fs.Read.Request {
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

extension VercelContracts9.V2.Sandboxes.Sessions.Fs.Read.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var cwd: String?

        public init(path: String, cwd: String? = nil) {
            self.path = path
            self.cwd = cwd
        }
    }
}
