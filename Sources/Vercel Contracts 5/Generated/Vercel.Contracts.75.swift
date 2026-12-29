import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Vercel_Types

extension VercelContracts5.V2.Sandboxes.Sessions.Fs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Write: Write.Interface, Sendable {
        public protocol Interface {
            func create(
                sessionId: String,
                _ query: VercelContracts5.V2.Sandboxes.Sessions.Fs.Write.Request.CreateQuery,
                _ headers: VercelContracts5.V2.Sandboxes.Sessions.Fs.Write.Request.CreateHeaders
            ) async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions.Fs.Write: HTTP.Interface {}

extension VercelContracts5.V2.Sandboxes.Sessions.Fs.Write.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sandboxes/sessions"
        \.sessionId
        "fs/write"
        HTTP.Query.form(VercelContracts5.V2.Sandboxes.Sessions.Fs.Write.Request.CreateQuery.self)
        HTTP.Header.record(VercelContracts5.V2.Sandboxes.Sessions.Fs.Write.Request.CreateHeaders.self)
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions.Fs.Write {
    public enum Request {}
}

extension VercelContracts5.V2.Sandboxes.Sessions.Fs.Write.Request {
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

extension VercelContracts5.V2.Sandboxes.Sessions.Fs.Write.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xCwd: String?

        public init(xCwd: String? = nil) {
            self.xCwd = xCwd
        }
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions.Fs.Write.Request.CreateHeaders {
    public static var names: [String] { ["x-cwd"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xCwd: values.xCwd)
    }

    public var values: Values { .init(xCwd: xCwd) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension VercelContracts5.V2.Sandboxes.Sessions.Fs.Write.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-cwd")
        public var xCwd: String?

        public init(xCwd: String? = nil) {
            self.xCwd = xCwd
        }
    }
}
