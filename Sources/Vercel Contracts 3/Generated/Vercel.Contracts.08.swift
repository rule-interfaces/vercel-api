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
import JSON
public import Vercel_Types
public import Vercel_Types_1

extension VercelContracts3.V1.Drives.Fs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Import: Import.Interface, Sendable {
        public protocol Interface {
            func create(name: String, _ query: VercelContracts3.V1.Drives.Fs.Import.Request.CreateQuery, _ request: [Byte]) async throws(Vercel.Failure) -> Vercel.FlushDriveFsReply
        }
    }
}

extension VercelContracts3.V1.Drives.Fs.Import: HTTP.Interface {}

extension VercelContracts3.V1.Drives.Fs.Import.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/drives"
        \.name
        "fs/import"
        HTTP.Query.form(VercelContracts3.V1.Drives.Fs.Import.Request.CreateQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "x-tar"))
    }
}

extension VercelContracts3.V1.Drives.Fs.Import {
    public enum Request {}
}

extension VercelContracts3.V1.Drives.Fs.Import.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        public var path: String?
        @Named("ifRevision")
        public var ifRevision: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String? = nil, path: String? = nil, ifRevision: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.path = path
            self.ifRevision = ifRevision
            self.teamId = teamId
            self.slug = slug
        }
    }
}
