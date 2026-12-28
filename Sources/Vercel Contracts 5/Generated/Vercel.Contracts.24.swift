public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Vercel_Types

extension VercelContracts5.V1.Drives.Fs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Read: Read.Interface, Sendable {
        public protocol Interface {
            func get(name: String, _ query: VercelContracts5.V1.Drives.Fs.Read.Request.GetQuery) async throws(Vercel.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Byte]>
        }
    }
}

extension VercelContracts5.V1.Drives.Fs.Read: HTTP.Interface {}

extension VercelContracts5.V1.Drives.Fs.Read.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/drives"
        \.name
        "fs/read"
        HTTP.Query.form(VercelContracts5.V1.Drives.Fs.Read.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Octets>, Vercel.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Octets()), or: Vercel.Failure.refusal)
    }
}

extension VercelContracts5.V1.Drives.Fs.Read {
    public enum Request {}
}

extension VercelContracts5.V1.Drives.Fs.Read.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var path: String
        @Named("projectId")
        public var projectId: String?
        public var ref: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(path: String, projectId: String? = nil, ref: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.path = path
            self.projectId = projectId
            self.ref = ref
            self.teamId = teamId
            self.slug = slug
        }
    }
}
