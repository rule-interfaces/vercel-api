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

extension VercelContracts5.V1.Drives.Fs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Flush: Flush.Interface, Sendable {
        public protocol Interface {
            func create(name: String, _ query: VercelContracts5.V1.Drives.Fs.Flush.Request.CreateQuery) async throws(Vercel.Failure) -> VercelContracts5.V1.Drives.Fs.Flush.Reply.Create
        }
    }
}

extension VercelContracts5.V1.Drives.Fs.Flush: HTTP.Interface {}

extension VercelContracts5.V1.Drives.Fs.Flush.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/drives"
        \.name
        "fs/flush"
        HTTP.Query.form(VercelContracts5.V1.Drives.Fs.Flush.Request.CreateQuery.self)
    }
}

extension VercelContracts5.V1.Drives.Fs.Flush {
    public enum Request {}
}

extension VercelContracts5.V1.Drives.Fs.Flush.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V1.Drives.Fs.Flush {
    public enum Reply {}
}

extension VercelContracts5.V1.Drives.Fs.Flush.Reply {
    @Coded(keys: .snake)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var revision: String?

        public init(revision: String? = nil) {
            self.revision = revision
        }
    }
}
