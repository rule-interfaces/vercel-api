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

extension VercelContracts1.V1.Projects.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connections: Connections.Interface, Sendable {
        public protocol Interface {
            func list(
                idOrName: String,
                _ query: VercelContracts1.V1.Projects.FeatureFlags.Connections.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Connections.Reply.List
            func replace(
                idOrName: String,
                _ query: VercelContracts1.V1.Projects.FeatureFlags.Connections.Request.ReplaceQuery,
                _ request: VercelContracts1.V1.Projects.FeatureFlags.Connections.Request.Replace
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Connections.Reply.Replace
            func delete(idOrName: String, consumerProjectId: String, _ query: VercelContracts1.V1.Projects.FeatureFlags.Connections.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Connections: HTTP.Interface {}

extension VercelContracts1.V1.Projects.FeatureFlags.Connections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "feature-flags/connections"
        HTTP.Query.form(VercelContracts1.V1.Projects.FeatureFlags.Connections.Request.ListQuery.self)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Connections.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/projects"
        \.idOrName
        "feature-flags/connections"
        HTTP.Query.form(VercelContracts1.V1.Projects.FeatureFlags.Connections.Request.ReplaceQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Projects.FeatureFlags.Connections.Request.Replace.self)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Connections.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.idOrName
        "feature-flags/connections"
        \.consumerProjectId
        HTTP.Query.form(VercelContracts1.V1.Projects.FeatureFlags.Connections.Request.DeleteQuery.self)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Connections {
    public enum Request {}
}

extension VercelContracts1.V1.Projects.FeatureFlags.Connections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var role: VercelContracts1.V1.Projects.FeatureFlags.Connections.Request.ListQuery.Role?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(role: VercelContracts1.V1.Projects.FeatureFlags.Connections.Request.ListQuery.Role? = nil, teamId: String? = nil, slug: String? = nil) {
            self.role = role
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Connections.Request {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Connections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("consumerProjectId")
        public var consumerProjectId: String

        public init(consumerProjectId: String) {
            self.consumerProjectId = consumerProjectId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Connections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Connections {
    public enum Reply {}
}

extension VercelContracts1.V1.Projects.FeatureFlags.Connections.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case data(VercelContracts1.V1.Projects.FeatureFlags.Connections.Reply.List.Data)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Connections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("consumerProjectId")
        public var consumerProjectId: String
        @Named("consumerProjectName")
        public var consumerProjectName: String
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        @Named("sourceProjectId")
        public var sourceProjectId: String
        @Named("sourceProjectName")
        public var sourceProjectName: String

        public init(consumerProjectId: String, consumerProjectName: String, createdAt: Double, createdBy: String, sourceProjectId: String, sourceProjectName: String) {
            self.consumerProjectId = consumerProjectId
            self.consumerProjectName = consumerProjectName
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.sourceProjectId = sourceProjectId
            self.sourceProjectName = sourceProjectName
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Connections.Request.ListQuery.Role {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Connections.Request.ListQuery {
    public enum Role: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case source
        case consumer
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Connections.Reply.List.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataValue: Hashable, Sendable, JSON.Coded {
        @Named("consumerProjectId")
        public var consumerProjectId: String
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        @Named("sourceProjectId")
        public var sourceProjectId: String
        @Named("consumerProjectName")
        public var consumerProjectName: String?
        @Named("sourceProjectName")
        public var sourceProjectName: String?

        public init(consumerProjectId: String, createdAt: Double, createdBy: String, sourceProjectId: String, consumerProjectName: String? = nil, sourceProjectName: String? = nil) {
            self.consumerProjectId = consumerProjectId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.sourceProjectId = sourceProjectId
            self.consumerProjectName = consumerProjectName
            self.sourceProjectName = sourceProjectName
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Connections.Reply.List {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["data"]) { return .data(try VercelContracts1.V1.Projects.FeatureFlags.Connections.Reply.List.Data.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .data(let value): try VercelContracts1.V1.Projects.FeatureFlags.Connections.Reply.List.Data.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Connections.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var data: [VercelContracts1.V1.Projects.FeatureFlags.Connections.Reply.List.Data.DataValue]

        public init(data: [VercelContracts1.V1.Projects.FeatureFlags.Connections.Reply.List.Data.DataValue]) {
            self.data = data
        }
    }
}
