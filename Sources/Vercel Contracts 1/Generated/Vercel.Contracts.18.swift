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

extension VercelContracts1.V1.Projects.FeatureFlags.Overrides {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sign: Sign.Interface, Sendable {
        public protocol Interface {
            func create(
                idOrName: String,
                _ query: VercelContracts1.V1.Projects.FeatureFlags.Overrides.Sign.Request.CreateQuery,
                _ request: VercelContracts1.V1.Projects.FeatureFlags.Overrides.Sign.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Overrides.Sign.Reply.Create
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Overrides.Sign: HTTP.Interface {}

extension VercelContracts1.V1.Projects.FeatureFlags.Overrides.Sign.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.idOrName
        "feature-flags/overrides/sign"
        HTTP.Query.form(VercelContracts1.V1.Projects.FeatureFlags.Overrides.Sign.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Projects.FeatureFlags.Overrides.Sign.Request.Create.self)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Overrides.Sign {
    public enum Request {}
}

extension VercelContracts1.V1.Projects.FeatureFlags.Overrides.Sign.Request {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Overrides.Sign.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var overrides: JSON
        public var environment: String?
        public var ttl: Int64?

        public init(overrides: JSON, environment: String? = nil, ttl: Int64? = nil) {
            self.overrides = overrides
            self.environment = environment
            self.ttl = ttl
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Overrides.Sign {
    public enum Reply {}
}

extension VercelContracts1.V1.Projects.FeatureFlags.Overrides.Sign.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("expiresIn")
        public var expiresIn: Double
        public var token: String

        public init(expiresIn: Double, token: String) {
            self.expiresIn = expiresIn
            self.token = token
        }
    }
}
