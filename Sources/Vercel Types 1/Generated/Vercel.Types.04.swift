import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Flag: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public var environments: [String: Vercel.Flag.Environments]
        public var id: String
        public var kind: Vercel.Flag.Kind
        @Named("ownerId")
        public var ownerId: String
        @Named("projectId")
        public var projectId: String
        public var revision: Double
        public var seed: Double
        public var slug: String
        public var state: Vercel.Flag.State
        @Named("typeName")
        public let typeName: Vercel.Flag.TypeName
        @Named("updatedAt")
        public var updatedAt: Double
        public var variants: [Vercel.Flag.Variants]
        public var description: String?
        @Named("maintainerIds")
        public var maintainerIds: [String]?
        public var permanent: Bool?
        @Named("seenInProduction")
        public var seenInProduction: Bool?
        public var tags: [String]?
        @Named("updatedBy")
        public var updatedBy: String?
        public var metadata: Vercel.Flag.Metadata?

        public init(
            createdAt: Double,
            createdBy: String,
            environments: [String: Vercel.Flag.Environments],
            id: String,
            kind: Vercel.Flag.Kind,
            ownerId: String,
            projectId: String,
            revision: Double,
            seed: Double,
            slug: String,
            state: Vercel.Flag.State,
            updatedAt: Double,
            variants: [Vercel.Flag.Variants],
            description: String? = nil,
            maintainerIds: [String]? = nil,
            permanent: Bool? = nil,
            seenInProduction: Bool? = nil,
            tags: [String]? = nil,
            updatedBy: String? = nil,
            metadata: Vercel.Flag.Metadata? = nil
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
            self.metadata = metadata
            self.typeName = .flag
        }

        private init(
            createdAt: Double,
            createdBy: String,
            environments: [String: Vercel.Flag.Environments],
            id: String,
            kind: Vercel.Flag.Kind,
            ownerId: String,
            projectId: String,
            revision: Double,
            seed: Double,
            slug: String,
            state: Vercel.Flag.State,
            typeName: Vercel.Flag.TypeName,
            updatedAt: Double,
            variants: [Vercel.Flag.Variants],
            description: String?,
            maintainerIds: [String]?,
            permanent: Bool?,
            seenInProduction: Bool?,
            tags: [String]?,
            updatedBy: String?,
            metadata: Vercel.Flag.Metadata?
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
            self.metadata = metadata
        }
    }
}

extension Vercel.Flag.Environments.Fallthrough.Variant.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Flag.Environments.Fallthrough.Variant {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variant
    }
}

extension Vercel.Flag.Environments.Fallthrough.Split.Base.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Flag.Environments.Fallthrough.Split.Base {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension Vercel.Flag.Environments.Fallthrough.Split.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Flag.Environments.Fallthrough.Split {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: Vercel.Flag.Environments.Fallthrough.Split.Base.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: Vercel.Flag.Environments.Fallthrough.Split.Base.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension Vercel.Flag.Environments.Fallthrough.Split {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case split
    }
}

extension Vercel.Flag.Environments.Fallthrough.Rollout.Base.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Flag.Environments.Fallthrough.Rollout.Base {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension Vercel.Flag.Environments.Fallthrough.Rollout.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Flag.Environments.Fallthrough.Rollout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: Vercel.Flag.Environments.Fallthrough.Rollout.Base.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: Vercel.Flag.Environments.Fallthrough.Rollout.Base.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension Vercel.Flag.Environments.Fallthrough.Rollout {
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

extension Vercel.Flag.Environments.Fallthrough.Rollout {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rollout
    }
}

extension Vercel.Flag.Environments.Fallthrough {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("rollout") { return .rollout(try Vercel.Flag.Environments.Fallthrough.Rollout.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("split") { return .split(try Vercel.Flag.Environments.Fallthrough.Split.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("variant") { return .variant(try Vercel.Flag.Environments.Fallthrough.Variant.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .variant(let value): try Vercel.Flag.Environments.Fallthrough.Variant.coder.json(value)
                case .split(let value): try Vercel.Flag.Environments.Fallthrough.Split.coder.json(value)
                case .rollout(let value): try Vercel.Flag.Environments.Fallthrough.Rollout.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Flag.Environments.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variant: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Flag.Environments.Fallthrough.Variant.TypeValue
        @Named("variantId")
        public var variantId: String

        public init(variantId: String) {
            self.variantId = variantId
            self.type = .variant
        }

        private init(type: Vercel.Flag.Environments.Fallthrough.Variant.TypeValue, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension Vercel.Flag.Environments.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Split: Hashable, Sendable, JSON.Coded {
        public var base: Vercel.Flag.Environments.Fallthrough.Split.Base
        @Named("defaultVariantId")
        public var defaultVariantId: String
        public let type: Vercel.Flag.Environments.Fallthrough.Split.TypeValue
        public var weights: [String: Double]

        public init(base: Vercel.Flag.Environments.Fallthrough.Split.Base, defaultVariantId: String, weights: [String: Double]) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.weights = weights
            self.type = .split
        }

        private init(base: Vercel.Flag.Environments.Fallthrough.Split.Base, defaultVariantId: String, type: Vercel.Flag.Environments.Fallthrough.Split.TypeValue, weights: [String: Double]) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.type = type
            self.weights = weights
        }
    }
}

extension Vercel.Flag.Environments.Fallthrough {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rollout: Hashable, Sendable, JSON.Coded {
        public var base: Vercel.Flag.Environments.Fallthrough.Rollout.Base
        @Named("defaultVariantId")
        public var defaultVariantId: String
        @Named("rollFromVariantId")
        public var rollFromVariantId: String
        @Named("rollToVariantId")
        public var rollToVariantId: String
        public var slots: [Vercel.Flag.Environments.Fallthrough.Rollout.Slots]
        @Named("startTimestamp")
        public var startTimestamp: Double
        public let type: Vercel.Flag.Environments.Fallthrough.Rollout.TypeValue
        @Named("finalPromille")
        public var finalPromille: Double?

        public init(
            base: Vercel.Flag.Environments.Fallthrough.Rollout.Base,
            defaultVariantId: String,
            rollFromVariantId: String,
            rollToVariantId: String,
            slots: [Vercel.Flag.Environments.Fallthrough.Rollout.Slots],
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
            base: Vercel.Flag.Environments.Fallthrough.Rollout.Base,
            defaultVariantId: String,
            rollFromVariantId: String,
            rollToVariantId: String,
            slots: [Vercel.Flag.Environments.Fallthrough.Rollout.Slots],
            startTimestamp: Double,
            type: Vercel.Flag.Environments.Fallthrough.Rollout.TypeValue,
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

extension Vercel.Flag.Environments.PausedOutcome.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Flag.Environments.PausedOutcome {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variant
    }
}

extension Vercel.Flag.Environments.Rules.Conditions.Lhs.Segment.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Flag.Environments.Rules.Conditions.Lhs.Segment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case segment
    }
}

extension Vercel.Flag.Environments.Rules.Conditions.Lhs.Entity.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Flag.Environments.Rules.Conditions.Lhs.Entity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension Vercel.Flag.Environments.Rules.Conditions.Lhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("entity") { return .entity(try Vercel.Flag.Environments.Rules.Conditions.Lhs.Entity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("segment") { return .segment(try Vercel.Flag.Environments.Rules.Conditions.Lhs.Segment.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .segment(let value): try Vercel.Flag.Environments.Rules.Conditions.Lhs.Segment.coder.json(value)
                case .entity(let value): try Vercel.Flag.Environments.Rules.Conditions.Lhs.Entity.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Flag.Environments.Rules.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segment: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Flag.Environments.Rules.Conditions.Lhs.Segment.TypeValue

        public init() {
            self.type = .segment
        }

        private init(type: Vercel.Flag.Environments.Rules.Conditions.Lhs.Segment.TypeValue) {
            self.type = type
        }
    }
}

extension Vercel.Flag.Environments.Rules.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entity: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: Vercel.Flag.Environments.Rules.Conditions.Lhs.Entity.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: Vercel.Flag.Environments.Rules.Conditions.Lhs.Entity.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension Vercel.Flag.Environments.Rules.Conditions.Rhs.Items.ItemsValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .object(try Vercel.Flag.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["value"]) { return .object2(try Vercel.Flag.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.Flag.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.json(value)
                case .object2(let value): try Vercel.Flag.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Flag.Environments.Rules.Conditions.Rhs.Items.ItemsValue {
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

extension Vercel.Flag.Environments.Rules.Conditions.Rhs.Items.ItemsValue {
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

extension Vercel.Flag.Environments.Rules.Conditions.Rhs.Items.TypeValue {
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

extension Vercel.Flag.Environments.Rules.Conditions.Rhs.Items {
    public enum ItemsValue: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.Flag.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object)
        indirect case object2(Vercel.Flag.Environments.Rules.Conditions.Rhs.Items.ItemsValue.Object2)
        case other(JSON)
    }
}

extension Vercel.Flag.Environments.Rules.Conditions.Rhs.Items {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case list
        case listInline
        case other(String)
    }
}

extension Vercel.Flag.Environments.Rules.Conditions.Rhs.Regex.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Flag.Environments.Rules.Conditions.Rhs.Regex {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case regex
    }
}

extension Vercel.Flag.Environments.Rules.Conditions.Rhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("regex") { return .regex(try Vercel.Flag.Environments.Rules.Conditions.Rhs.Regex.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["items", "type"]) { return .items(try Vercel.Flag.Environments.Rules.Conditions.Rhs.Items.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .items(let value): try Vercel.Flag.Environments.Rules.Conditions.Rhs.Items.coder.json(value)
                case .regex(let value): try Vercel.Flag.Environments.Rules.Conditions.Rhs.Regex.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Flag.Environments.Rules.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var items: [Vercel.Flag.Environments.Rules.Conditions.Rhs.Items.ItemsValue]
        public var type: Vercel.Flag.Environments.Rules.Conditions.Rhs.Items.TypeValue

        public init(items: [Vercel.Flag.Environments.Rules.Conditions.Rhs.Items.ItemsValue], type: Vercel.Flag.Environments.Rules.Conditions.Rhs.Items.TypeValue) {
            self.items = items
            self.type = type
        }
    }
}

extension Vercel.Flag.Environments.Rules.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Regex: Hashable, Sendable, JSON.Coded {
        public var flags: String
        public var pattern: String
        public let type: Vercel.Flag.Environments.Rules.Conditions.Rhs.Regex.TypeValue

        public init(flags: String, pattern: String) {
            self.flags = flags
            self.pattern = pattern
            self.type = .regex
        }

        private init(flags: String, pattern: String, type: Vercel.Flag.Environments.Rules.Conditions.Rhs.Regex.TypeValue) {
            self.flags = flags
            self.pattern = pattern
            self.type = type
        }
    }
}

extension Vercel.Flag.Environments.Rules.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CmpOptions: Hashable, Sendable, JSON.Coded {
        @Named("ignoreCase")
        public var ignoreCase: Bool?

        public init(ignoreCase: Bool? = nil) {
            self.ignoreCase = ignoreCase
        }
    }
}

extension Vercel.Flag.Environments.Rules.Conditions {
    public enum Lhs: Hashable, Sendable, JSON.Coded {
        indirect case segment(Vercel.Flag.Environments.Rules.Conditions.Lhs.Segment)
        indirect case entity(Vercel.Flag.Environments.Rules.Conditions.Lhs.Entity)
        case other(JSON)
    }
}

extension Vercel.Flag.Environments.Rules.Conditions {
    public enum Rhs: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case items(Vercel.Flag.Environments.Rules.Conditions.Rhs.Items)
        indirect case regex(Vercel.Flag.Environments.Rules.Conditions.Rhs.Regex)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Vercel.Flag.Environments.Rules.Outcome.Variant.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Flag.Environments.Rules.Outcome.Variant {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variant
    }
}

extension Vercel.Flag.Environments.Rules.Outcome.Split.Base.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Flag.Environments.Rules.Outcome.Split.Base {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension Vercel.Flag.Environments.Rules.Outcome.Split.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Flag.Environments.Rules.Outcome.Split {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: Vercel.Flag.Environments.Rules.Outcome.Split.Base.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: Vercel.Flag.Environments.Rules.Outcome.Split.Base.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension Vercel.Flag.Environments.Rules.Outcome.Split {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case split
    }
}

extension Vercel.Flag.Environments.Rules.Outcome.Rollout.Base.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Flag.Environments.Rules.Outcome.Rollout.Base {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension Vercel.Flag.Environments.Rules.Outcome.Rollout.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Flag.Environments.Rules.Outcome.Rollout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: Vercel.Flag.Environments.Rules.Outcome.Rollout.Base.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: Vercel.Flag.Environments.Rules.Outcome.Rollout.Base.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension Vercel.Flag.Environments.Rules.Outcome.Rollout {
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

extension Vercel.Flag.Environments.Rules.Outcome.Rollout {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rollout
    }
}

extension Vercel.Flag.Environments.Rules.Outcome {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("rollout") { return .rollout(try Vercel.Flag.Environments.Rules.Outcome.Rollout.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("split") { return .split(try Vercel.Flag.Environments.Rules.Outcome.Split.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("variant") { return .variant(try Vercel.Flag.Environments.Rules.Outcome.Variant.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .variant(let value): try Vercel.Flag.Environments.Rules.Outcome.Variant.coder.json(value)
                case .split(let value): try Vercel.Flag.Environments.Rules.Outcome.Split.coder.json(value)
                case .rollout(let value): try Vercel.Flag.Environments.Rules.Outcome.Rollout.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Flag.Environments.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variant: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Flag.Environments.Rules.Outcome.Variant.TypeValue
        @Named("variantId")
        public var variantId: String

        public init(variantId: String) {
            self.variantId = variantId
            self.type = .variant
        }

        private init(type: Vercel.Flag.Environments.Rules.Outcome.Variant.TypeValue, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension Vercel.Flag.Environments.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Split: Hashable, Sendable, JSON.Coded {
        public var base: Vercel.Flag.Environments.Rules.Outcome.Split.Base
        @Named("defaultVariantId")
        public var defaultVariantId: String
        public let type: Vercel.Flag.Environments.Rules.Outcome.Split.TypeValue
        public var weights: [String: Double]

        public init(base: Vercel.Flag.Environments.Rules.Outcome.Split.Base, defaultVariantId: String, weights: [String: Double]) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.weights = weights
            self.type = .split
        }

        private init(base: Vercel.Flag.Environments.Rules.Outcome.Split.Base, defaultVariantId: String, type: Vercel.Flag.Environments.Rules.Outcome.Split.TypeValue, weights: [String: Double]) {
            self.base = base
            self.defaultVariantId = defaultVariantId
            self.type = type
            self.weights = weights
        }
    }
}

extension Vercel.Flag.Environments.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rollout: Hashable, Sendable, JSON.Coded {
        public var base: Vercel.Flag.Environments.Rules.Outcome.Rollout.Base
        @Named("defaultVariantId")
        public var defaultVariantId: String
        @Named("rollFromVariantId")
        public var rollFromVariantId: String
        @Named("rollToVariantId")
        public var rollToVariantId: String
        public var slots: [Vercel.Flag.Environments.Rules.Outcome.Rollout.Slots]
        @Named("startTimestamp")
        public var startTimestamp: Double
        public let type: Vercel.Flag.Environments.Rules.Outcome.Rollout.TypeValue
        @Named("finalPromille")
        public var finalPromille: Double?

        public init(
            base: Vercel.Flag.Environments.Rules.Outcome.Rollout.Base,
            defaultVariantId: String,
            rollFromVariantId: String,
            rollToVariantId: String,
            slots: [Vercel.Flag.Environments.Rules.Outcome.Rollout.Slots],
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
            base: Vercel.Flag.Environments.Rules.Outcome.Rollout.Base,
            defaultVariantId: String,
            rollFromVariantId: String,
            rollToVariantId: String,
            slots: [Vercel.Flag.Environments.Rules.Outcome.Rollout.Slots],
            startTimestamp: Double,
            type: Vercel.Flag.Environments.Rules.Outcome.Rollout.TypeValue,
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

extension Vercel.Flag.Environments.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var cmp: String
        public var lhs: Vercel.Flag.Environments.Rules.Conditions.Lhs
        @Named("cmpOptions")
        public var cmpOptions: Vercel.Flag.Environments.Rules.Conditions.CmpOptions?
        public var rhs: Vercel.Flag.Environments.Rules.Conditions.Rhs?

        public init(
            cmp: String,
            lhs: Vercel.Flag.Environments.Rules.Conditions.Lhs,
            cmpOptions: Vercel.Flag.Environments.Rules.Conditions.CmpOptions? = nil,
            rhs: Vercel.Flag.Environments.Rules.Conditions.Rhs? = nil
        ) {
            self.cmp = cmp
            self.lhs = lhs
            self.cmpOptions = cmpOptions
            self.rhs = rhs
        }
    }
}

extension Vercel.Flag.Environments.Rules {
    public enum Outcome: Hashable, Sendable, JSON.Coded {
        indirect case variant(Vercel.Flag.Environments.Rules.Outcome.Variant)
        indirect case split(Vercel.Flag.Environments.Rules.Outcome.Split)
        indirect case rollout(Vercel.Flag.Environments.Rules.Outcome.Rollout)
        case other(JSON)
    }
}

extension Vercel.Flag.Environments {
    public enum Fallthrough: Hashable, Sendable, JSON.Coded {
        indirect case variant(Vercel.Flag.Environments.Fallthrough.Variant)
        indirect case split(Vercel.Flag.Environments.Fallthrough.Split)
        indirect case rollout(Vercel.Flag.Environments.Fallthrough.Rollout)
        case other(JSON)
    }
}

extension Vercel.Flag.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PausedOutcome: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Flag.Environments.PausedOutcome.TypeValue
        @Named("variantId")
        public var variantId: String

        public init(variantId: String) {
            self.variantId = variantId
            self.type = .variant
        }

        private init(type: Vercel.Flag.Environments.PausedOutcome.TypeValue, variantId: String) {
            self.type = type
            self.variantId = variantId
        }
    }
}

extension Vercel.Flag.Environments {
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

extension Vercel.Flag.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var conditions: [Vercel.Flag.Environments.Rules.Conditions]
        public var id: String
        public var outcome: Vercel.Flag.Environments.Rules.Outcome

        public init(conditions: [Vercel.Flag.Environments.Rules.Conditions], id: String, outcome: Vercel.Flag.Environments.Rules.Outcome) {
            self.conditions = conditions
            self.id = id
            self.outcome = outcome
        }
    }
}

extension Vercel.Flag.Environments {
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

extension Vercel.Flag.Kind {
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

extension Vercel.Flag.State {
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

extension Vercel.Flag.TypeName {
    public var description: String { rawValue }
}

extension Vercel.Flag.Variants.Value {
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

extension Vercel.Flag.Variants {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case object(JSON)
        indirect case list([JSON])
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Vercel.Flag.Metadata {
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

extension Vercel.Flag {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Environments: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var `fallthrough`: Vercel.Flag.Environments.Fallthrough
        @Named("pausedOutcome")
        public var pausedOutcome: Vercel.Flag.Environments.PausedOutcome
        public var rules: [Vercel.Flag.Environments.Rules]
        public var reuse: Vercel.Flag.Environments.Reuse?
        public var revision: Double?
        public var targets: [String: [String: [String: [Vercel.Flag.Environments.Targets]]]]?

        public init(
            active: Bool,
            fallthrough: Vercel.Flag.Environments.Fallthrough,
            pausedOutcome: Vercel.Flag.Environments.PausedOutcome,
            rules: [Vercel.Flag.Environments.Rules],
            reuse: Vercel.Flag.Environments.Reuse? = nil,
            revision: Double? = nil,
            targets: [String: [String: [String: [Vercel.Flag.Environments.Targets]]]]? = nil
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

extension Vercel.Flag {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case json
        case number
        case string
        case other(String)
    }
}

extension Vercel.Flag {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}

extension Vercel.Flag {
    public enum TypeName: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flag
    }
}

extension Vercel.Flag {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variants: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var description: String?
        public var label: String?
        public var value: Vercel.Flag.Variants.Value?

        public init(id: String, description: String? = nil, label: String? = nil, value: Vercel.Flag.Variants.Value? = nil) {
            self.id = id
            self.description = description
            self.label = label
            self.value = value
        }
    }
}

extension Vercel.Flag {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var creator: Vercel.Flag.Metadata.Creator?

        public init(creator: Vercel.Flag.Metadata.Creator? = nil) {
            self.creator = creator
        }
    }
}
