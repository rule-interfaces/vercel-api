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
public import Vercel_Types_3
public import Vercel_Types_4

extension VercelContracts2.V1.Projects.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Flags: Flags.Interface, Sendable {
        public protocol Interface {
            var versions: VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions { get }
            func list(idOrName: String, _ query: VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.ListQuery) async throws(Vercel.Failure) -> Vercel.ListTeamFlagsReply
            func replace(
                idOrName: String,
                _ query: VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.ReplaceQuery,
                _ request: VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.Replace
            ) async throws(Vercel.Failure) -> Vercel.CreateFlagReply
            func get(idOrName: String, flagIdOrSlug: String, _ query: VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.Flag
            func update(
                idOrName: String,
                flagIdOrSlug: String,
                _ query: VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.UpdateQuery,
                _ request: VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.Update
            ) async throws(Vercel.Failure) -> Vercel.CreateFlagReply
            func delete(idOrName: String, flagIdOrSlug: String, _ query: VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags: HTTP.Interface {}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "feature-flags/flags"
        HTTP.Query.form(VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.ListQuery.self)
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/projects"
        \.idOrName
        "feature-flags/flags"
        HTTP.Query.form(VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.ReplaceQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.Replace.self)
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "feature-flags/flags"
        \.flagIdOrSlug
        HTTP.Query.form(VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.GetQuery.self)
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.idOrName
        "feature-flags/flags"
        \.flagIdOrSlug
        HTTP.Query.form(VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.Update.self)
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.idOrName
        "feature-flags/flags"
        \.flagIdOrSlug
        HTTP.Query.form(VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.DeleteQuery.self)
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var state: VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.ListQuery.State?
        @Named("withMetadata")
        public var withMetadata: Bool?
        public var limit: Int64?
        public var cursor: String?
        public var search: String?
        public var tags: [String]?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            state: VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.ListQuery.State? = nil,
            withMetadata: Bool? = nil,
            limit: Int64? = nil,
            cursor: String? = nil,
            search: String? = nil,
            tags: [String]? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.state = state
            self.withMetadata = withMetadata
            self.limit = limit
            self.cursor = cursor
            self.search = search
            self.tags = tags
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var environments: VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments
        public var slug: String
        public var kind: VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.Replace.Kind
        public var variants: [Vercel.Variants2]?
        public var seed: Double?
        public var description: String?
        public var state: VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.Replace.State?
        @Named("maintainerIds")
        public var maintainerIds: [String]?
        public var permanent: Bool?
        public var tags: [String]?

        public init(
            environments: VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments,
            slug: String,
            kind: VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.Replace.Kind,
            variants: [Vercel.Variants2]? = nil,
            seed: Double? = nil,
            description: String? = nil,
            state: VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.Replace.State? = nil,
            maintainerIds: [String]? = nil,
            permanent: Bool? = nil,
            tags: [String]? = nil
        ) {
            self.environments = environments
            self.slug = slug
            self.kind = kind
            self.variants = variants
            self.seed = seed
            self.description = description
            self.state = state
            self.maintainerIds = maintainerIds
            self.permanent = permanent
            self.tags = tags
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("ifMatch")
        public var ifMatch: String?
        @Named("withMetadata")
        public var withMetadata: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(ifMatch: String? = nil, withMetadata: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.ifMatch = ifMatch
            self.withMetadata = withMetadata
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("ifMatch")
        public var ifMatch: String?
        @Named("withMetadata")
        public var withMetadata: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(ifMatch: String? = nil, withMetadata: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.ifMatch = ifMatch
            self.withMetadata = withMetadata
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String?
        public var message: String?
        public var variants: [Vercel.Variants2]?
        public var environments: [String: Vercel.Production]?
        public var seed: Double?
        public var description: String?
        public var state: VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.Update.State?
        @Named("maintainerIds")
        public var maintainerIds: [String]?
        public var permanent: Bool?
        public var tags: [String]?

        public init(
            createdBy: String? = nil,
            message: String? = nil,
            variants: [Vercel.Variants2]? = nil,
            environments: [String: Vercel.Production]? = nil,
            seed: Double? = nil,
            description: String? = nil,
            state: VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.Update.State? = nil,
            maintainerIds: [String]? = nil,
            permanent: Bool? = nil,
            tags: [String]? = nil
        ) {
            self.createdBy = createdBy
            self.message = message
            self.variants = variants
            self.environments = environments
            self.seed = seed
            self.description = description
            self.state = state
            self.maintainerIds = maintainerIds
            self.permanent = permanent
            self.tags = tags
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("ifMatch")
        public var ifMatch: String?
        @Named("withMetadata")
        public var withMetadata: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(ifMatch: String? = nil, withMetadata: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.ifMatch = ifMatch
            self.withMetadata = withMetadata
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.ListQuery.State {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.ListQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.Replace.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "boolean": .boolean
            case "string": .string
            case "number": .number
            case "json": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .boolean: "boolean"
        case .string: "string"
        case .number: "number"
        case .json: "json"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.Replace.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Environments: Hashable, Sendable, JSON.Coded {
        public var production: Vercel.Production
        public var preview: Vercel.Production
        public var development: Vercel.Production

        public init(production: Vercel.Production, preview: Vercel.Production, development: Vercel.Production) {
            self.production = production
            self.preview = preview
            self.development = development
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.Replace {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case string
        case number
        case json
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.Replace {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.Update.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}
