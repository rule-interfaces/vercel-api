import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Vercel_Types

extension VercelContracts3.V1.Teams.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Flags: Flags.Interface, Sendable {
        public protocol Interface {
            func list(teamId: String, _ query: VercelContracts3.V1.Teams.FeatureFlags.Flags.Request.ListQuery) async throws(Vercel.Failure) -> Vercel.ListTeamFlagsReply
        }
    }
}

extension VercelContracts3.V1.Teams.FeatureFlags.Flags: HTTP.Interface {}

extension VercelContracts3.V1.Teams.FeatureFlags.Flags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/teams"
        \.teamId
        "feature-flags/flags"
        HTTP.Query.form(VercelContracts3.V1.Teams.FeatureFlags.Flags.Request.ListQuery.self)
    }
}

extension VercelContracts3.V1.Teams.FeatureFlags.Flags {
    public enum Request {}
}

extension VercelContracts3.V1.Teams.FeatureFlags.Flags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var state: VercelContracts3.V1.Teams.FeatureFlags.Flags.Request.ListQuery.State?
        @Named("withMetadata")
        public var withMetadata: Bool?
        public var limit: Int64?
        public var cursor: String?
        public var search: String?
        public var kind: VercelContracts3.V1.Teams.FeatureFlags.Flags.Request.ListQuery.Kind?
        public var tags: [String]?
        public var slug: String?

        public init(
            state: VercelContracts3.V1.Teams.FeatureFlags.Flags.Request.ListQuery.State? = nil,
            withMetadata: Bool? = nil,
            limit: Int64? = nil,
            cursor: String? = nil,
            search: String? = nil,
            kind: VercelContracts3.V1.Teams.FeatureFlags.Flags.Request.ListQuery.Kind? = nil,
            tags: [String]? = nil,
            slug: String? = nil
        ) {
            self.state = state
            self.withMetadata = withMetadata
            self.limit = limit
            self.cursor = cursor
            self.search = search
            self.kind = kind
            self.tags = tags
            self.slug = slug
        }
    }
}

extension VercelContracts3.V1.Teams.FeatureFlags.Flags.Request.ListQuery.State {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Teams.FeatureFlags.Flags.Request.ListQuery.Kind {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Teams.FeatureFlags.Flags.Request.ListQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
    }
}

extension VercelContracts3.V1.Teams.FeatureFlags.Flags.Request.ListQuery {
    public enum Kind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case boolean
        case string
        case number
        case json
    }
}
