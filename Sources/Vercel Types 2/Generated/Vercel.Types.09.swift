import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segment: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var data: Vercel.Segment.Data
        public var hint: String
        public var id: String
        public var label: String
        @Named("projectId")
        public var projectId: String
        public var slug: String
        @Named("typeName")
        public let typeName: Vercel.Segment.TypeName
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("createdBy")
        public var createdBy: String?
        public var description: String?
        @Named("usedByFlags")
        public var usedByFlags: [String]?
        @Named("usedBySegments")
        public var usedBySegments: [String]?
        public var metadata: Vercel.Segment.Metadata?

        public init(
            createdAt: Double,
            data: Vercel.Segment.Data,
            hint: String,
            id: String,
            label: String,
            projectId: String,
            slug: String,
            updatedAt: Double,
            createdBy: String? = nil,
            description: String? = nil,
            usedByFlags: [String]? = nil,
            usedBySegments: [String]? = nil,
            metadata: Vercel.Segment.Metadata? = nil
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
            self.metadata = metadata
            self.typeName = .segment
        }

        private init(
            createdAt: Double,
            data: Vercel.Segment.Data,
            hint: String,
            id: String,
            label: String,
            projectId: String,
            slug: String,
            typeName: Vercel.Segment.TypeName,
            updatedAt: Double,
            createdBy: String?,
            description: String?,
            usedByFlags: [String]?,
            usedBySegments: [String]?,
            metadata: Vercel.Segment.Metadata?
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
            self.metadata = metadata
        }
    }
}

extension Vercel.Segment.Data.Rules.Conditions.Lhs.Segment.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Segment.Data.Rules.Conditions.Lhs.Segment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case segment
    }
}

extension Vercel.Segment.Data.Rules.Conditions.Lhs.Entity.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Segment.Data.Rules.Conditions.Lhs.Entity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension Vercel.Segment.Data.Rules.Conditions.Lhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("entity") { return .entity(try Vercel.Segment.Data.Rules.Conditions.Lhs.Entity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("segment") { return .segment(try Vercel.Segment.Data.Rules.Conditions.Lhs.Segment.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .segment(let value): try Vercel.Segment.Data.Rules.Conditions.Lhs.Segment.coder.json(value)
                case .entity(let value): try Vercel.Segment.Data.Rules.Conditions.Lhs.Entity.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Segment.Data.Rules.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segment: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Segment.Data.Rules.Conditions.Lhs.Segment.TypeValue

        public init() {
            self.type = .segment
        }

        private init(type: Vercel.Segment.Data.Rules.Conditions.Lhs.Segment.TypeValue) {
            self.type = type
        }
    }
}

extension Vercel.Segment.Data.Rules.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entity: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: Vercel.Segment.Data.Rules.Conditions.Lhs.Entity.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: Vercel.Segment.Data.Rules.Conditions.Lhs.Entity.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension Vercel.Segment.Data.Rules.Conditions.Rhs.Items.ItemsValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .object(try Vercel.Segment.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["value"]) { return .object2(try Vercel.Segment.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.Segment.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object.coder.json(value)
                case .object2(let value): try Vercel.Segment.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Segment.Data.Rules.Conditions.Rhs.Items.ItemsValue {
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

extension Vercel.Segment.Data.Rules.Conditions.Rhs.Items.ItemsValue {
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

extension Vercel.Segment.Data.Rules.Conditions.Rhs.Items.TypeValue {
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

extension Vercel.Segment.Data.Rules.Conditions.Rhs.Items {
    public enum ItemsValue: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.Segment.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object)
        indirect case object2(Vercel.Segment.Data.Rules.Conditions.Rhs.Items.ItemsValue.Object2)
        case other(JSON)
    }
}

extension Vercel.Segment.Data.Rules.Conditions.Rhs.Items {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case list
        case listInline
        case other(String)
    }
}

extension Vercel.Segment.Data.Rules.Conditions.Rhs.Regex.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Segment.Data.Rules.Conditions.Rhs.Regex {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case regex
    }
}

extension Vercel.Segment.Data.Rules.Conditions.Rhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("regex") { return .regex(try Vercel.Segment.Data.Rules.Conditions.Rhs.Regex.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["items", "type"]) { return .items(try Vercel.Segment.Data.Rules.Conditions.Rhs.Items.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .items(let value): try Vercel.Segment.Data.Rules.Conditions.Rhs.Items.coder.json(value)
                case .regex(let value): try Vercel.Segment.Data.Rules.Conditions.Rhs.Regex.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Segment.Data.Rules.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var items: [Vercel.Segment.Data.Rules.Conditions.Rhs.Items.ItemsValue]
        public var type: Vercel.Segment.Data.Rules.Conditions.Rhs.Items.TypeValue

        public init(items: [Vercel.Segment.Data.Rules.Conditions.Rhs.Items.ItemsValue], type: Vercel.Segment.Data.Rules.Conditions.Rhs.Items.TypeValue) {
            self.items = items
            self.type = type
        }
    }
}

extension Vercel.Segment.Data.Rules.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Regex: Hashable, Sendable, JSON.Coded {
        public var flags: String
        public var pattern: String
        public let type: Vercel.Segment.Data.Rules.Conditions.Rhs.Regex.TypeValue

        public init(flags: String, pattern: String) {
            self.flags = flags
            self.pattern = pattern
            self.type = .regex
        }

        private init(flags: String, pattern: String, type: Vercel.Segment.Data.Rules.Conditions.Rhs.Regex.TypeValue) {
            self.flags = flags
            self.pattern = pattern
            self.type = type
        }
    }
}

extension Vercel.Segment.Data.Rules.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CmpOptions: Hashable, Sendable, JSON.Coded {
        @Named("ignoreCase")
        public var ignoreCase: Bool?

        public init(ignoreCase: Bool? = nil) {
            self.ignoreCase = ignoreCase
        }
    }
}

extension Vercel.Segment.Data.Rules.Conditions {
    public enum Lhs: Hashable, Sendable, JSON.Coded {
        indirect case segment(Vercel.Segment.Data.Rules.Conditions.Lhs.Segment)
        indirect case entity(Vercel.Segment.Data.Rules.Conditions.Lhs.Entity)
        case other(JSON)
    }
}

extension Vercel.Segment.Data.Rules.Conditions {
    public enum Rhs: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case items(Vercel.Segment.Data.Rules.Conditions.Rhs.Items)
        indirect case regex(Vercel.Segment.Data.Rules.Conditions.Rhs.Regex)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Vercel.Segment.Data.Rules.Outcome.All.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Segment.Data.Rules.Outcome.All {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case all
    }
}

extension Vercel.Segment.Data.Rules.Outcome.Split.Base.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Segment.Data.Rules.Outcome.Split.Base {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension Vercel.Segment.Data.Rules.Outcome.Split.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Segment.Data.Rules.Outcome.Split {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: Vercel.Segment.Data.Rules.Outcome.Split.Base.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: Vercel.Segment.Data.Rules.Outcome.Split.Base.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension Vercel.Segment.Data.Rules.Outcome.Split {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case split
    }
}

extension Vercel.Segment.Data.Rules.Outcome {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("split") { return .split(try Vercel.Segment.Data.Rules.Outcome.Split.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("all") { return .all(try Vercel.Segment.Data.Rules.Outcome.All.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .all(let value): try Vercel.Segment.Data.Rules.Outcome.All.coder.json(value)
                case .split(let value): try Vercel.Segment.Data.Rules.Outcome.Split.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Segment.Data.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct All: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Segment.Data.Rules.Outcome.All.TypeValue

        public init() {
            self.type = .all
        }

        private init(type: Vercel.Segment.Data.Rules.Outcome.All.TypeValue) {
            self.type = type
        }
    }
}

extension Vercel.Segment.Data.Rules.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Split: Hashable, Sendable, JSON.Coded {
        public var base: Vercel.Segment.Data.Rules.Outcome.Split.Base
        @Named("passPromille")
        public var passPromille: Double
        public let type: Vercel.Segment.Data.Rules.Outcome.Split.TypeValue

        public init(base: Vercel.Segment.Data.Rules.Outcome.Split.Base, passPromille: Double) {
            self.base = base
            self.passPromille = passPromille
            self.type = .split
        }

        private init(base: Vercel.Segment.Data.Rules.Outcome.Split.Base, passPromille: Double, type: Vercel.Segment.Data.Rules.Outcome.Split.TypeValue) {
            self.base = base
            self.passPromille = passPromille
            self.type = type
        }
    }
}

extension Vercel.Segment.Data.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var cmp: String
        public var lhs: Vercel.Segment.Data.Rules.Conditions.Lhs
        @Named("cmpOptions")
        public var cmpOptions: Vercel.Segment.Data.Rules.Conditions.CmpOptions?
        public var rhs: Vercel.Segment.Data.Rules.Conditions.Rhs?

        public init(
            cmp: String,
            lhs: Vercel.Segment.Data.Rules.Conditions.Lhs,
            cmpOptions: Vercel.Segment.Data.Rules.Conditions.CmpOptions? = nil,
            rhs: Vercel.Segment.Data.Rules.Conditions.Rhs? = nil
        ) {
            self.cmp = cmp
            self.lhs = lhs
            self.cmpOptions = cmpOptions
            self.rhs = rhs
        }
    }
}

extension Vercel.Segment.Data.Rules {
    public enum Outcome: Hashable, Sendable, JSON.Coded {
        indirect case all(Vercel.Segment.Data.Rules.Outcome.All)
        indirect case split(Vercel.Segment.Data.Rules.Outcome.Split)
        case other(JSON)
    }
}

extension Vercel.Segment.Data {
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

extension Vercel.Segment.Data {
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

extension Vercel.Segment.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var conditions: [Vercel.Segment.Data.Rules.Conditions]
        public var id: String
        public var outcome: Vercel.Segment.Data.Rules.Outcome

        public init(conditions: [Vercel.Segment.Data.Rules.Conditions], id: String, outcome: Vercel.Segment.Data.Rules.Outcome) {
            self.conditions = conditions
            self.id = id
            self.outcome = outcome
        }
    }
}

extension Vercel.Segment.TypeName {
    public var description: String { rawValue }
}

extension Vercel.Segment.Metadata {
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

extension Vercel.Segment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var exclude: [String: [String: [Vercel.Segment.Data.Exclude]]]?
        public var include: [String: [String: [Vercel.Segment.Data.Include]]]?
        public var rules: [Vercel.Segment.Data.Rules]?

        public init(exclude: [String: [String: [Vercel.Segment.Data.Exclude]]]? = nil, include: [String: [String: [Vercel.Segment.Data.Include]]]? = nil, rules: [Vercel.Segment.Data.Rules]? = nil) {
            self.exclude = exclude
            self.include = include
            self.rules = rules
        }
    }
}

extension Vercel.Segment {
    public enum TypeName: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case segment
    }
}

extension Vercel.Segment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var creator: Vercel.Segment.Metadata.Creator?

        public init(creator: Vercel.Segment.Metadata.Creator? = nil) {
            self.creator = creator
        }
    }
}
