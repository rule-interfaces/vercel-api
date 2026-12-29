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
    public struct Segments: Segments.Interface, Sendable {
        public protocol Interface {
            func list(
                idOrName: String,
                _ query: VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.FeatureFlags.Segments.Reply.List
            func replace(
                idOrName: String,
                _ query: VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.ReplaceQuery,
                _ request: VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.Replace
            ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.FeatureFlags.Segments.Reply.Replace
            func get(idOrName: String, segmentIdOrSlug: String, _ query: VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.Segment
            func update(
                idOrName: String,
                segmentIdOrSlug: String,
                _ query: VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.UpdateQuery,
                _ request: VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.Update
            ) async throws(Vercel.Failure) -> Vercel.Segment
            func delete(idOrName: String, segmentIdOrSlug: String, _ query: VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Segments: HTTP.Interface {}

extension VercelContracts2.V1.Projects.FeatureFlags.Segments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "feature-flags/segments"
        HTTP.Query.form(VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.ListQuery.self)
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Segments.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/projects"
        \.idOrName
        "feature-flags/segments"
        HTTP.Query.form(VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.ReplaceQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.Replace.self)
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Segments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "feature-flags/segments"
        \.segmentIdOrSlug
        HTTP.Query.form(VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.GetQuery.self)
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Segments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.idOrName
        "feature-flags/segments"
        \.segmentIdOrSlug
        HTTP.Query.form(VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.Update.self)
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Segments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.idOrName
        "feature-flags/segments"
        \.segmentIdOrSlug
        HTTP.Query.form(VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.DeleteQuery.self)
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Segments {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.FeatureFlags.Segments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("withMetadata")
        public var withMetadata: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(withMetadata: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.withMetadata = withMetadata
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Segments.Request {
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

extension VercelContracts2.V1.Projects.FeatureFlags.Segments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var label: String
        public var data: Vercel.Data5
        public var hint: String
        @Named("createdBy")
        public var createdBy: String?
        public var description: String?

        public init(slug: String, label: String, data: Vercel.Data5, hint: String, createdBy: String? = nil, description: String? = nil) {
            self.slug = slug
            self.label = label
            self.data = data
            self.hint = hint
            self.createdBy = createdBy
            self.description = description
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Segments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("withMetadata")
        public var withMetadata: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(withMetadata: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.withMetadata = withMetadata
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Segments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("withMetadata")
        public var withMetadata: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(withMetadata: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.withMetadata = withMetadata
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Segments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var operations: [VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.Update.Operations]?
        public var label: String?
        public var description: String?
        public var data: Vercel.Data5?
        public var hint: String?

        public init(
            operations: [VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.Update.Operations]? = nil,
            label: String? = nil,
            description: String? = nil,
            data: Vercel.Data5? = nil,
            hint: String? = nil
        ) {
            self.operations = operations
            self.label = label
            self.description = description
            self.data = data
            self.hint = hint
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Segments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("withMetadata")
        public var withMetadata: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(withMetadata: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.withMetadata = withMetadata
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Segments {
    public enum Reply {}
}

extension VercelContracts2.V1.Projects.FeatureFlags.Segments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Vercel.Segment]

        public init(data: [Vercel.Segment]) {
            self.data = data
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Segments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var data: Vercel.Data
        public var hint: String
        public var id: String
        public var label: String
        @Named("projectId")
        public var projectId: String
        public var slug: String
        @Named("typeName")
        public let typeName: VercelContracts2.V1.Projects.FeatureFlags.Segments.Reply.Replace.TypeName
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("createdBy")
        public var createdBy: String?
        public var description: String?
        @Named("usedByFlags")
        public var usedByFlags: [String]?
        @Named("usedBySegments")
        public var usedBySegments: [String]?

        public init(
            createdAt: Double,
            data: Vercel.Data,
            hint: String,
            id: String,
            label: String,
            projectId: String,
            slug: String,
            updatedAt: Double,
            createdBy: String? = nil,
            description: String? = nil,
            usedByFlags: [String]? = nil,
            usedBySegments: [String]? = nil
        ) {
            self.createdAt = createdAt
            self.data = data
            self.hint = hint
            self.id = id
            self.label = label
            self.projectId = projectId
            self.slug = slug
            self.updatedAt = updatedAt
            self.createdBy = createdBy
            self.description = description
            self.usedByFlags = usedByFlags
            self.usedBySegments = usedBySegments
            self.typeName = .segment
        }

        private init(
            createdAt: Double,
            data: Vercel.Data,
            hint: String,
            id: String,
            label: String,
            projectId: String,
            slug: String,
            typeName: VercelContracts2.V1.Projects.FeatureFlags.Segments.Reply.Replace.TypeName,
            updatedAt: Double,
            createdBy: String?,
            description: String?,
            usedByFlags: [String]?,
            usedBySegments: [String]?
        ) {
            self.createdAt = createdAt
            self.data = data
            self.hint = hint
            self.id = id
            self.label = label
            self.projectId = projectId
            self.slug = slug
            self.typeName = typeName
            self.updatedAt = updatedAt
            self.createdBy = createdBy
            self.description = description
            self.usedByFlags = usedByFlags
            self.usedBySegments = usedBySegments
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Segments.Reply.Replace.TypeName {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Segments.Reply.Replace {
    public enum TypeName: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case segment
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.Update.Operations.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.Update.Operations.Field {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "include": .include
            case "exclude": .exclude
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .include: "include"
        case .exclude: "exclude"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.Update.Operations {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.Update.Operations {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case include
        case exclude
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Operations: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.Update.Operations.Action
        public var field: VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.Update.Operations.Field
        public var entity: String
        public var attribute: String
        public var value: Vercel.Targets2

        public init(
            action: VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.Update.Operations.Action,
            field: VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.Update.Operations.Field,
            entity: String,
            attribute: String,
            value: Vercel.Targets2
        ) {
            self.action = action
            self.field = field
            self.entity = entity
            self.attribute = attribute
            self.value = value
        }
    }
}
