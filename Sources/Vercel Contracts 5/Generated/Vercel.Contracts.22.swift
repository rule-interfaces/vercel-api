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
public import Vercel_Types_1

extension VercelContracts5.V1.Drives.Fs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stat: Stat.Interface, Sendable {
        public protocol Interface {
            func get(name: String, _ query: VercelContracts5.V1.Drives.Fs.Stat.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts5.V1.Drives.Fs.Stat.Reply.Get
        }
    }
}

extension VercelContracts5.V1.Drives.Fs.Stat: HTTP.Interface {}

extension VercelContracts5.V1.Drives.Fs.Stat.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/drives"
        \.name
        "fs/stat"
        HTTP.Query.form(VercelContracts5.V1.Drives.Fs.Stat.Request.GetQuery.self)
    }
}

extension VercelContracts5.V1.Drives.Fs.Stat {
    public enum Request {}
}

extension VercelContracts5.V1.Drives.Fs.Stat.Request {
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

extension VercelContracts5.V1.Drives.Fs.Stat {
    public enum Reply {}
}

extension VercelContracts5.V1.Drives.Fs.Stat.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var stat: Vercel.DriveFsStat

        public init(stat: Vercel.DriveFsStat) {
            self.stat = stat
        }
    }
}
