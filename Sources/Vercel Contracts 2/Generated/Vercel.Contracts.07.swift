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
public import Vercel_Types_2

extension VercelContracts2.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SharedConnectLinks: SharedConnectLinks.Interface, Sendable {
        public protocol Interface {
            func update(
                idOrName: String,
                _ query: VercelContracts2.V1.Projects.SharedConnectLinks.Request.UpdateQuery,
                _ request: VercelContracts2.V1.Projects.SharedConnectLinks.Request.Update
            ) async throws(Vercel.Failure) -> [Vercel.NewConnectConfigurations]
        }
    }
}

extension VercelContracts2.V1.Projects.SharedConnectLinks: HTTP.Interface {}

extension VercelContracts2.V1.Projects.SharedConnectLinks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.idOrName
        "shared-connect-links"
        HTTP.Query.form(VercelContracts2.V1.Projects.SharedConnectLinks.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Projects.SharedConnectLinks.Request.Update.self)
    }
}

extension VercelContracts2.V1.Projects.SharedConnectLinks {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.SharedConnectLinks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.SharedConnectLinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var builds: Bool?
        public var regions: [String]?

        public init(builds: Bool? = nil, regions: [String]? = nil) {
            self.builds = builds
            self.regions = regions
        }
    }
}
