public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Vercel_Types

extension VercelContracts3.V1.Drives.Fs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Write: Write.Interface, Sendable {
        public protocol Interface {
            func create(name: String, _ query: VercelContracts3.V1.Drives.Fs.Write.Request.CreateQuery, _ request: [Byte]) async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts3.V1.Drives.Fs.Write: HTTP.Interface {}

extension VercelContracts3.V1.Drives.Fs.Write.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/drives"
        \.name
        "fs/write"
        HTTP.Query.form(VercelContracts3.V1.Drives.Fs.Write.Request.CreateQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension VercelContracts3.V1.Drives.Fs.Write {
    public enum Request {}
}

extension VercelContracts3.V1.Drives.Fs.Write.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var path: String
        @Named("projectId")
        public var projectId: String?
        public var mode: String?
        @Named("ifRevision")
        public var ifRevision: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(path: String, projectId: String? = nil, mode: String? = nil, ifRevision: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.path = path
            self.projectId = projectId
            self.mode = mode
            self.ifRevision = ifRevision
            self.teamId = teamId
            self.slug = slug
        }
    }
}
