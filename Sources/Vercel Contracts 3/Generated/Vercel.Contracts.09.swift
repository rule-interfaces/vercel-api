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

extension VercelContracts3.V1.Drives.Fs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rm: Rm.Interface, Sendable {
        public protocol Interface {
            func create(name: String, _ query: VercelContracts3.V1.Drives.Fs.Rm.Request.CreateQuery, _ request: VercelContracts3.V1.Drives.Fs.Rm.Request.Create) async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts3.V1.Drives.Fs.Rm: HTTP.Interface {}

extension VercelContracts3.V1.Drives.Fs.Rm.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/drives"
        \.name
        "fs/rm"
        HTTP.Query.form(VercelContracts3.V1.Drives.Fs.Rm.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts3.V1.Drives.Fs.Rm.Request.Create.self)
    }
}

extension VercelContracts3.V1.Drives.Fs.Rm {
    public enum Request {}
}

extension VercelContracts3.V1.Drives.Fs.Rm.Request {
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

extension VercelContracts3.V1.Drives.Fs.Rm.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var recursive: Bool?
        @Named("ifRevision")
        public var ifRevision: String?

        public init(path: String, recursive: Bool? = nil, ifRevision: String? = nil) {
            self.path = path
            self.recursive = recursive
            self.ifRevision = ifRevision
        }
    }
}
