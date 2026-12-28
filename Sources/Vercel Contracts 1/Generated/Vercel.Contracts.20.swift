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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(
                idOrName: String,
                flagIdOrSlug: String,
                _ query: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions: HTTP.Interface {}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "feature-flags/flags"
        \.flagIdOrSlug
        "versions"
        HTTP.Query.form(VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Request.ListQuery.self)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions {
    public enum Request {}
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Request {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions {
    public enum Reply {}
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var pagination: JSON
        public var versions: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions]

        public init(pagination: JSON, versions: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions]) {
            self.pagination = pagination
            self.versions = versions
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Variant.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Variant {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variant
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Split.Base.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Split.Base {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Split.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Split {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Split.Base.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Split.Base.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Split {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case split
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Rollout.Base.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Rollout.Base {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Rollout.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Rollout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Rollout.Base.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Rollout.Base.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Rollout {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Rollout {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rollout
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("rollout") {
                    return .rollout(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Rollout.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("split") {
                    return .split(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Split.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("variant") {
                    return .variant(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Variant.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .variant(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Variant.coder.json(value)
                case .split(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Split.coder.json(value)
                case .rollout(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Rollout.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variant: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Variant.TypeValue
        @Named("variantId")
        public var variantId: String

        public init(variantId: String) {
            self.variantId = variantId
            self.type = .variant
        }

        private init(type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Variant.TypeValue, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Split: Hashable, Sendable, JSON.Coded {
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Split.Base
        @Named("defaultVariantId")
        public var defaultVariantId: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Split.TypeValue
        public var weights: [String: Double]

        public init(base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Split.Base, defaultVariantId: String, weights: [String: Double]) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.weights = weights
            self.type = .split
        }

        private init(
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Split.Base,
            defaultVariantId: String,
            type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Split.TypeValue,
            weights: [String: Double]
        ) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.type = type
            self.weights = weights
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rollout: Hashable, Sendable, JSON.Coded {
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Rollout.Base
        @Named("defaultVariantId")
        public var defaultVariantId: String
        @Named("rollFromVariantId")
        public var rollFromVariantId: String
        @Named("rollToVariantId")
        public var rollToVariantId: String
        public var slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Rollout.Slots]
        @Named("startTimestamp")
        public var startTimestamp: Double
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Rollout.TypeValue
        @Named("finalPromille")
        public var finalPromille: Double?

        public init(
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Rollout.Base,
            defaultVariantId: String,
            rollFromVariantId: String,
            rollToVariantId: String,
            slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Rollout.Slots],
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
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Rollout.Base,
            defaultVariantId: String,
            rollFromVariantId: String,
            rollToVariantId: String,
            slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Rollout.Slots],
            startTimestamp: Double,
            type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Rollout.TypeValue,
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.PausedOutcome.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.PausedOutcome {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variant
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Lhs.Segment.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Lhs.Segment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case segment
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Lhs.Entity.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Lhs.Entity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Lhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("entity") {
                    return .entity(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Lhs.Entity.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("segment") {
                    return .segment(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Lhs.Segment.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .segment(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Lhs.Segment.coder.json(value)
                case .entity(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Lhs.Entity.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segment: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Lhs.Segment.TypeValue

        public init() {
            self.type = .segment
        }

        private init(type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Lhs.Segment.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entity: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Lhs.Entity.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Lhs.Entity.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Items.ItemsValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .object(
                            try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.parse(json: json)
                        )
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["value"]) {
                    return .object2(
                        try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.parse(json: json)
                    )
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.json(value)

                case .object2(let value):
                    try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Items.ItemsValue {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Items.ItemsValue {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Items.TypeValue {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Items {
    public enum ItemsValue: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object)
        indirect case object2(VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object2)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Items {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case list
        case listInline
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Regex.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Regex {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case regex
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("regex") {
                    return .regex(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Regex.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["items", "type"]) {
                    return .items(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Items.coder.parse(json: json))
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
                case .items(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Items.coder.json(value)
                case .regex(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Regex.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var items: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Items.ItemsValue]
        public var type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Items.TypeValue

        public init(
            items: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Items.ItemsValue],
            type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Items.TypeValue
        ) {
            self.items = items
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Regex: Hashable, Sendable, JSON.Coded {
        public var flags: String
        public var pattern: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Regex.TypeValue

        public init(flags: String, pattern: String) {
            self.flags = flags
            self.pattern = pattern
            self.type = .regex
        }

        private init(flags: String, pattern: String, type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Regex.TypeValue) {
            self.flags = flags
            self.pattern = pattern
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CmpOptions: Hashable, Sendable, JSON.Coded {
        @Named("ignoreCase")
        public var ignoreCase: Bool?

        public init(ignoreCase: Bool? = nil) {
            self.ignoreCase = ignoreCase
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions {
    public enum Lhs: Hashable, Sendable, JSON.Coded {
        indirect case segment(VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Lhs.Segment)
        indirect case entity(VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Lhs.Entity)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions {
    public enum Rhs: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case items(VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Items)
        indirect case regex(VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs.Regex)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Variant.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Variant {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variant
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Split.Base.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Split.Base {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Split.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Split {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Split.Base.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Split.Base.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Split {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case split
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Rollout.Base.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Rollout.Base {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Rollout.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Rollout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Rollout.Base.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Rollout.Base.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Rollout {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Rollout {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rollout
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("rollout") {
                    return .rollout(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Rollout.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("split") {
                    return .split(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Split.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("variant") {
                    return .variant(try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Variant.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .variant(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Variant.coder.json(value)
                case .split(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Split.coder.json(value)
                case .rollout(let value): try VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Rollout.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variant: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Variant.TypeValue
        @Named("variantId")
        public var variantId: String

        public init(variantId: String) {
            self.variantId = variantId
            self.type = .variant
        }

        private init(type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Variant.TypeValue, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Split: Hashable, Sendable, JSON.Coded {
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Split.Base
        @Named("defaultVariantId")
        public var defaultVariantId: String
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Split.TypeValue
        public var weights: [String: Double]

        public init(
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Split.Base,
            defaultVariantId: String,
            weights: [String: Double]
        ) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.weights = weights
            self.type = .split
        }

        private init(
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Split.Base,
            defaultVariantId: String,
            type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Split.TypeValue,
            weights: [String: Double]
        ) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.type = type
            self.weights = weights
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rollout: Hashable, Sendable, JSON.Coded {
        public var base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Rollout.Base
        @Named("defaultVariantId")
        public var defaultVariantId: String
        @Named("rollFromVariantId")
        public var rollFromVariantId: String
        @Named("rollToVariantId")
        public var rollToVariantId: String
        public var slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Rollout.Slots]
        @Named("startTimestamp")
        public var startTimestamp: Double
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Rollout.TypeValue
        @Named("finalPromille")
        public var finalPromille: Double?

        public init(
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Rollout.Base,
            defaultVariantId: String,
            rollFromVariantId: String,
            rollToVariantId: String,
            slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Rollout.Slots],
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
            base: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Rollout.Base,
            defaultVariantId: String,
            rollFromVariantId: String,
            rollToVariantId: String,
            slots: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Rollout.Slots],
            startTimestamp: Double,
            type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Rollout.TypeValue,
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var cmp: String
        public var lhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Lhs
        @Named("cmpOptions")
        public var cmpOptions: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.CmpOptions?
        public var rhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs?

        public init(
            cmp: String,
            lhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Lhs,
            cmpOptions: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.CmpOptions? = nil,
            rhs: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions.Rhs? = nil
        ) {
            self.cmp = cmp
            self.lhs = lhs
            self.cmpOptions = cmpOptions
            self.rhs = rhs
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules {
    public enum Outcome: Hashable, Sendable, JSON.Coded {
        indirect case variant(VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Variant)
        indirect case split(VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Split)
        indirect case rollout(VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome.Rollout)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments {
    public enum Fallthrough: Hashable, Sendable, JSON.Coded {
        indirect case variant(VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Variant)
        indirect case split(VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Split)
        indirect case rollout(VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough.Rollout)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PausedOutcome: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.PausedOutcome.TypeValue
        @Named("variantId")
        public var variantId: String

        public init(variantId: String) {
            self.variantId = variantId
            self.type = .variant
        }

        private init(type: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.PausedOutcome.TypeValue, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions]
        public var id: String
        public var outcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome

        public init(
            conditions: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Conditions],
            id: String,
            outcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules.Outcome
        ) {
            self.conditions = conditions
            self.id = id
            self.outcome = outcome
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.State {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Variants.Value {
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Variants {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case object(JSON)
        indirect case list([JSON])
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Environments: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var `fallthrough`: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough
        @Named("pausedOutcome")
        public var pausedOutcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.PausedOutcome
        public var rules: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules]
        public var reuse: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Reuse?
        public var revision: Double?
        public var targets: [String: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Targets]]]]?

        public init(
            active: Bool,
            fallthrough: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Fallthrough,
            pausedOutcome: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.PausedOutcome,
            rules: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Rules],
            reuse: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Reuse? = nil,
            revision: Double? = nil,
            targets: [String: [String: [String: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments.Targets]]]]? = nil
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variants: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var description: String?
        public var label: String?
        public var value: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Variants.Value?

        public init(id: String, description: String? = nil, label: String? = nil, value: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Variants.Value? = nil) {
            self.id = id
            self.description = description
            self.label = label
            self.value = value
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Metadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var environments: [String: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments]
        public var seed: Double
        public var state: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.State
        public var variants: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Variants]
        public var description: String?
        @Named("maintainerIds")
        public var maintainerIds: [String]?
        public var permanent: Bool?
        public var tags: [String]?

        public init(
            environments: [String: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Environments],
            seed: Double,
            state: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.State,
            variants: [VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data.Variants],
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

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var creator: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Metadata.Creator?

        public init(creator: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Metadata.Creator? = nil) {
            self.creator = creator
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List {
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
        public var data: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data
        @Named("createdBy")
        public var createdBy: String?
        public var message: String?
        public var metadata: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Metadata?

        public init(
            changedEnvironments: [String],
            createdAt: Double,
            flagId: String,
            id: String,
            revision: Double,
            data: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Data,
            createdBy: String? = nil,
            message: String? = nil,
            metadata: VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.Versions.Metadata? = nil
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
