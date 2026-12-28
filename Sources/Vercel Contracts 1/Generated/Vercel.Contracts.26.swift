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

extension VercelContracts1.V1.Projects.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Segments: Segments.Interface, Sendable {
        public protocol Interface {
            func list(
                idOrName: String,
                _ query: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.List
            func replace(
                idOrName: String,
                _ query: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.ReplaceQuery,
                _ request: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace
            func get(idOrName: String, segmentIdOrSlug: String, _ query: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.Segment
            func update(
                idOrName: String,
                segmentIdOrSlug: String,
                _ query: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.UpdateQuery,
                _ request: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update
            ) async throws(Vercel.Failure) -> Vercel.Segment
            func delete(idOrName: String, segmentIdOrSlug: String, _ query: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments: HTTP.Interface {}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "feature-flags/segments"
        HTTP.Query.form(VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.ListQuery.self)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/projects"
        \.idOrName
        "feature-flags/segments"
        HTTP.Query.form(VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.ReplaceQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.self)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "feature-flags/segments"
        \.segmentIdOrSlug
        HTTP.Query.form(VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.GetQuery.self)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.idOrName
        "feature-flags/segments"
        \.segmentIdOrSlug
        HTTP.Query.form(VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.self)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.idOrName
        "feature-flags/segments"
        \.segmentIdOrSlug
        HTTP.Query.form(VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.DeleteQuery.self)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments {
    public enum Request {}
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var label: String
        public var data: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data
        public var hint: String
        @Named("createdBy")
        public var createdBy: String?
        public var description: String?

        public init(slug: String, label: String, data: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data, hint: String, createdBy: String? = nil, description: String? = nil) {
            self.slug = slug
            self.label = label
            self.data = data
            self.hint = hint
            self.createdBy = createdBy
            self.description = description
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var operations: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Operations]?
        public var label: String?
        public var description: String?
        public var data: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data?
        public var hint: String?

        public init(
            operations: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Operations]? = nil,
            label: String? = nil,
            description: String? = nil,
            data: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data? = nil,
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments {
    public enum Reply {}
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Vercel.Segment]

        public init(data: [Vercel.Segment]) {
            self.data = data
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var data: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data
        public var hint: String
        public var id: String
        public var label: String
        @Named("projectId")
        public var projectId: String
        public var slug: String
        @Named("typeName")
        public let typeName: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.TypeName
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
            data: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data,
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
            data: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data,
            hint: String,
            id: String,
            label: String,
            projectId: String,
            slug: String,
            typeName: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.TypeName,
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Lhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "kind", "attribute"]) {
                    return .kind(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Lhs.Kind.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type"]) {
                    return .object(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Lhs.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Lhs.Object.coder.json(value)
                case .kind(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Lhs.Kind.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: JSON

        public init(type: JSON) {
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Lhs {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs.Items.TypeValue {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs.Items.ItemsValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .object(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["value"]) {
                    return .object2(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.json(value)
                case .object2(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs.Items.ItemsValue {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs.Items.ItemsValue {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs.Items {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case listInline
        case list
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs.Items {
    public enum ItemsValue: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object)
        indirect case object2(VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object2)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "pattern", "flags"]) {
                    return .pattern(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs.Pattern.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "items"]) {
                    return .items(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs.Items.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .items(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs.Items.coder.json(value)
                case .pattern(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs.Pattern.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs.Items.TypeValue
        public var items: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs.Items.ItemsValue]

        public init(
            type: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs.Items.TypeValue,
            items: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs.Items.ItemsValue]
        ) {
            self.type = type
            self.items = items
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions {
    public enum Lhs: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Lhs.Object)
        indirect case kind(VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Lhs.Kind)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions {
    public enum Rhs: Hashable, Sendable, JSON.Coded {
        indirect case items(VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs.Items)
        indirect case pattern(VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs.Pattern)
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CmpOptions: Hashable, Sendable, JSON.Coded {
        @Named("ignoreCase")
        public var ignoreCase: Bool?

        public init(ignoreCase: Bool? = nil) {
            self.ignoreCase = ignoreCase
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Outcome.Base {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BaseValue: Hashable, Sendable, JSON.Coded {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Outcome {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "base", "passPromille"]) {
                    return .base(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Outcome.Base.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type"]) {
                    return .object(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Outcome.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Outcome.Object.coder.json(value)
                case .base(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Outcome.Base.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: JSON

        public init(type: JSON) {
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Outcome.Base.BaseValue
        @Named("passPromille")
        public var passPromille: Double

        public init(type: JSON, base: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Outcome.Base.BaseValue, passPromille: Double) {
            self.type = type
            self.base = base
            self.passPromille = passPromille
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var lhs: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Lhs
        public var cmp: String
        public var rhs: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs?
        @Named("cmpOptions")
        public var cmpOptions: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.CmpOptions?

        public init(
            lhs: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Lhs,
            cmp: String,
            rhs: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.Rhs? = nil,
            cmpOptions: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions.CmpOptions? = nil
        ) {
            self.lhs = lhs
            self.cmp = cmp
            self.rhs = rhs
            self.cmpOptions = cmpOptions
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules {
    public enum Outcome: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Outcome.Object)
        indirect case base(VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Outcome.Base)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var conditions: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions]
        public var outcome: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Outcome

        public init(
            id: String,
            conditions: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Conditions],
            outcome: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules.Outcome
        ) {
            self.id = id
            self.conditions = conditions
            self.outcome = outcome
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Include: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var note: String?

        public init(value: String, note: String? = nil) {
            self.value = value
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Exclude: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var note: String?

        public init(value: String, note: String? = nil) {
            self.value = value
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var rules: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules]?
        public var include: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Include]]]?
        public var exclude: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Exclude]]]?

        public init(
            rules: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Rules]? = nil,
            include: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Include]]]? = nil,
            exclude: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace.Data.Exclude]]]? = nil
        ) {
            self.rules = rules
            self.include = include
            self.exclude = exclude
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Lhs.Segment.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Lhs.Segment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case segment
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Lhs.Entity.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Lhs.Entity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Lhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("entity") {
                    return .entity(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Lhs.Entity.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("segment") {
                    return .segment(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Lhs.Segment.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .segment(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Lhs.Segment.coder.json(value)
                case .entity(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Lhs.Entity.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segment: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Lhs.Segment.TypeValue

        public init() {
            self.type = .segment
        }

        private init(type: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Lhs.Segment.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entity: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Lhs.Entity.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Lhs.Entity.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Items.ItemsValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .object(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["value"]) {
                    return .object2(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.json(value)
                case .object2(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Items.ItemsValue {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Items.ItemsValue {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Items.TypeValue {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Items {
    public enum ItemsValue: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object)
        indirect case object2(VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object2)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Items {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case list
        case listInline
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Regex.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Regex {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case regex
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("regex") {
                    return .regex(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Regex.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["items", "type"]) {
                    return .items(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Items.coder.parse(json: json))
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
                case .items(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Items.coder.json(value)
                case .regex(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Regex.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var items: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Items.ItemsValue]
        public var type: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Items.TypeValue

        public init(
            items: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Items.ItemsValue],
            type: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Items.TypeValue
        ) {
            self.items = items
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Regex: Hashable, Sendable, JSON.Coded {
        public var flags: String
        public var pattern: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Regex.TypeValue

        public init(flags: String, pattern: String) {
            self.flags = flags
            self.pattern = pattern
            self.type = .regex
        }

        private init(flags: String, pattern: String, type: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Regex.TypeValue) {
            self.flags = flags
            self.pattern = pattern
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CmpOptions: Hashable, Sendable, JSON.Coded {
        @Named("ignoreCase")
        public var ignoreCase: Bool?

        public init(ignoreCase: Bool? = nil) {
            self.ignoreCase = ignoreCase
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions {
    public enum Lhs: Hashable, Sendable, JSON.Coded {
        indirect case segment(VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Lhs.Segment)
        indirect case entity(VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Lhs.Entity)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions {
    public enum Rhs: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case items(VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Items)
        indirect case regex(VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs.Regex)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome.All.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome.All {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case all
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome.Split.Base.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome.Split.Base {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome.Split.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome.Split {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome.Split.Base.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome.Split.Base.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome.Split {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case split
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("split") {
                    return .split(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome.Split.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all") { return .all(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome.All.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .all(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome.All.coder.json(value)
                case .split(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome.Split.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct All: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome.All.TypeValue

        public init() {
            self.type = .all
        }

        private init(type: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome.All.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Split: Hashable, Sendable, JSON.Coded {
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome.Split.Base
        @Named("passPromille")
        public var passPromille: Double
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome.Split.TypeValue

        public init(base: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome.Split.Base, passPromille: Double) {
            self.base = base
            self.passPromille = passPromille
            self.type = .split
        }

        private init(
            base: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome.Split.Base,
            passPromille: Double,
            type: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome.Split.TypeValue
        ) {
            self.base = base
            self.passPromille = passPromille
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var cmp: String
        public var lhs: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Lhs
        @Named("cmpOptions")
        public var cmpOptions: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.CmpOptions?
        public var rhs: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs?

        public init(
            cmp: String,
            lhs: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Lhs,
            cmpOptions: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.CmpOptions? = nil,
            rhs: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions.Rhs? = nil
        ) {
            self.cmp = cmp
            self.lhs = lhs
            self.cmpOptions = cmpOptions
            self.rhs = rhs
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules {
    public enum Outcome: Hashable, Sendable, JSON.Coded {
        indirect case all(VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome.All)
        indirect case split(VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome.Split)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Exclude: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var note: String?

        public init(value: String, note: String? = nil) {
            self.value = value
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Include: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var note: String?

        public init(value: String, note: String? = nil) {
            self.value = value
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions]
        public var id: String
        public var outcome: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome

        public init(
            conditions: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Conditions],
            id: String,
            outcome: VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules.Outcome
        ) {
            self.conditions = conditions
            self.id = id
            self.outcome = outcome
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.TypeName {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var exclude: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Exclude]]]?
        public var include: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Include]]]?
        public var rules: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules]?

        public init(
            exclude: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Exclude]]]? = nil,
            include: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Include]]]? = nil,
            rules: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace.Data.Rules]? = nil
        ) {
            self.exclude = exclude
            self.include = include
            self.rules = rules
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace {
    public enum TypeName: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case segment
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Operations.Action {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Operations.Field {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Operations {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Operations {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case include
        case exclude
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Operations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var note: String?

        public init(value: String, note: String? = nil) {
            self.value = value
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Lhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "kind", "attribute"]) {
                    return .kind(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Lhs.Kind.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type"]) {
                    return .object(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Lhs.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Lhs.Object.coder.json(value)
                case .kind(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Lhs.Kind.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: JSON

        public init(type: JSON) {
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Lhs {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs.Items.TypeValue {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs.Items.ItemsValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .object(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["value"]) {
                    return .object2(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.json(value)
                case .object2(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs.Items.ItemsValue {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs.Items.ItemsValue {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs.Items {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case listInline
        case list
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs.Items {
    public enum ItemsValue: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object)
        indirect case object2(VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object2)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "pattern", "flags"]) {
                    return .pattern(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs.Pattern.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "items"]) {
                    return .items(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs.Items.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .items(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs.Items.coder.json(value)
                case .pattern(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs.Pattern.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs.Items.TypeValue
        public var items: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs.Items.ItemsValue]

        public init(
            type: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs.Items.TypeValue,
            items: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs.Items.ItemsValue]
        ) {
            self.type = type
            self.items = items
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions {
    public enum Lhs: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Lhs.Object)
        indirect case kind(VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Lhs.Kind)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions {
    public enum Rhs: Hashable, Sendable, JSON.Coded {
        indirect case items(VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs.Items)
        indirect case pattern(VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs.Pattern)
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CmpOptions: Hashable, Sendable, JSON.Coded {
        @Named("ignoreCase")
        public var ignoreCase: Bool?

        public init(ignoreCase: Bool? = nil) {
            self.ignoreCase = ignoreCase
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Outcome.Base {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BaseValue: Hashable, Sendable, JSON.Coded {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Outcome {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "base", "passPromille"]) {
                    return .base(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Outcome.Base.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type"]) {
                    return .object(try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Outcome.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Outcome.Object.coder.json(value)
                case .base(let value): try VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Outcome.Base.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: JSON

        public init(type: JSON) {
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Outcome.Base.BaseValue
        @Named("passPromille")
        public var passPromille: Double

        public init(type: JSON, base: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Outcome.Base.BaseValue, passPromille: Double) {
            self.type = type
            self.base = base
            self.passPromille = passPromille
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var lhs: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Lhs
        public var cmp: String
        public var rhs: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs?
        @Named("cmpOptions")
        public var cmpOptions: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.CmpOptions?

        public init(
            lhs: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Lhs,
            cmp: String,
            rhs: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.Rhs? = nil,
            cmpOptions: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions.CmpOptions? = nil
        ) {
            self.lhs = lhs
            self.cmp = cmp
            self.rhs = rhs
            self.cmpOptions = cmpOptions
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules {
    public enum Outcome: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Outcome.Object)
        indirect case base(VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Outcome.Base)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var conditions: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions]
        public var outcome: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Outcome

        public init(
            id: String,
            conditions: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Conditions],
            outcome: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules.Outcome
        ) {
            self.id = id
            self.conditions = conditions
            self.outcome = outcome
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Include: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var note: String?

        public init(value: String, note: String? = nil) {
            self.value = value
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Exclude: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var note: String?

        public init(value: String, note: String? = nil) {
            self.value = value
            self.note = note
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Operations: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Operations.Action
        public var field: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Operations.Field
        public var entity: String
        public var attribute: String
        public var value: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Operations.Value

        public init(
            action: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Operations.Action,
            field: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Operations.Field,
            entity: String,
            attribute: String,
            value: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Operations.Value
        ) {
            self.action = action
            self.field = field
            self.entity = entity
            self.attribute = attribute
            self.value = value
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var rules: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules]?
        public var include: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Include]]]?
        public var exclude: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Exclude]]]?

        public init(
            rules: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Rules]? = nil,
            include: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Include]]]? = nil,
            exclude: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Update.Data.Exclude]]]? = nil
        ) {
            self.rules = rules
            self.include = include
            self.exclude = exclude
        }
    }
}
