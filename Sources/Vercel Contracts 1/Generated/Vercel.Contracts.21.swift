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

extension VercelContracts1.V1.Projects.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Flags: Flags.Interface, Sendable {
        public protocol Interface {
            var versions: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions { get }
            func list(
                idOrName: String,
                _ query: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.List
            func replace(
                idOrName: String,
                _ query: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.ReplaceQuery,
                _ request: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace
            func get(idOrName: String, flagIdOrSlug: String, _ query: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.Flag
            func update(
                idOrName: String,
                flagIdOrSlug: String,
                _ query: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.UpdateQuery,
                _ request: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update
            func delete(idOrName: String, flagIdOrSlug: String, _ query: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags: HTTP.Interface {}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "feature-flags/flags"
        HTTP.Query.form(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.ListQuery.self)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/projects"
        \.idOrName
        "feature-flags/flags"
        HTTP.Query.form(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.ReplaceQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.self)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "feature-flags/flags"
        \.flagIdOrSlug
        HTTP.Query.form(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.GetQuery.self)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.idOrName
        "feature-flags/flags"
        \.flagIdOrSlug
        HTTP.Query.form(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.self)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.idOrName
        "feature-flags/flags"
        \.flagIdOrSlug
        HTTP.Query.form(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.DeleteQuery.self)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags {
    public enum Request {}
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var state: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.ListQuery.State?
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
            state: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.ListQuery.State? = nil,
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var environments: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments
        public var slug: String
        public var kind: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Kind
        public var variants: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Variants]?
        public var seed: Double?
        public var description: String?
        public var state: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.State?
        @Named("maintainerIds")
        public var maintainerIds: [String]?
        public var permanent: Bool?
        public var tags: [String]?

        public init(
            environments: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments,
            slug: String,
            kind: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Kind,
            variants: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Variants]? = nil,
            seed: Double? = nil,
            description: String? = nil,
            state: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.State? = nil,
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String?
        public var message: String?
        public var variants: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Variants]?
        public var environments: [String: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments]?
        public var seed: Double?
        public var description: String?
        public var state: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.State?
        @Named("maintainerIds")
        public var maintainerIds: [String]?
        public var permanent: Bool?
        public var tags: [String]?

        public init(
            createdBy: String? = nil,
            message: String? = nil,
            variants: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Variants]? = nil,
            environments: [String: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments]? = nil,
            seed: Double? = nil,
            description: String? = nil,
            state: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.State? = nil,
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags {
    public enum Reply {}
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Vercel.Flag]
        public var pagination: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.List.Pagination

        public init(data: [Vercel.Flag], pagination: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.List.Pagination) {
            self.data = data
            self.pagination = pagination
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public var environments: [String: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments]
        public var id: String
        public var kind: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Kind
        @Named("ownerId")
        public var ownerId: String
        @Named("projectId")
        public var projectId: String
        public var revision: Double
        public var seed: Double
        public var slug: String
        public var state: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.State
        @Named("typeName")
        public let typeName: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.TypeName
        @Named("updatedAt")
        public var updatedAt: Double
        public var variants: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Variants]
        public var description: String?
        @Named("maintainerIds")
        public var maintainerIds: [String]?
        public var permanent: Bool?
        @Named("seenInProduction")
        public var seenInProduction: Bool?
        public var tags: [String]?
        @Named("updatedBy")
        public var updatedBy: String?

        public init(
            createdAt: Double,
            createdBy: String,
            environments: [String: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments],
            id: String,
            kind: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Kind,
            ownerId: String,
            projectId: String,
            revision: Double,
            seed: Double,
            slug: String,
            state: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.State,
            updatedAt: Double,
            variants: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Variants],
            description: String? = nil,
            maintainerIds: [String]? = nil,
            permanent: Bool? = nil,
            seenInProduction: Bool? = nil,
            tags: [String]? = nil,
            updatedBy: String? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.environments = environments
            self.id = id
            self.kind = kind
            self.ownerId = ownerId
            self.projectId = projectId
            self.revision = revision
            self.seed = seed
            self.slug = slug
            self.state = state
            self.updatedAt = updatedAt
            self.variants = variants
            self.description = description
            self.maintainerIds = maintainerIds
            self.permanent = permanent
            self.seenInProduction = seenInProduction
            self.tags = tags
            self.updatedBy = updatedBy
            self.typeName = .flag
        }

        private init(
            createdAt: Double,
            createdBy: String,
            environments: [String: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments],
            id: String,
            kind: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Kind,
            ownerId: String,
            projectId: String,
            revision: Double,
            seed: Double,
            slug: String,
            state: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.State,
            typeName: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.TypeName,
            updatedAt: Double,
            variants: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Variants],
            description: String?,
            maintainerIds: [String]?,
            permanent: Bool?,
            seenInProduction: Bool?,
            tags: [String]?,
            updatedBy: String?
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.environments = environments
            self.id = id
            self.kind = kind
            self.ownerId = ownerId
            self.projectId = projectId
            self.revision = revision
            self.seed = seed
            self.slug = slug
            self.state = state
            self.typeName = typeName
            self.updatedAt = updatedAt
            self.variants = variants
            self.description = description
            self.maintainerIds = maintainerIds
            self.permanent = permanent
            self.seenInProduction = seenInProduction
            self.tags = tags
            self.updatedBy = updatedBy
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public var environments: [String: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments]
        public var id: String
        public var kind: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Kind
        @Named("ownerId")
        public var ownerId: String
        @Named("projectId")
        public var projectId: String
        public var revision: Double
        public var seed: Double
        public var slug: String
        public var state: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.State
        @Named("typeName")
        public let typeName: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.TypeName
        @Named("updatedAt")
        public var updatedAt: Double
        public var variants: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Variants]
        public var description: String?
        @Named("maintainerIds")
        public var maintainerIds: [String]?
        public var permanent: Bool?
        @Named("seenInProduction")
        public var seenInProduction: Bool?
        public var tags: [String]?
        @Named("updatedBy")
        public var updatedBy: String?

        public init(
            createdAt: Double,
            createdBy: String,
            environments: [String: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments],
            id: String,
            kind: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Kind,
            ownerId: String,
            projectId: String,
            revision: Double,
            seed: Double,
            slug: String,
            state: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.State,
            updatedAt: Double,
            variants: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Variants],
            description: String? = nil,
            maintainerIds: [String]? = nil,
            permanent: Bool? = nil,
            seenInProduction: Bool? = nil,
            tags: [String]? = nil,
            updatedBy: String? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.environments = environments
            self.id = id
            self.kind = kind
            self.ownerId = ownerId
            self.projectId = projectId
            self.revision = revision
            self.seed = seed
            self.slug = slug
            self.state = state
            self.updatedAt = updatedAt
            self.variants = variants
            self.description = description
            self.maintainerIds = maintainerIds
            self.permanent = permanent
            self.seenInProduction = seenInProduction
            self.tags = tags
            self.updatedBy = updatedBy
            self.typeName = .flag
        }

        private init(
            createdAt: Double,
            createdBy: String,
            environments: [String: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments],
            id: String,
            kind: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Kind,
            ownerId: String,
            projectId: String,
            revision: Double,
            seed: Double,
            slug: String,
            state: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.State,
            typeName: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.TypeName,
            updatedAt: Double,
            variants: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Variants],
            description: String?,
            maintainerIds: [String]?,
            permanent: Bool?,
            seenInProduction: Bool?,
            tags: [String]?,
            updatedBy: String?
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.environments = environments
            self.id = id
            self.kind = kind
            self.ownerId = ownerId
            self.projectId = projectId
            self.revision = revision
            self.seed = seed
            self.slug = slug
            self.state = state
            self.typeName = typeName
            self.updatedAt = updatedAt
            self.variants = variants
            self.description = description
            self.maintainerIds = maintainerIds
            self.permanent = permanent
            self.seenInProduction = seenInProduction
            self.tags = tags
            self.updatedBy = updatedBy
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.ListQuery.State {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.ListQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.List {
    @Coded(keys: .snake)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var next: String?

        public init(next: String? = nil) {
            self.next = next
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Lhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "kind", "attribute"]) {
                    return .kind(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Lhs.Kind.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type"]) {
                    return .object(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Lhs.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Lhs.Object.coder.json(value)
                case .kind(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Lhs.Kind.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: JSON

        public init(type: JSON) {
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kind: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var kind: String
        public var attribute: String

        public init(type: JSON, kind: String, attribute: String) {
            self.type = type
            self.kind = kind
            self.attribute = attribute
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs.Items.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "list/inline": .listInline
            case "list": .list
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .listInline: "list/inline"
        case .list: "list"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs.Items.ItemsValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .object(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["value"]) {
                    return .object2(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.json(value)
                case .object2(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs.Items.ItemsValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var value: Double
        public var label: String?
        public var note: String?

        public init(value: Double, label: String? = nil, note: String? = nil) {
            self.value = value
            self.label = label
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs.Items.ItemsValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var label: String?
        public var note: String?

        public init(value: String, label: String? = nil, note: String? = nil) {
            self.value = value
            self.label = label
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs.Items {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case listInline
        case list
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs.Items {
    public enum ItemsValue: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs.Items.ItemsValue.Object)
        indirect case object2(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs.Items.ItemsValue.Object2)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "pattern", "flags"]) {
                    return .pattern(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs.Pattern.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "items"]) {
                    return .items(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs.Items.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .items(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs.Items.coder.json(value)
                case .pattern(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs.Pattern.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs.Items.TypeValue
        public var items: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs.Items.ItemsValue]

        public init(
            type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs.Items.TypeValue,
            items: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs.Items.ItemsValue]
        ) {
            self.type = type
            self.items = items
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pattern: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var pattern: String
        public var flags: String

        public init(type: JSON, pattern: String, flags: String) {
            self.type = type
            self.pattern = pattern
            self.flags = flags
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions {
    public enum Lhs: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Lhs.Object)
        indirect case kind(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Lhs.Kind)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions {
    public enum Rhs: Hashable, Sendable, JSON.Coded {
        indirect case items(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs.Items)
        indirect case pattern(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs.Pattern)
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CmpOptions: Hashable, Sendable, JSON.Coded {
        @Named("ignoreCase")
        public var ignoreCase: Bool?

        public init(ignoreCase: Bool? = nil) {
            self.ignoreCase = ignoreCase
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome.Weights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var kind: String
        public var attribute: String

        public init(type: JSON, kind: String, attribute: String) {
            self.type = type
            self.kind = kind
            self.attribute = attribute
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome.StartTimestamp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var kind: String
        public var attribute: String

        public init(type: JSON, kind: String, attribute: String) {
            self.type = type
            self.kind = kind
            self.attribute = attribute
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome.StartTimestamp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slots: Hashable, Sendable, JSON.Coded {
        public var promille: Double
        @Named("durationMs")
        public var durationMs: Double

        public init(promille: Double, durationMs: Double) {
            self.promille = promille
            self.durationMs = durationMs
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "base", "startTimestamp", "rollFromVariantId", "rollToVariantId", "defaultVariantId", "slots"]) {
                    return .startTimestamp(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome.StartTimestamp.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "base", "weights", "defaultVariantId"]) {
                    return .weights(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome.Weights.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "variantId"]) {
                    return .variantId(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome.VariantId.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .variantId(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome.VariantId.coder.json(value)
                case .weights(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome.Weights.coder.json(value)
                case .startTimestamp(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome.StartTimestamp.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariantId: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        @Named("variantId")
        public var variantId: String

        public init(type: JSON, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Weights: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome.Weights.Base
        public var weights: [String: Double]
        @Named("defaultVariantId")
        public var defaultVariantId: String

        public init(
            type: JSON,
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome.Weights.Base,
            weights: [String: Double],
            defaultVariantId: String
        ) {
            self.type = type
            self.base = base
            self.weights = weights
            self.defaultVariantId = defaultVariantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartTimestamp: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome.StartTimestamp.Base
        @Named("startTimestamp")
        public var startTimestamp: Double
        @Named("rollFromVariantId")
        public var rollFromVariantId: String
        @Named("rollToVariantId")
        public var rollToVariantId: String
        @Named("defaultVariantId")
        public var defaultVariantId: String
        public var slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome.StartTimestamp.Slots]
        @Named("finalPromille")
        public var finalPromille: Double?

        public init(
            type: JSON,
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome.StartTimestamp.Base,
            startTimestamp: Double,
            rollFromVariantId: String,
            rollToVariantId: String,
            defaultVariantId: String,
            slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome.StartTimestamp.Slots],
            finalPromille: Double? = nil
        ) {
            self.type = type
            self.base = base
            self.startTimestamp = startTimestamp
            self.rollFromVariantId = rollFromVariantId
            self.rollToVariantId = rollToVariantId
            self.defaultVariantId = defaultVariantId
            self.slots = slots
            self.finalPromille = finalPromille
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var lhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Lhs
        public var cmp: String
        public var rhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs?
        @Named("cmpOptions")
        public var cmpOptions: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.CmpOptions?

        public init(
            lhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Lhs,
            cmp: String,
            rhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.Rhs? = nil,
            cmpOptions: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions.CmpOptions? = nil
        ) {
            self.lhs = lhs
            self.cmp = cmp
            self.rhs = rhs
            self.cmpOptions = cmpOptions
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules {
    public enum Outcome: Hashable, Sendable, JSON.Coded {
        indirect case variantId(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome.VariantId)
        indirect case weights(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome.Weights)
        indirect case startTimestamp(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome.StartTimestamp)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough.Weights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var kind: String
        public var attribute: String

        public init(type: JSON, kind: String, attribute: String) {
            self.type = type
            self.kind = kind
            self.attribute = attribute
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough.StartTimestamp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var kind: String
        public var attribute: String

        public init(type: JSON, kind: String, attribute: String) {
            self.type = type
            self.kind = kind
            self.attribute = attribute
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough.StartTimestamp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slots: Hashable, Sendable, JSON.Coded {
        public var promille: Double
        @Named("durationMs")
        public var durationMs: Double

        public init(promille: Double, durationMs: Double) {
            self.promille = promille
            self.durationMs = durationMs
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "base", "startTimestamp", "rollFromVariantId", "rollToVariantId", "defaultVariantId", "slots"]) {
                    return .startTimestamp(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough.StartTimestamp.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "base", "weights", "defaultVariantId"]) {
                    return .weights(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough.Weights.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "variantId"]) {
                    return .variantId(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough.VariantId.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .variantId(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough.VariantId.coder.json(value)
                case .weights(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough.Weights.coder.json(value)
                case .startTimestamp(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough.StartTimestamp.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariantId: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        @Named("variantId")
        public var variantId: String

        public init(type: JSON, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Weights: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough.Weights.Base
        public var weights: [String: Double]
        @Named("defaultVariantId")
        public var defaultVariantId: String

        public init(
            type: JSON,
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough.Weights.Base,
            weights: [String: Double],
            defaultVariantId: String
        ) {
            self.type = type
            self.base = base
            self.weights = weights
            self.defaultVariantId = defaultVariantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartTimestamp: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough.StartTimestamp.Base
        @Named("startTimestamp")
        public var startTimestamp: Double
        @Named("rollFromVariantId")
        public var rollFromVariantId: String
        @Named("rollToVariantId")
        public var rollToVariantId: String
        @Named("defaultVariantId")
        public var defaultVariantId: String
        public var slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough.StartTimestamp.Slots]
        @Named("finalPromille")
        public var finalPromille: Double?

        public init(
            type: JSON,
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough.StartTimestamp.Base,
            startTimestamp: Double,
            rollFromVariantId: String,
            rollToVariantId: String,
            defaultVariantId: String,
            slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough.StartTimestamp.Slots],
            finalPromille: Double? = nil
        ) {
            self.type = type
            self.base = base
            self.startTimestamp = startTimestamp
            self.rollFromVariantId = rollFromVariantId
            self.rollToVariantId = rollToVariantId
            self.defaultVariantId = defaultVariantId
            self.slots = slots
            self.finalPromille = finalPromille
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reuse: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var environment: String

        public init(active: Bool, environment: String) {
            self.active = active
            self.environment = environment
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Targets: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var note: String?

        public init(value: String, note: String? = nil) {
            self.value = value
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PausedOutcome: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        @Named("variantId")
        public var variantId: String

        public init(type: JSON, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var conditions: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions]
        public var outcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome

        public init(
            id: String,
            conditions: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Conditions],
            outcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules.Outcome
        ) {
            self.id = id
            self.conditions = conditions
            self.outcome = outcome
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production {
    public enum Fallthrough: Hashable, Sendable, JSON.Coded {
        indirect case variantId(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough.VariantId)
        indirect case weights(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough.Weights)
        indirect case startTimestamp(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough.StartTimestamp)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Lhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "kind", "attribute"]) {
                    return .kind(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Lhs.Kind.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type"]) {
                    return .object(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Lhs.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Lhs.Object.coder.json(value)
                case .kind(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Lhs.Kind.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: JSON

        public init(type: JSON) {
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kind: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var kind: String
        public var attribute: String

        public init(type: JSON, kind: String, attribute: String) {
            self.type = type
            self.kind = kind
            self.attribute = attribute
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs.Items.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "list/inline": .listInline
            case "list": .list
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .listInline: "list/inline"
        case .list: "list"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs.Items.ItemsValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .object(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["value"]) {
                    return .object2(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.json(value)
                case .object2(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs.Items.ItemsValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var value: Double
        public var label: String?
        public var note: String?

        public init(value: Double, label: String? = nil, note: String? = nil) {
            self.value = value
            self.label = label
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs.Items.ItemsValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var label: String?
        public var note: String?

        public init(value: String, label: String? = nil, note: String? = nil) {
            self.value = value
            self.label = label
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs.Items {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case listInline
        case list
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs.Items {
    public enum ItemsValue: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs.Items.ItemsValue.Object)
        indirect case object2(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs.Items.ItemsValue.Object2)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "pattern", "flags"]) {
                    return .pattern(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs.Pattern.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "items"]) {
                    return .items(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs.Items.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .items(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs.Items.coder.json(value)
                case .pattern(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs.Pattern.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs.Items.TypeValue
        public var items: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs.Items.ItemsValue]

        public init(
            type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs.Items.TypeValue,
            items: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs.Items.ItemsValue]
        ) {
            self.type = type
            self.items = items
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pattern: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var pattern: String
        public var flags: String

        public init(type: JSON, pattern: String, flags: String) {
            self.type = type
            self.pattern = pattern
            self.flags = flags
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions {
    public enum Lhs: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Lhs.Object)
        indirect case kind(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Lhs.Kind)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions {
    public enum Rhs: Hashable, Sendable, JSON.Coded {
        indirect case items(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs.Items)
        indirect case pattern(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs.Pattern)
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CmpOptions: Hashable, Sendable, JSON.Coded {
        @Named("ignoreCase")
        public var ignoreCase: Bool?

        public init(ignoreCase: Bool? = nil) {
            self.ignoreCase = ignoreCase
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome.Weights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var kind: String
        public var attribute: String

        public init(type: JSON, kind: String, attribute: String) {
            self.type = type
            self.kind = kind
            self.attribute = attribute
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome.StartTimestamp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var kind: String
        public var attribute: String

        public init(type: JSON, kind: String, attribute: String) {
            self.type = type
            self.kind = kind
            self.attribute = attribute
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome.StartTimestamp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slots: Hashable, Sendable, JSON.Coded {
        public var promille: Double
        @Named("durationMs")
        public var durationMs: Double

        public init(promille: Double, durationMs: Double) {
            self.promille = promille
            self.durationMs = durationMs
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "base", "startTimestamp", "rollFromVariantId", "rollToVariantId", "defaultVariantId", "slots"]) {
                    return .startTimestamp(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome.StartTimestamp.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "base", "weights", "defaultVariantId"]) {
                    return .weights(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome.Weights.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "variantId"]) {
                    return .variantId(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome.VariantId.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .variantId(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome.VariantId.coder.json(value)
                case .weights(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome.Weights.coder.json(value)
                case .startTimestamp(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome.StartTimestamp.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariantId: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        @Named("variantId")
        public var variantId: String

        public init(type: JSON, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Weights: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome.Weights.Base
        public var weights: [String: Double]
        @Named("defaultVariantId")
        public var defaultVariantId: String

        public init(
            type: JSON,
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome.Weights.Base,
            weights: [String: Double],
            defaultVariantId: String
        ) {
            self.type = type
            self.base = base
            self.weights = weights
            self.defaultVariantId = defaultVariantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartTimestamp: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome.StartTimestamp.Base
        @Named("startTimestamp")
        public var startTimestamp: Double
        @Named("rollFromVariantId")
        public var rollFromVariantId: String
        @Named("rollToVariantId")
        public var rollToVariantId: String
        @Named("defaultVariantId")
        public var defaultVariantId: String
        public var slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome.StartTimestamp.Slots]
        @Named("finalPromille")
        public var finalPromille: Double?

        public init(
            type: JSON,
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome.StartTimestamp.Base,
            startTimestamp: Double,
            rollFromVariantId: String,
            rollToVariantId: String,
            defaultVariantId: String,
            slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome.StartTimestamp.Slots],
            finalPromille: Double? = nil
        ) {
            self.type = type
            self.base = base
            self.startTimestamp = startTimestamp
            self.rollFromVariantId = rollFromVariantId
            self.rollToVariantId = rollToVariantId
            self.defaultVariantId = defaultVariantId
            self.slots = slots
            self.finalPromille = finalPromille
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var lhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Lhs
        public var cmp: String
        public var rhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs?
        @Named("cmpOptions")
        public var cmpOptions: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.CmpOptions?

        public init(
            lhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Lhs,
            cmp: String,
            rhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.Rhs? = nil,
            cmpOptions: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions.CmpOptions? = nil
        ) {
            self.lhs = lhs
            self.cmp = cmp
            self.rhs = rhs
            self.cmpOptions = cmpOptions
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules {
    public enum Outcome: Hashable, Sendable, JSON.Coded {
        indirect case variantId(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome.VariantId)
        indirect case weights(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome.Weights)
        indirect case startTimestamp(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome.StartTimestamp)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough.Weights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var kind: String
        public var attribute: String

        public init(type: JSON, kind: String, attribute: String) {
            self.type = type
            self.kind = kind
            self.attribute = attribute
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough.StartTimestamp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var kind: String
        public var attribute: String

        public init(type: JSON, kind: String, attribute: String) {
            self.type = type
            self.kind = kind
            self.attribute = attribute
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough.StartTimestamp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slots: Hashable, Sendable, JSON.Coded {
        public var promille: Double
        @Named("durationMs")
        public var durationMs: Double

        public init(promille: Double, durationMs: Double) {
            self.promille = promille
            self.durationMs = durationMs
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "base", "startTimestamp", "rollFromVariantId", "rollToVariantId", "defaultVariantId", "slots"]) {
                    return .startTimestamp(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough.StartTimestamp.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "base", "weights", "defaultVariantId"]) {
                    return .weights(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough.Weights.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "variantId"]) {
                    return .variantId(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough.VariantId.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .variantId(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough.VariantId.coder.json(value)
                case .weights(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough.Weights.coder.json(value)
                case .startTimestamp(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough.StartTimestamp.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariantId: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        @Named("variantId")
        public var variantId: String

        public init(type: JSON, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Weights: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough.Weights.Base
        public var weights: [String: Double]
        @Named("defaultVariantId")
        public var defaultVariantId: String

        public init(
            type: JSON,
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough.Weights.Base,
            weights: [String: Double],
            defaultVariantId: String
        ) {
            self.type = type
            self.base = base
            self.weights = weights
            self.defaultVariantId = defaultVariantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartTimestamp: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough.StartTimestamp.Base
        @Named("startTimestamp")
        public var startTimestamp: Double
        @Named("rollFromVariantId")
        public var rollFromVariantId: String
        @Named("rollToVariantId")
        public var rollToVariantId: String
        @Named("defaultVariantId")
        public var defaultVariantId: String
        public var slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough.StartTimestamp.Slots]
        @Named("finalPromille")
        public var finalPromille: Double?

        public init(
            type: JSON,
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough.StartTimestamp.Base,
            startTimestamp: Double,
            rollFromVariantId: String,
            rollToVariantId: String,
            defaultVariantId: String,
            slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough.StartTimestamp.Slots],
            finalPromille: Double? = nil
        ) {
            self.type = type
            self.base = base
            self.startTimestamp = startTimestamp
            self.rollFromVariantId = rollFromVariantId
            self.rollToVariantId = rollToVariantId
            self.defaultVariantId = defaultVariantId
            self.slots = slots
            self.finalPromille = finalPromille
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reuse: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var environment: String

        public init(active: Bool, environment: String) {
            self.active = active
            self.environment = environment
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Targets: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var note: String?

        public init(value: String, note: String? = nil) {
            self.value = value
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PausedOutcome: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        @Named("variantId")
        public var variantId: String

        public init(type: JSON, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var conditions: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions]
        public var outcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome

        public init(
            id: String,
            conditions: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Conditions],
            outcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules.Outcome
        ) {
            self.id = id
            self.conditions = conditions
            self.outcome = outcome
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview {
    public enum Fallthrough: Hashable, Sendable, JSON.Coded {
        indirect case variantId(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough.VariantId)
        indirect case weights(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough.Weights)
        indirect case startTimestamp(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough.StartTimestamp)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Lhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "kind", "attribute"]) {
                    return .kind(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Lhs.Kind.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type"]) {
                    return .object(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Lhs.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Lhs.Object.coder.json(value)
                case .kind(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Lhs.Kind.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: JSON

        public init(type: JSON) {
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kind: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var kind: String
        public var attribute: String

        public init(type: JSON, kind: String, attribute: String) {
            self.type = type
            self.kind = kind
            self.attribute = attribute
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs.Items.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "list/inline": .listInline
            case "list": .list
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .listInline: "list/inline"
        case .list: "list"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs.Items.ItemsValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .object(
                            try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.parse(json: json)
                        )
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["value"]) {
                    return .object2(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.json(value)
                case .object2(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs.Items.ItemsValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var value: Double
        public var label: String?
        public var note: String?

        public init(value: Double, label: String? = nil, note: String? = nil) {
            self.value = value
            self.label = label
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs.Items.ItemsValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var label: String?
        public var note: String?

        public init(value: String, label: String? = nil, note: String? = nil) {
            self.value = value
            self.label = label
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs.Items {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case listInline
        case list
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs.Items {
    public enum ItemsValue: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs.Items.ItemsValue.Object)
        indirect case object2(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs.Items.ItemsValue.Object2)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "pattern", "flags"]) {
                    return .pattern(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs.Pattern.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "items"]) {
                    return .items(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs.Items.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .items(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs.Items.coder.json(value)
                case .pattern(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs.Pattern.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs.Items.TypeValue
        public var items: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs.Items.ItemsValue]

        public init(
            type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs.Items.TypeValue,
            items: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs.Items.ItemsValue]
        ) {
            self.type = type
            self.items = items
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pattern: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var pattern: String
        public var flags: String

        public init(type: JSON, pattern: String, flags: String) {
            self.type = type
            self.pattern = pattern
            self.flags = flags
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions {
    public enum Lhs: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Lhs.Object)
        indirect case kind(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Lhs.Kind)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions {
    public enum Rhs: Hashable, Sendable, JSON.Coded {
        indirect case items(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs.Items)
        indirect case pattern(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs.Pattern)
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CmpOptions: Hashable, Sendable, JSON.Coded {
        @Named("ignoreCase")
        public var ignoreCase: Bool?

        public init(ignoreCase: Bool? = nil) {
            self.ignoreCase = ignoreCase
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome.Weights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var kind: String
        public var attribute: String

        public init(type: JSON, kind: String, attribute: String) {
            self.type = type
            self.kind = kind
            self.attribute = attribute
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome.StartTimestamp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var kind: String
        public var attribute: String

        public init(type: JSON, kind: String, attribute: String) {
            self.type = type
            self.kind = kind
            self.attribute = attribute
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome.StartTimestamp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slots: Hashable, Sendable, JSON.Coded {
        public var promille: Double
        @Named("durationMs")
        public var durationMs: Double

        public init(promille: Double, durationMs: Double) {
            self.promille = promille
            self.durationMs = durationMs
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "base", "startTimestamp", "rollFromVariantId", "rollToVariantId", "defaultVariantId", "slots"]) {
                    return .startTimestamp(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome.StartTimestamp.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "base", "weights", "defaultVariantId"]) {
                    return .weights(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome.Weights.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "variantId"]) {
                    return .variantId(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome.VariantId.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .variantId(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome.VariantId.coder.json(value)
                case .weights(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome.Weights.coder.json(value)
                case .startTimestamp(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome.StartTimestamp.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariantId: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        @Named("variantId")
        public var variantId: String

        public init(type: JSON, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Weights: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome.Weights.Base
        public var weights: [String: Double]
        @Named("defaultVariantId")
        public var defaultVariantId: String

        public init(
            type: JSON,
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome.Weights.Base,
            weights: [String: Double],
            defaultVariantId: String
        ) {
            self.type = type
            self.base = base
            self.weights = weights
            self.defaultVariantId = defaultVariantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartTimestamp: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome.StartTimestamp.Base
        @Named("startTimestamp")
        public var startTimestamp: Double
        @Named("rollFromVariantId")
        public var rollFromVariantId: String
        @Named("rollToVariantId")
        public var rollToVariantId: String
        @Named("defaultVariantId")
        public var defaultVariantId: String
        public var slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome.StartTimestamp.Slots]
        @Named("finalPromille")
        public var finalPromille: Double?

        public init(
            type: JSON,
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome.StartTimestamp.Base,
            startTimestamp: Double,
            rollFromVariantId: String,
            rollToVariantId: String,
            defaultVariantId: String,
            slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome.StartTimestamp.Slots],
            finalPromille: Double? = nil
        ) {
            self.type = type
            self.base = base
            self.startTimestamp = startTimestamp
            self.rollFromVariantId = rollFromVariantId
            self.rollToVariantId = rollToVariantId
            self.defaultVariantId = defaultVariantId
            self.slots = slots
            self.finalPromille = finalPromille
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var lhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Lhs
        public var cmp: String
        public var rhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs?
        @Named("cmpOptions")
        public var cmpOptions: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.CmpOptions?

        public init(
            lhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Lhs,
            cmp: String,
            rhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.Rhs? = nil,
            cmpOptions: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions.CmpOptions? = nil
        ) {
            self.lhs = lhs
            self.cmp = cmp
            self.rhs = rhs
            self.cmpOptions = cmpOptions
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules {
    public enum Outcome: Hashable, Sendable, JSON.Coded {
        indirect case variantId(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome.VariantId)
        indirect case weights(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome.Weights)
        indirect case startTimestamp(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome.StartTimestamp)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough.Weights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var kind: String
        public var attribute: String

        public init(type: JSON, kind: String, attribute: String) {
            self.type = type
            self.kind = kind
            self.attribute = attribute
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough.StartTimestamp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var kind: String
        public var attribute: String

        public init(type: JSON, kind: String, attribute: String) {
            self.type = type
            self.kind = kind
            self.attribute = attribute
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough.StartTimestamp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slots: Hashable, Sendable, JSON.Coded {
        public var promille: Double
        @Named("durationMs")
        public var durationMs: Double

        public init(promille: Double, durationMs: Double) {
            self.promille = promille
            self.durationMs = durationMs
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "base", "startTimestamp", "rollFromVariantId", "rollToVariantId", "defaultVariantId", "slots"]) {
                    return .startTimestamp(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough.StartTimestamp.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "base", "weights", "defaultVariantId"]) {
                    return .weights(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough.Weights.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "variantId"]) {
                    return .variantId(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough.VariantId.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .variantId(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough.VariantId.coder.json(value)
                case .weights(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough.Weights.coder.json(value)
                case .startTimestamp(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough.StartTimestamp.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariantId: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        @Named("variantId")
        public var variantId: String

        public init(type: JSON, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Weights: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough.Weights.Base
        public var weights: [String: Double]
        @Named("defaultVariantId")
        public var defaultVariantId: String

        public init(
            type: JSON,
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough.Weights.Base,
            weights: [String: Double],
            defaultVariantId: String
        ) {
            self.type = type
            self.base = base
            self.weights = weights
            self.defaultVariantId = defaultVariantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartTimestamp: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough.StartTimestamp.Base
        @Named("startTimestamp")
        public var startTimestamp: Double
        @Named("rollFromVariantId")
        public var rollFromVariantId: String
        @Named("rollToVariantId")
        public var rollToVariantId: String
        @Named("defaultVariantId")
        public var defaultVariantId: String
        public var slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough.StartTimestamp.Slots]
        @Named("finalPromille")
        public var finalPromille: Double?

        public init(
            type: JSON,
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough.StartTimestamp.Base,
            startTimestamp: Double,
            rollFromVariantId: String,
            rollToVariantId: String,
            defaultVariantId: String,
            slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough.StartTimestamp.Slots],
            finalPromille: Double? = nil
        ) {
            self.type = type
            self.base = base
            self.startTimestamp = startTimestamp
            self.rollFromVariantId = rollFromVariantId
            self.rollToVariantId = rollToVariantId
            self.defaultVariantId = defaultVariantId
            self.slots = slots
            self.finalPromille = finalPromille
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reuse: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var environment: String

        public init(active: Bool, environment: String) {
            self.active = active
            self.environment = environment
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Targets: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var note: String?

        public init(value: String, note: String? = nil) {
            self.value = value
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PausedOutcome: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        @Named("variantId")
        public var variantId: String

        public init(type: JSON, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var conditions: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions]
        public var outcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome

        public init(
            id: String,
            conditions: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Conditions],
            outcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules.Outcome
        ) {
            self.id = id
            self.conditions = conditions
            self.outcome = outcome
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development {
    public enum Fallthrough: Hashable, Sendable, JSON.Coded {
        indirect case variantId(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough.VariantId)
        indirect case weights(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough.Weights)
        indirect case startTimestamp(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough.StartTimestamp)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Production: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("pausedOutcome")
        public var pausedOutcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.PausedOutcome
        public var rules: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules]
        public var `fallthrough`: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough
        public var reuse: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Reuse?
        public var targets: [String: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Targets]]]]?
        public var revision: Double?

        public init(
            active: Bool,
            pausedOutcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.PausedOutcome,
            rules: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Rules],
            fallthrough: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Fallthrough,
            reuse: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Reuse? = nil,
            targets: [String: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production.Targets]]]]? = nil,
            revision: Double? = nil
        ) {
            self.active = active
            self.pausedOutcome = pausedOutcome
            self.rules = rules
            self.`fallthrough` = `fallthrough`
            self.reuse = reuse
            self.targets = targets
            self.revision = revision
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Preview: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("pausedOutcome")
        public var pausedOutcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.PausedOutcome
        public var rules: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules]
        public var `fallthrough`: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough
        public var reuse: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Reuse?
        public var targets: [String: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Targets]]]]?
        public var revision: Double?

        public init(
            active: Bool,
            pausedOutcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.PausedOutcome,
            rules: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Rules],
            fallthrough: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Fallthrough,
            reuse: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Reuse? = nil,
            targets: [String: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview.Targets]]]]? = nil,
            revision: Double? = nil
        ) {
            self.active = active
            self.pausedOutcome = pausedOutcome
            self.rules = rules
            self.`fallthrough` = `fallthrough`
            self.reuse = reuse
            self.targets = targets
            self.revision = revision
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Development: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("pausedOutcome")
        public var pausedOutcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.PausedOutcome
        public var rules: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules]
        public var `fallthrough`: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough
        public var reuse: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Reuse?
        public var targets: [String: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Targets]]]]?
        public var revision: Double?

        public init(
            active: Bool,
            pausedOutcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.PausedOutcome,
            rules: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Rules],
            fallthrough: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Fallthrough,
            reuse: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Reuse? = nil,
            targets: [String: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development.Targets]]]]? = nil,
            revision: Double? = nil
        ) {
            self.active = active
            self.pausedOutcome = pausedOutcome
            self.rules = rules
            self.`fallthrough` = `fallthrough`
            self.reuse = reuse
            self.targets = targets
            self.revision = revision
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Kind {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Variants.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Variants {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case object(JSON)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.State {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Environments: Hashable, Sendable, JSON.Coded {
        public var production: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production
        public var preview: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview
        public var development: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development

        public init(
            production: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Production,
            preview: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Preview,
            development: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Environments.Development
        ) {
            self.production = production
            self.preview = preview
            self.development = development
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case string
        case number
        case json
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variants: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var value: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Variants.Value
        public var label: String?
        public var description: String?

        public init(id: String, value: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace.Variants.Value, label: String? = nil, description: String? = nil) {
            self.id = id
            self.value = value
            self.label = label
            self.description = description
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Variant.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Variant {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variant
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Split.Base.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Split.Base {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Split.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Split {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Split.Base.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Split.Base.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Split {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case split
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Rollout.Base.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Rollout.Base {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Rollout.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Rollout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Rollout.Base.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Rollout.Base.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Rollout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slots: Hashable, Sendable, JSON.Coded {
        @Named("durationMs")
        public var durationMs: Double
        public var promille: Double

        public init(durationMs: Double, promille: Double) {
            self.durationMs = durationMs
            self.promille = promille
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Rollout {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rollout
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("rollout") {
                    return .rollout(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Rollout.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("split") {
                    return .split(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Split.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("variant") {
                    return .variant(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Variant.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .variant(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Variant.coder.json(value)
                case .split(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Split.coder.json(value)
                case .rollout(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Rollout.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variant: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Variant.TypeValue
        @Named("variantId")
        public var variantId: String

        public init(variantId: String) {
            self.variantId = variantId
            self.type = .variant
        }

        private init(type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Variant.TypeValue, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Split: Hashable, Sendable, JSON.Coded {
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Split.Base
        @Named("defaultVariantId")
        public var defaultVariantId: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Split.TypeValue
        public var weights: [String: Double]

        public init(base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Split.Base, defaultVariantId: String, weights: [String: Double]) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.weights = weights
            self.type = .split
        }

        private init(
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Split.Base,
            defaultVariantId: String,
            type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Split.TypeValue,
            weights: [String: Double]
        ) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.type = type
            self.weights = weights
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rollout: Hashable, Sendable, JSON.Coded {
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Rollout.Base
        @Named("defaultVariantId")
        public var defaultVariantId: String
        @Named("rollFromVariantId")
        public var rollFromVariantId: String
        @Named("rollToVariantId")
        public var rollToVariantId: String
        public var slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Rollout.Slots]
        @Named("startTimestamp")
        public var startTimestamp: Double
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Rollout.TypeValue
        @Named("finalPromille")
        public var finalPromille: Double?

        public init(
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Rollout.Base,
            defaultVariantId: String,
            rollFromVariantId: String,
            rollToVariantId: String,
            slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Rollout.Slots],
            startTimestamp: Double,
            finalPromille: Double? = nil
        ) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.rollFromVariantId = rollFromVariantId
            self.rollToVariantId = rollToVariantId
            self.slots = slots
            self.startTimestamp = startTimestamp
            self.finalPromille = finalPromille
            self.type = .rollout
        }

        private init(
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Rollout.Base,
            defaultVariantId: String,
            rollFromVariantId: String,
            rollToVariantId: String,
            slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Rollout.Slots],
            startTimestamp: Double,
            type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Rollout.TypeValue,
            finalPromille: Double?
        ) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.rollFromVariantId = rollFromVariantId
            self.rollToVariantId = rollToVariantId
            self.slots = slots
            self.startTimestamp = startTimestamp
            self.type = type
            self.finalPromille = finalPromille
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.PausedOutcome.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.PausedOutcome {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variant
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Lhs.Segment.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Lhs.Segment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case segment
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Lhs.Entity.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Lhs.Entity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Lhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("entity") {
                    return .entity(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Lhs.Entity.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("segment") {
                    return .segment(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Lhs.Segment.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .segment(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Lhs.Segment.coder.json(value)
                case .entity(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Lhs.Entity.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segment: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Lhs.Segment.TypeValue

        public init() {
            self.type = .segment
        }

        private init(type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Lhs.Segment.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entity: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Lhs.Entity.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Lhs.Entity.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Items.ItemsValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .object(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["value"]) {
                    return .object2(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.json(value)
                case .object2(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Items.ItemsValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var value: Double
        public var label: String?
        public var note: String?

        public init(value: Double, label: String? = nil, note: String? = nil) {
            self.value = value
            self.label = label
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Items.ItemsValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var label: String?
        public var note: String?

        public init(value: String, label: String? = nil, note: String? = nil) {
            self.value = value
            self.label = label
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Items.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "list": .list
            case "list/inline": .listInline
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .list: "list"
        case .listInline: "list/inline"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Items {
    public enum ItemsValue: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object)
        indirect case object2(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object2)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Items {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case list
        case listInline
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Regex.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Regex {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case regex
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("regex") {
                    return .regex(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Regex.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["items", "type"]) {
                    return .items(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Items.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .items(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Items.coder.json(value)
                case .regex(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Regex.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var items: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Items.ItemsValue]
        public var type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Items.TypeValue

        public init(
            items: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Items.ItemsValue],
            type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Items.TypeValue
        ) {
            self.items = items
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Regex: Hashable, Sendable, JSON.Coded {
        public var flags: String
        public var pattern: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Regex.TypeValue

        public init(flags: String, pattern: String) {
            self.flags = flags
            self.pattern = pattern
            self.type = .regex
        }

        private init(flags: String, pattern: String, type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Regex.TypeValue) {
            self.flags = flags
            self.pattern = pattern
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CmpOptions: Hashable, Sendable, JSON.Coded {
        @Named("ignoreCase")
        public var ignoreCase: Bool?

        public init(ignoreCase: Bool? = nil) {
            self.ignoreCase = ignoreCase
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions {
    public enum Lhs: Hashable, Sendable, JSON.Coded {
        indirect case segment(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Lhs.Segment)
        indirect case entity(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Lhs.Entity)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions {
    public enum Rhs: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case items(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Items)
        indirect case regex(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs.Regex)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Variant.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Variant {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variant
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Split.Base.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Split.Base {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Split.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Split {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Split.Base.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Split.Base.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Split {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case split
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Rollout.Base.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Rollout.Base {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Rollout.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Rollout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Rollout.Base.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Rollout.Base.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Rollout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slots: Hashable, Sendable, JSON.Coded {
        @Named("durationMs")
        public var durationMs: Double
        public var promille: Double

        public init(durationMs: Double, promille: Double) {
            self.durationMs = durationMs
            self.promille = promille
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Rollout {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rollout
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("rollout") {
                    return .rollout(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Rollout.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("split") {
                    return .split(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Split.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("variant") {
                    return .variant(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Variant.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .variant(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Variant.coder.json(value)
                case .split(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Split.coder.json(value)
                case .rollout(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Rollout.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variant: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Variant.TypeValue
        @Named("variantId")
        public var variantId: String

        public init(variantId: String) {
            self.variantId = variantId
            self.type = .variant
        }

        private init(type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Variant.TypeValue, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Split: Hashable, Sendable, JSON.Coded {
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Split.Base
        @Named("defaultVariantId")
        public var defaultVariantId: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Split.TypeValue
        public var weights: [String: Double]

        public init(base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Split.Base, defaultVariantId: String, weights: [String: Double]) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.weights = weights
            self.type = .split
        }

        private init(
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Split.Base,
            defaultVariantId: String,
            type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Split.TypeValue,
            weights: [String: Double]
        ) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.type = type
            self.weights = weights
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rollout: Hashable, Sendable, JSON.Coded {
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Rollout.Base
        @Named("defaultVariantId")
        public var defaultVariantId: String
        @Named("rollFromVariantId")
        public var rollFromVariantId: String
        @Named("rollToVariantId")
        public var rollToVariantId: String
        public var slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Rollout.Slots]
        @Named("startTimestamp")
        public var startTimestamp: Double
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Rollout.TypeValue
        @Named("finalPromille")
        public var finalPromille: Double?

        public init(
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Rollout.Base,
            defaultVariantId: String,
            rollFromVariantId: String,
            rollToVariantId: String,
            slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Rollout.Slots],
            startTimestamp: Double,
            finalPromille: Double? = nil
        ) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.rollFromVariantId = rollFromVariantId
            self.rollToVariantId = rollToVariantId
            self.slots = slots
            self.startTimestamp = startTimestamp
            self.finalPromille = finalPromille
            self.type = .rollout
        }

        private init(
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Rollout.Base,
            defaultVariantId: String,
            rollFromVariantId: String,
            rollToVariantId: String,
            slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Rollout.Slots],
            startTimestamp: Double,
            type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Rollout.TypeValue,
            finalPromille: Double?
        ) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.rollFromVariantId = rollFromVariantId
            self.rollToVariantId = rollToVariantId
            self.slots = slots
            self.startTimestamp = startTimestamp
            self.type = type
            self.finalPromille = finalPromille
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var cmp: String
        public var lhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Lhs
        @Named("cmpOptions")
        public var cmpOptions: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.CmpOptions?
        public var rhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs?

        public init(
            cmp: String,
            lhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Lhs,
            cmpOptions: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.CmpOptions? = nil,
            rhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions.Rhs? = nil
        ) {
            self.cmp = cmp
            self.lhs = lhs
            self.cmpOptions = cmpOptions
            self.rhs = rhs
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules {
    public enum Outcome: Hashable, Sendable, JSON.Coded {
        indirect case variant(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Variant)
        indirect case split(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Split)
        indirect case rollout(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome.Rollout)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments {
    public enum Fallthrough: Hashable, Sendable, JSON.Coded {
        indirect case variant(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Variant)
        indirect case split(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Split)
        indirect case rollout(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough.Rollout)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PausedOutcome: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.PausedOutcome.TypeValue
        @Named("variantId")
        public var variantId: String

        public init(variantId: String) {
            self.variantId = variantId
            self.type = .variant
        }

        private init(type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.PausedOutcome.TypeValue, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reuse: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var environment: String

        public init(active: Bool, environment: String) {
            self.active = active
            self.environment = environment
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions]
        public var id: String
        public var outcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome

        public init(
            conditions: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Conditions],
            id: String,
            outcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules.Outcome
        ) {
            self.conditions = conditions
            self.id = id
            self.outcome = outcome
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Targets: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var note: String?

        public init(value: String, note: String? = nil) {
            self.value = value
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "boolean": .boolean
            case "json": .json
            case "number": .number
            case "string": .string
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .boolean: "boolean"
        case .json: "json"
        case .number: "number"
        case .string: "string"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.State {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.TypeName {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Variants.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Variants {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case object(JSON)
        indirect case list([JSON])
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Environments: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var `fallthrough`: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough
        @Named("pausedOutcome")
        public var pausedOutcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.PausedOutcome
        public var rules: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules]
        public var reuse: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Reuse?
        public var revision: Double?
        public var targets: [String: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Targets]]]]?

        public init(
            active: Bool,
            fallthrough: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Fallthrough,
            pausedOutcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.PausedOutcome,
            rules: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Rules],
            reuse: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Reuse? = nil,
            revision: Double? = nil,
            targets: [String: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Environments.Targets]]]]? = nil
        ) {
            self.active = active
            self.`fallthrough` = `fallthrough`
            self.pausedOutcome = pausedOutcome
            self.rules = rules
            self.reuse = reuse
            self.revision = revision
            self.targets = targets
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case json
        case number
        case string
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace {
    public enum TypeName: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flag
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variants: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var description: String?
        public var label: String?
        public var value: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Variants.Value?

        public init(id: String, description: String? = nil, label: String? = nil, value: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace.Variants.Value? = nil) {
            self.id = id
            self.description = description
            self.label = label
            self.value = value
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Variants.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Variants {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case object(JSON)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Lhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "kind", "attribute"]) {
                    return .kind(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Lhs.Kind.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type"]) {
                    return .object(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Lhs.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Lhs.Object.coder.json(value)
                case .kind(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Lhs.Kind.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: JSON

        public init(type: JSON) {
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kind: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var kind: String
        public var attribute: String

        public init(type: JSON, kind: String, attribute: String) {
            self.type = type
            self.kind = kind
            self.attribute = attribute
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs.Items.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "list/inline": .listInline
            case "list": .list
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .listInline: "list/inline"
        case .list: "list"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs.Items.ItemsValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .object(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["value"]) {
                    return .object2(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.json(value)
                case .object2(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs.Items.ItemsValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var value: Double
        public var label: String?
        public var note: String?

        public init(value: Double, label: String? = nil, note: String? = nil) {
            self.value = value
            self.label = label
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs.Items.ItemsValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var label: String?
        public var note: String?

        public init(value: String, label: String? = nil, note: String? = nil) {
            self.value = value
            self.label = label
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs.Items {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case listInline
        case list
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs.Items {
    public enum ItemsValue: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object)
        indirect case object2(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object2)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "pattern", "flags"]) {
                    return .pattern(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs.Pattern.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "items"]) {
                    return .items(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs.Items.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .items(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs.Items.coder.json(value)
                case .pattern(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs.Pattern.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs.Items.TypeValue
        public var items: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs.Items.ItemsValue]

        public init(
            type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs.Items.TypeValue,
            items: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs.Items.ItemsValue]
        ) {
            self.type = type
            self.items = items
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pattern: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var pattern: String
        public var flags: String

        public init(type: JSON, pattern: String, flags: String) {
            self.type = type
            self.pattern = pattern
            self.flags = flags
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions {
    public enum Lhs: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Lhs.Object)
        indirect case kind(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Lhs.Kind)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions {
    public enum Rhs: Hashable, Sendable, JSON.Coded {
        indirect case items(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs.Items)
        indirect case pattern(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs.Pattern)
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CmpOptions: Hashable, Sendable, JSON.Coded {
        @Named("ignoreCase")
        public var ignoreCase: Bool?

        public init(ignoreCase: Bool? = nil) {
            self.ignoreCase = ignoreCase
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome.Weights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var kind: String
        public var attribute: String

        public init(type: JSON, kind: String, attribute: String) {
            self.type = type
            self.kind = kind
            self.attribute = attribute
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome.StartTimestamp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var kind: String
        public var attribute: String

        public init(type: JSON, kind: String, attribute: String) {
            self.type = type
            self.kind = kind
            self.attribute = attribute
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome.StartTimestamp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slots: Hashable, Sendable, JSON.Coded {
        public var promille: Double
        @Named("durationMs")
        public var durationMs: Double

        public init(promille: Double, durationMs: Double) {
            self.promille = promille
            self.durationMs = durationMs
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "base", "startTimestamp", "rollFromVariantId", "rollToVariantId", "defaultVariantId", "slots"]) {
                    return .startTimestamp(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome.StartTimestamp.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "base", "weights", "defaultVariantId"]) {
                    return .weights(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome.Weights.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "variantId"]) {
                    return .variantId(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome.VariantId.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .variantId(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome.VariantId.coder.json(value)
                case .weights(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome.Weights.coder.json(value)
                case .startTimestamp(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome.StartTimestamp.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariantId: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        @Named("variantId")
        public var variantId: String

        public init(type: JSON, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Weights: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome.Weights.Base
        public var weights: [String: Double]
        @Named("defaultVariantId")
        public var defaultVariantId: String

        public init(type: JSON, base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome.Weights.Base, weights: [String: Double], defaultVariantId: String) {
            self.type = type
            self.base = base
            self.weights = weights
            self.defaultVariantId = defaultVariantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartTimestamp: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome.StartTimestamp.Base
        @Named("startTimestamp")
        public var startTimestamp: Double
        @Named("rollFromVariantId")
        public var rollFromVariantId: String
        @Named("rollToVariantId")
        public var rollToVariantId: String
        @Named("defaultVariantId")
        public var defaultVariantId: String
        public var slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome.StartTimestamp.Slots]
        @Named("finalPromille")
        public var finalPromille: Double?

        public init(
            type: JSON,
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome.StartTimestamp.Base,
            startTimestamp: Double,
            rollFromVariantId: String,
            rollToVariantId: String,
            defaultVariantId: String,
            slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome.StartTimestamp.Slots],
            finalPromille: Double? = nil
        ) {
            self.type = type
            self.base = base
            self.startTimestamp = startTimestamp
            self.rollFromVariantId = rollFromVariantId
            self.rollToVariantId = rollToVariantId
            self.defaultVariantId = defaultVariantId
            self.slots = slots
            self.finalPromille = finalPromille
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var lhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Lhs
        public var cmp: String
        public var rhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs?
        @Named("cmpOptions")
        public var cmpOptions: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.CmpOptions?

        public init(
            lhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Lhs,
            cmp: String,
            rhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.Rhs? = nil,
            cmpOptions: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions.CmpOptions? = nil
        ) {
            self.lhs = lhs
            self.cmp = cmp
            self.rhs = rhs
            self.cmpOptions = cmpOptions
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules {
    public enum Outcome: Hashable, Sendable, JSON.Coded {
        indirect case variantId(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome.VariantId)
        indirect case weights(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome.Weights)
        indirect case startTimestamp(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome.StartTimestamp)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough.Weights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var kind: String
        public var attribute: String

        public init(type: JSON, kind: String, attribute: String) {
            self.type = type
            self.kind = kind
            self.attribute = attribute
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough.StartTimestamp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var kind: String
        public var attribute: String

        public init(type: JSON, kind: String, attribute: String) {
            self.type = type
            self.kind = kind
            self.attribute = attribute
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough.StartTimestamp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slots: Hashable, Sendable, JSON.Coded {
        public var promille: Double
        @Named("durationMs")
        public var durationMs: Double

        public init(promille: Double, durationMs: Double) {
            self.promille = promille
            self.durationMs = durationMs
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "base", "startTimestamp", "rollFromVariantId", "rollToVariantId", "defaultVariantId", "slots"]) {
                    return .startTimestamp(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough.StartTimestamp.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "base", "weights", "defaultVariantId"]) {
                    return .weights(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough.Weights.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "variantId"]) {
                    return .variantId(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough.VariantId.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .variantId(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough.VariantId.coder.json(value)
                case .weights(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough.Weights.coder.json(value)
                case .startTimestamp(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough.StartTimestamp.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariantId: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        @Named("variantId")
        public var variantId: String

        public init(type: JSON, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Weights: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough.Weights.Base
        public var weights: [String: Double]
        @Named("defaultVariantId")
        public var defaultVariantId: String

        public init(type: JSON, base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough.Weights.Base, weights: [String: Double], defaultVariantId: String) {
            self.type = type
            self.base = base
            self.weights = weights
            self.defaultVariantId = defaultVariantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartTimestamp: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough.StartTimestamp.Base
        @Named("startTimestamp")
        public var startTimestamp: Double
        @Named("rollFromVariantId")
        public var rollFromVariantId: String
        @Named("rollToVariantId")
        public var rollToVariantId: String
        @Named("defaultVariantId")
        public var defaultVariantId: String
        public var slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough.StartTimestamp.Slots]
        @Named("finalPromille")
        public var finalPromille: Double?

        public init(
            type: JSON,
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough.StartTimestamp.Base,
            startTimestamp: Double,
            rollFromVariantId: String,
            rollToVariantId: String,
            defaultVariantId: String,
            slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough.StartTimestamp.Slots],
            finalPromille: Double? = nil
        ) {
            self.type = type
            self.base = base
            self.startTimestamp = startTimestamp
            self.rollFromVariantId = rollFromVariantId
            self.rollToVariantId = rollToVariantId
            self.defaultVariantId = defaultVariantId
            self.slots = slots
            self.finalPromille = finalPromille
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reuse: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var environment: String

        public init(active: Bool, environment: String) {
            self.active = active
            self.environment = environment
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Targets: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var note: String?

        public init(value: String, note: String? = nil) {
            self.value = value
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PausedOutcome: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        @Named("variantId")
        public var variantId: String

        public init(type: JSON, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var conditions: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions]
        public var outcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome

        public init(
            id: String,
            conditions: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Conditions],
            outcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules.Outcome
        ) {
            self.id = id
            self.conditions = conditions
            self.outcome = outcome
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments {
    public enum Fallthrough: Hashable, Sendable, JSON.Coded {
        indirect case variantId(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough.VariantId)
        indirect case weights(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough.Weights)
        indirect case startTimestamp(VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough.StartTimestamp)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.State {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variants: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var value: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Variants.Value
        public var label: String?
        public var description: String?

        public init(id: String, value: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Variants.Value, label: String? = nil, description: String? = nil) {
            self.id = id
            self.value = value
            self.label = label
            self.description = description
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Environments: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("pausedOutcome")
        public var pausedOutcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.PausedOutcome
        public var rules: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules]
        public var `fallthrough`: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough
        public var reuse: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Reuse?
        public var targets: [String: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Targets]]]]?
        public var revision: Double?

        public init(
            active: Bool,
            pausedOutcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.PausedOutcome,
            rules: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Rules],
            fallthrough: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Fallthrough,
            reuse: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Reuse? = nil,
            targets: [String: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update.Environments.Targets]]]]? = nil,
            revision: Double? = nil
        ) {
            self.active = active
            self.pausedOutcome = pausedOutcome
            self.rules = rules
            self.`fallthrough` = `fallthrough`
            self.reuse = reuse
            self.targets = targets
            self.revision = revision
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Variant.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Variant {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variant
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Split.Base.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Split.Base {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Split.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Split {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Split.Base.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Split.Base.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Split {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case split
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Rollout.Base.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Rollout.Base {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Rollout.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Rollout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Rollout.Base.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Rollout.Base.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Rollout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slots: Hashable, Sendable, JSON.Coded {
        @Named("durationMs")
        public var durationMs: Double
        public var promille: Double

        public init(durationMs: Double, promille: Double) {
            self.durationMs = durationMs
            self.promille = promille
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Rollout {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rollout
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("rollout") {
                    return .rollout(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Rollout.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("split") {
                    return .split(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Split.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("variant") {
                    return .variant(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Variant.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .variant(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Variant.coder.json(value)
                case .split(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Split.coder.json(value)
                case .rollout(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Rollout.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variant: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Variant.TypeValue
        @Named("variantId")
        public var variantId: String

        public init(variantId: String) {
            self.variantId = variantId
            self.type = .variant
        }

        private init(type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Variant.TypeValue, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Split: Hashable, Sendable, JSON.Coded {
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Split.Base
        @Named("defaultVariantId")
        public var defaultVariantId: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Split.TypeValue
        public var weights: [String: Double]

        public init(base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Split.Base, defaultVariantId: String, weights: [String: Double]) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.weights = weights
            self.type = .split
        }

        private init(
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Split.Base,
            defaultVariantId: String,
            type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Split.TypeValue,
            weights: [String: Double]
        ) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.type = type
            self.weights = weights
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rollout: Hashable, Sendable, JSON.Coded {
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Rollout.Base
        @Named("defaultVariantId")
        public var defaultVariantId: String
        @Named("rollFromVariantId")
        public var rollFromVariantId: String
        @Named("rollToVariantId")
        public var rollToVariantId: String
        public var slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Rollout.Slots]
        @Named("startTimestamp")
        public var startTimestamp: Double
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Rollout.TypeValue
        @Named("finalPromille")
        public var finalPromille: Double?

        public init(
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Rollout.Base,
            defaultVariantId: String,
            rollFromVariantId: String,
            rollToVariantId: String,
            slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Rollout.Slots],
            startTimestamp: Double,
            finalPromille: Double? = nil
        ) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.rollFromVariantId = rollFromVariantId
            self.rollToVariantId = rollToVariantId
            self.slots = slots
            self.startTimestamp = startTimestamp
            self.finalPromille = finalPromille
            self.type = .rollout
        }

        private init(
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Rollout.Base,
            defaultVariantId: String,
            rollFromVariantId: String,
            rollToVariantId: String,
            slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Rollout.Slots],
            startTimestamp: Double,
            type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Rollout.TypeValue,
            finalPromille: Double?
        ) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.rollFromVariantId = rollFromVariantId
            self.rollToVariantId = rollToVariantId
            self.slots = slots
            self.startTimestamp = startTimestamp
            self.type = type
            self.finalPromille = finalPromille
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.PausedOutcome.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.PausedOutcome {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variant
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Lhs.Segment.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Lhs.Segment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case segment
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Lhs.Entity.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Lhs.Entity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Lhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("entity") {
                    return .entity(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Lhs.Entity.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("segment") {
                    return .segment(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Lhs.Segment.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .segment(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Lhs.Segment.coder.json(value)
                case .entity(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Lhs.Entity.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segment: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Lhs.Segment.TypeValue

        public init() {
            self.type = .segment
        }

        private init(type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Lhs.Segment.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entity: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Lhs.Entity.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Lhs.Entity.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Items.ItemsValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .object(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["value"]) {
                    return .object2(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.json(value)
                case .object2(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Items.ItemsValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var value: Double
        public var label: String?
        public var note: String?

        public init(value: Double, label: String? = nil, note: String? = nil) {
            self.value = value
            self.label = label
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Items.ItemsValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var label: String?
        public var note: String?

        public init(value: String, label: String? = nil, note: String? = nil) {
            self.value = value
            self.label = label
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Items.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "list": .list
            case "list/inline": .listInline
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .list: "list"
        case .listInline: "list/inline"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Items {
    public enum ItemsValue: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object)
        indirect case object2(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object2)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Items {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case list
        case listInline
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Regex.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Regex {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case regex
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("regex") {
                    return .regex(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Regex.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["items", "type"]) {
                    return .items(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Items.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .items(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Items.coder.json(value)
                case .regex(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Regex.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var items: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Items.ItemsValue]
        public var type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Items.TypeValue

        public init(
            items: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Items.ItemsValue],
            type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Items.TypeValue
        ) {
            self.items = items
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Regex: Hashable, Sendable, JSON.Coded {
        public var flags: String
        public var pattern: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Regex.TypeValue

        public init(flags: String, pattern: String) {
            self.flags = flags
            self.pattern = pattern
            self.type = .regex
        }

        private init(flags: String, pattern: String, type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Regex.TypeValue) {
            self.flags = flags
            self.pattern = pattern
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CmpOptions: Hashable, Sendable, JSON.Coded {
        @Named("ignoreCase")
        public var ignoreCase: Bool?

        public init(ignoreCase: Bool? = nil) {
            self.ignoreCase = ignoreCase
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions {
    public enum Lhs: Hashable, Sendable, JSON.Coded {
        indirect case segment(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Lhs.Segment)
        indirect case entity(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Lhs.Entity)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions {
    public enum Rhs: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case items(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Items)
        indirect case regex(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs.Regex)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Variant.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Variant {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variant
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Split.Base.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Split.Base {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Split.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Split {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Split.Base.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Split.Base.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Split {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case split
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Rollout.Base.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Rollout.Base {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Rollout.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Rollout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Rollout.Base.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Rollout.Base.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Rollout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slots: Hashable, Sendable, JSON.Coded {
        @Named("durationMs")
        public var durationMs: Double
        public var promille: Double

        public init(durationMs: Double, promille: Double) {
            self.durationMs = durationMs
            self.promille = promille
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Rollout {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rollout
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("rollout") {
                    return .rollout(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Rollout.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("split") {
                    return .split(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Split.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("variant") {
                    return .variant(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Variant.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .variant(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Variant.coder.json(value)
                case .split(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Split.coder.json(value)
                case .rollout(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Rollout.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variant: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Variant.TypeValue
        @Named("variantId")
        public var variantId: String

        public init(variantId: String) {
            self.variantId = variantId
            self.type = .variant
        }

        private init(type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Variant.TypeValue, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Split: Hashable, Sendable, JSON.Coded {
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Split.Base
        @Named("defaultVariantId")
        public var defaultVariantId: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Split.TypeValue
        public var weights: [String: Double]

        public init(base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Split.Base, defaultVariantId: String, weights: [String: Double]) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.weights = weights
            self.type = .split
        }

        private init(
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Split.Base,
            defaultVariantId: String,
            type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Split.TypeValue,
            weights: [String: Double]
        ) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.type = type
            self.weights = weights
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rollout: Hashable, Sendable, JSON.Coded {
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Rollout.Base
        @Named("defaultVariantId")
        public var defaultVariantId: String
        @Named("rollFromVariantId")
        public var rollFromVariantId: String
        @Named("rollToVariantId")
        public var rollToVariantId: String
        public var slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Rollout.Slots]
        @Named("startTimestamp")
        public var startTimestamp: Double
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Rollout.TypeValue
        @Named("finalPromille")
        public var finalPromille: Double?

        public init(
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Rollout.Base,
            defaultVariantId: String,
            rollFromVariantId: String,
            rollToVariantId: String,
            slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Rollout.Slots],
            startTimestamp: Double,
            finalPromille: Double? = nil
        ) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.rollFromVariantId = rollFromVariantId
            self.rollToVariantId = rollToVariantId
            self.slots = slots
            self.startTimestamp = startTimestamp
            self.finalPromille = finalPromille
            self.type = .rollout
        }

        private init(
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Rollout.Base,
            defaultVariantId: String,
            rollFromVariantId: String,
            rollToVariantId: String,
            slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Rollout.Slots],
            startTimestamp: Double,
            type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Rollout.TypeValue,
            finalPromille: Double?
        ) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.rollFromVariantId = rollFromVariantId
            self.rollToVariantId = rollToVariantId
            self.slots = slots
            self.startTimestamp = startTimestamp
            self.type = type
            self.finalPromille = finalPromille
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var cmp: String
        public var lhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Lhs
        @Named("cmpOptions")
        public var cmpOptions: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.CmpOptions?
        public var rhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs?

        public init(
            cmp: String,
            lhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Lhs,
            cmpOptions: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.CmpOptions? = nil,
            rhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions.Rhs? = nil
        ) {
            self.cmp = cmp
            self.lhs = lhs
            self.cmpOptions = cmpOptions
            self.rhs = rhs
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules {
    public enum Outcome: Hashable, Sendable, JSON.Coded {
        indirect case variant(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Variant)
        indirect case split(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Split)
        indirect case rollout(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome.Rollout)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments {
    public enum Fallthrough: Hashable, Sendable, JSON.Coded {
        indirect case variant(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Variant)
        indirect case split(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Split)
        indirect case rollout(VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough.Rollout)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PausedOutcome: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.PausedOutcome.TypeValue
        @Named("variantId")
        public var variantId: String

        public init(variantId: String) {
            self.variantId = variantId
            self.type = .variant
        }

        private init(type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.PausedOutcome.TypeValue, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reuse: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var environment: String

        public init(active: Bool, environment: String) {
            self.active = active
            self.environment = environment
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions]
        public var id: String
        public var outcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome

        public init(
            conditions: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Conditions],
            id: String,
            outcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules.Outcome
        ) {
            self.conditions = conditions
            self.id = id
            self.outcome = outcome
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Targets: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var note: String?

        public init(value: String, note: String? = nil) {
            self.value = value
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "boolean": .boolean
            case "json": .json
            case "number": .number
            case "string": .string
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .boolean: "boolean"
        case .json: "json"
        case .number: "number"
        case .string: "string"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.State {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.TypeName {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Variants.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Variants {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case object(JSON)
        indirect case list([JSON])
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Environments: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var `fallthrough`: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough
        @Named("pausedOutcome")
        public var pausedOutcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.PausedOutcome
        public var rules: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules]
        public var reuse: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Reuse?
        public var revision: Double?
        public var targets: [String: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Targets]]]]?

        public init(
            active: Bool,
            fallthrough: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Fallthrough,
            pausedOutcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.PausedOutcome,
            rules: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Rules],
            reuse: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Reuse? = nil,
            revision: Double? = nil,
            targets: [String: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Environments.Targets]]]]? = nil
        ) {
            self.active = active
            self.`fallthrough` = `fallthrough`
            self.pausedOutcome = pausedOutcome
            self.rules = rules
            self.reuse = reuse
            self.revision = revision
            self.targets = targets
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case json
        case number
        case string
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update {
    public enum TypeName: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flag
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variants: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var description: String?
        public var label: String?
        public var value: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Variants.Value?

        public init(id: String, description: String? = nil, label: String? = nil, value: VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update.Variants.Value? = nil) {
            self.id = id
            self.description = description
            self.label = label
            self.value = value
        }
    }
}
