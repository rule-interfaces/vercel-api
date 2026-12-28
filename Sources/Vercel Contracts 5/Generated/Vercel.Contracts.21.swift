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
    public struct Capabilities: Capabilities.Interface, Sendable {
        public protocol Interface {
            func get(name: String, _ query: VercelContracts5.V1.Drives.Fs.Capabilities.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts5.V1.Drives.Fs.Capabilities.Reply.Get
        }
    }
}

extension VercelContracts5.V1.Drives.Fs.Capabilities: HTTP.Interface {}

extension VercelContracts5.V1.Drives.Fs.Capabilities.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/drives"
        \.name
        "fs/capabilities"
        HTTP.Query.form(VercelContracts5.V1.Drives.Fs.Capabilities.Request.GetQuery.self)
    }
}

extension VercelContracts5.V1.Drives.Fs.Capabilities {
    public enum Request {}
}

extension VercelContracts5.V1.Drives.Fs.Capabilities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        public var ref: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String? = nil, ref: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.ref = ref
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V1.Drives.Fs.Capabilities {
    public enum Reply {}
}

extension VercelContracts5.V1.Drives.Fs.Capabilities.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var capabilities: Vercel.DriveFsCapabilities

        public init(capabilities: Vercel.DriveFsCapabilities) {
            self.capabilities = capabilities
        }
    }
}
