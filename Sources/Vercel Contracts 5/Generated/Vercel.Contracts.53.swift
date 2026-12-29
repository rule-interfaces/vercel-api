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

extension VercelContracts5.V2.Teams.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Flags: Flags.Interface, Sendable {
        public protocol Interface {
            func list(teamId: String, _ query: VercelContracts5.V2.Teams.FeatureFlags.Flags.Request.ListQuery) async throws(Vercel.Failure) -> Vercel.ListTeamFlagsV2Reply
        }
    }
}

extension VercelContracts5.V2.Teams.FeatureFlags.Flags: HTTP.Interface {}

extension VercelContracts5.V2.Teams.FeatureFlags.Flags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/teams"
        \.teamId
        "feature-flags/flags"
        HTTP.Query.form(VercelContracts5.V2.Teams.FeatureFlags.Flags.Request.ListQuery.self)
    }
}

extension VercelContracts5.V2.Teams.FeatureFlags.Flags {
    public enum Request {}
}

extension VercelContracts5.V2.Teams.FeatureFlags.Flags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var state: VercelContracts5.V2.Teams.FeatureFlags.Flags.Request.ListQuery.State?
        public var limit: Int64?
        public var cursor: String?
        public var search: String?
        public var kind: VercelContracts5.V2.Teams.FeatureFlags.Flags.Request.ListQuery.Kind?
        public var tags: [String]?
        @Named("createdBy")
        public var createdBy: String?
        @Named("maintainerIds")
        public var maintainerIds: [String]?
        @Named("includeMarketplaceFlags")
        public var includeMarketplaceFlags: Bool?
        public var slug: String?

        public init(
            state: VercelContracts5.V2.Teams.FeatureFlags.Flags.Request.ListQuery.State? = nil,
            limit: Int64? = nil,
            cursor: String? = nil,
            search: String? = nil,
            kind: VercelContracts5.V2.Teams.FeatureFlags.Flags.Request.ListQuery.Kind? = nil,
            tags: [String]? = nil,
            createdBy: String? = nil,
            maintainerIds: [String]? = nil,
            includeMarketplaceFlags: Bool? = nil,
            slug: String? = nil
        ) {
            self.state = state
            self.limit = limit
            self.cursor = cursor
            self.search = search
            self.kind = kind
            self.tags = tags
            self.createdBy = createdBy
            self.maintainerIds = maintainerIds
            self.includeMarketplaceFlags = includeMarketplaceFlags
            self.slug = slug
        }
    }
}

extension VercelContracts5.V2.Teams.FeatureFlags.Flags.Request.ListQuery.State {
    public var description: String { rawValue }
}

extension VercelContracts5.V2.Teams.FeatureFlags.Flags.Request.ListQuery.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V2.Teams.FeatureFlags.Flags.Request.ListQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
    }
}

extension VercelContracts5.V2.Teams.FeatureFlags.Flags.Request.ListQuery {
    public enum Kind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case boolean
        case string
        case number
        case json
    }
}
