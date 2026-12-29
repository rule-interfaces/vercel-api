public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Vercel_Types

extension VercelContracts3.V1.Drives.Fs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func get(name: String, _ query: VercelContracts3.V1.Drives.Fs.Export.Request.GetQuery) async throws(Vercel.Failure) -> [Byte]
        }
    }
}

extension VercelContracts3.V1.Drives.Fs.Export: HTTP.Interface {}

extension VercelContracts3.V1.Drives.Fs.Export.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/drives"
        \.name
        "fs/export"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/x-tar"))
        HTTP.Query.form(VercelContracts3.V1.Drives.Fs.Export.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Vercel.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "x-tar"), or: Vercel.Failure.refusal)
    }
}

extension VercelContracts3.V1.Drives.Fs.Export {
    public enum Request {}
}

extension VercelContracts3.V1.Drives.Fs.Export.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        public var path: String?
        public var since: String?
        public var expiration: [String: String]?
        public var format: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String? = nil, path: String? = nil, since: String? = nil, expiration: [String: String]? = nil, format: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.path = path
            self.since = since
            self.expiration = expiration
            self.format = format
            self.teamId = teamId
            self.slug = slug
        }
    }
}
