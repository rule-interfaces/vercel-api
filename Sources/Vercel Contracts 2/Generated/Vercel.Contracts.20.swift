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

extension VercelContracts2.V1.Projects.FeatureFlags.Flags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(
                idOrName: String,
                flagIdOrSlug: String,
                _ query: VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions.Reply.List
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions: HTTP.Interface {}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "feature-flags/flags"
        \.flagIdOrSlug
        "versions"
        HTTP.Query.form(VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions.Request.ListQuery.self)
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Double?
        public var cursor: String?
        public var environment: String?
        @Named("withMetadata")
        public var withMetadata: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(limit: Double? = nil, cursor: String? = nil, environment: String? = nil, withMetadata: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.limit = limit
            self.cursor = cursor
            self.environment = environment
            self.withMetadata = withMetadata
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions {
    public enum Reply {}
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var pagination: JSON
        public var versions: [VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions]

        public init(pagination: JSON, versions: [VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions]) {
            self.pagination = pagination
            self.versions = versions
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.State {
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

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var environments: [String: Vercel.Environments]
        public var seed: Double
        public var state: VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.State
        public var variants: [Vercel.Variants]
        public var description: String?
        @Named("maintainerIds")
        public var maintainerIds: [String]?
        public var permanent: Bool?
        public var tags: [String]?

        public init(
            environments: [String: Vercel.Environments],
            seed: Double,
            state: VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.State,
            variants: [Vercel.Variants],
            description: String? = nil,
            maintainerIds: [String]? = nil,
            permanent: Bool? = nil,
            tags: [String]? = nil
        ) {
            self.environments = environments
            self.seed = seed
            self.state = state
            self.variants = variants
            self.description = description
            self.maintainerIds = maintainerIds
            self.permanent = permanent
            self.tags = tags
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Versions: Hashable, Sendable, JSON.Coded {
        @Named("changedEnvironments")
        public var changedEnvironments: [String]
        @Named("createdAt")
        public var createdAt: Double
        @Named("flagId")
        public var flagId: String
        public var id: String
        public var revision: Double
        public var data: VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data
        @Named("createdBy")
        public var createdBy: String?
        public var message: String?
        public var metadata: Vercel.Metadata?

        public init(
            changedEnvironments: [String],
            createdAt: Double,
            flagId: String,
            id: String,
            revision: Double,
            data: VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data,
            createdBy: String? = nil,
            message: String? = nil,
            metadata: Vercel.Metadata? = nil
        ) {
            self.changedEnvironments = changedEnvironments
            self.createdAt = createdAt
            self.flagId = flagId
            self.id = id
            self.revision = revision
            self.data = data
            self.createdBy = createdBy
            self.message = message
            self.metadata = metadata
        }
    }
}
