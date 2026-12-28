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
public import Vercel_Types_2

extension VercelContracts9.V2.Teams.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Flags: Flags.Interface, Sendable {
        public protocol Interface {
            func list(teamId: String, _ query: VercelContracts9.V2.Teams.FeatureFlags.Flags.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts9.V2.Teams.FeatureFlags.Flags.Reply.List
        }
    }
}

extension VercelContracts9.V2.Teams.FeatureFlags.Flags: HTTP.Interface {}

extension VercelContracts9.V2.Teams.FeatureFlags.Flags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/teams"
        \.teamId
        "feature-flags/flags"
        HTTP.Query.form(VercelContracts9.V2.Teams.FeatureFlags.Flags.Request.ListQuery.self)
    }
}

extension VercelContracts9.V2.Teams.FeatureFlags.Flags {
    public enum Request {}
}

extension VercelContracts9.V2.Teams.FeatureFlags.Flags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var state: VercelContracts9.V2.Teams.FeatureFlags.Flags.Request.ListQuery.State?
        public var limit: Int64?
        public var cursor: String?
        public var search: String?
        public var kind: VercelContracts9.V2.Teams.FeatureFlags.Flags.Request.ListQuery.Kind?
        public var tags: [String]?
        @Named("createdBy")
        public var createdBy: String?
        @Named("maintainerIds")
        public var maintainerIds: [String]?
        @Named("includeMarketplaceFlags")
        public var includeMarketplaceFlags: Bool?
        public var slug: String?

        public init(
            state: VercelContracts9.V2.Teams.FeatureFlags.Flags.Request.ListQuery.State? = nil,
            limit: Int64? = nil,
            cursor: String? = nil,
            search: String? = nil,
            kind: VercelContracts9.V2.Teams.FeatureFlags.Flags.Request.ListQuery.Kind? = nil,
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

extension VercelContracts9.V2.Teams.FeatureFlags.Flags {
    public enum Reply {}
}

extension VercelContracts9.V2.Teams.FeatureFlags.Flags.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var pagination: VercelContracts9.V2.Teams.FeatureFlags.Flags.Reply.List.Pagination
        public var data: [VercelContracts9.V2.Teams.FeatureFlags.Flags.Reply.List.Data]

        public init(pagination: VercelContracts9.V2.Teams.FeatureFlags.Flags.Reply.List.Pagination, data: [VercelContracts9.V2.Teams.FeatureFlags.Flags.Reply.List.Data]) {
            self.pagination = pagination
            self.data = data
        }
    }
}

extension VercelContracts9.V2.Teams.FeatureFlags.Flags.Request.ListQuery.State {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Teams.FeatureFlags.Flags.Request.ListQuery.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Teams.FeatureFlags.Flags.Request.ListQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
    }
}

extension VercelContracts9.V2.Teams.FeatureFlags.Flags.Request.ListQuery {
    public enum Kind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case boolean
        case string
        case number
        case json
    }
}

extension VercelContracts9.V2.Teams.FeatureFlags.Flags.Reply.List.Data {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["typeName"] == .string("flag") { return .flag(try Vercel.Flag.coder.parse(json: json)) }
                if json.isObject && json["typeName"] == .string("marketplaceFlag") { return .marketplaceFlag(try Vercel.MarketplaceFlag.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Vercel.Flag.coder.json(value)
                case .marketplaceFlag(let value): try Vercel.MarketplaceFlag.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Teams.FeatureFlags.Flags.Reply.List {
    @Coded(keys: .snake)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var next: String?

        public init(next: String? = nil) {
            self.next = next
        }
    }
}

extension VercelContracts9.V2.Teams.FeatureFlags.Flags.Reply.List {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case flag(Vercel.Flag)
        indirect case marketplaceFlag(Vercel.MarketplaceFlag)
        case other(JSON)
    }
}
