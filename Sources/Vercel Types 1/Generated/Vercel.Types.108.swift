import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var cmp: String
        public var lhs: Vercel.Conditions.Lhs
        @Named("cmpOptions")
        public var cmpOptions: Vercel.Conditions.CmpOptions?
        public var rhs: Vercel.Conditions.Rhs?

        public init(cmp: String, lhs: Vercel.Conditions.Lhs, cmpOptions: Vercel.Conditions.CmpOptions? = nil, rhs: Vercel.Conditions.Rhs? = nil) {
            self.cmp = cmp
            self.lhs = lhs
            self.cmpOptions = cmpOptions
            self.rhs = rhs
        }
    }
}

extension Vercel.Conditions.Lhs.Segment.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Conditions.Lhs.Segment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case segment
    }
}

extension Vercel.Conditions.Lhs.Entity.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Conditions.Lhs.Entity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}

extension Vercel.Conditions.Lhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("entity") { return .entity(try Vercel.Conditions.Lhs.Entity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("segment") { return .segment(try Vercel.Conditions.Lhs.Segment.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .segment(let value): try Vercel.Conditions.Lhs.Segment.coder.json(value)
                case .entity(let value): try Vercel.Conditions.Lhs.Entity.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segment: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Conditions.Lhs.Segment.TypeValue

        public init() {
            self.type = .segment
        }

        private init(type: Vercel.Conditions.Lhs.Segment.TypeValue) {
            self.type = type
        }
    }
}

extension Vercel.Conditions.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entity: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var kind: String
        public let type: Vercel.Conditions.Lhs.Entity.TypeValue

        public init(attribute: String, kind: String) {
            self.attribute = attribute
            self.kind = kind
            self.type = .entity
        }

        private init(attribute: String, kind: String, type: Vercel.Conditions.Lhs.Entity.TypeValue) {
            self.attribute = attribute
            self.kind = kind
            self.type = type
        }
    }
}

extension Vercel.Conditions.Rhs.Items.ItemsValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .object(try Vercel.Conditions.Rhs.Items.ItemsValue.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["value"]) { return .object2(try Vercel.Conditions.Rhs.Items.ItemsValue.Object2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.Conditions.Rhs.Items.ItemsValue.Object.coder.json(value)
                case .object2(let value): try Vercel.Conditions.Rhs.Items.ItemsValue.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Conditions.Rhs.Items.ItemsValue {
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

extension Vercel.Conditions.Rhs.Items.ItemsValue {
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

extension Vercel.Conditions.Rhs.Items.TypeValue {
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

extension Vercel.Conditions.Rhs.Items {
    public enum ItemsValue: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.Conditions.Rhs.Items.ItemsValue.Object)
        indirect case object2(Vercel.Conditions.Rhs.Items.ItemsValue.Object2)
        case other(JSON)
    }
}

extension Vercel.Conditions.Rhs.Items {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case list
        case listInline
        case other(String)
    }
}

extension Vercel.Conditions.Rhs.Regex.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Conditions.Rhs.Regex {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case regex
    }
}

extension Vercel.Conditions.Rhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("regex") { return .regex(try Vercel.Conditions.Rhs.Regex.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["items", "type"]) { return .items(try Vercel.Conditions.Rhs.Items.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .items(let value): try Vercel.Conditions.Rhs.Items.coder.json(value)
                case .regex(let value): try Vercel.Conditions.Rhs.Regex.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var items: [Vercel.Conditions.Rhs.Items.ItemsValue]
        public var type: Vercel.Conditions.Rhs.Items.TypeValue

        public init(items: [Vercel.Conditions.Rhs.Items.ItemsValue], type: Vercel.Conditions.Rhs.Items.TypeValue) {
            self.items = items
            self.type = type
        }
    }
}

extension Vercel.Conditions.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Regex: Hashable, Sendable, JSON.Coded {
        public var flags: String
        public var pattern: String
        public let type: Vercel.Conditions.Rhs.Regex.TypeValue

        public init(flags: String, pattern: String) {
            self.flags = flags
            self.pattern = pattern
            self.type = .regex
        }

        private init(flags: String, pattern: String, type: Vercel.Conditions.Rhs.Regex.TypeValue) {
            self.flags = flags
            self.pattern = pattern
            self.type = type
        }
    }
}

extension Vercel.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CmpOptions: Hashable, Sendable, JSON.Coded {
        @Named("ignoreCase")
        public var ignoreCase: Bool?

        public init(ignoreCase: Bool? = nil) {
            self.ignoreCase = ignoreCase
        }
    }
}

extension Vercel.Conditions {
    public enum Lhs: Hashable, Sendable, JSON.Coded {
        indirect case segment(Vercel.Conditions.Lhs.Segment)
        indirect case entity(Vercel.Conditions.Lhs.Entity)
        case other(JSON)
    }
}

extension Vercel.Conditions {
    public enum Rhs: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case items(Vercel.Conditions.Rhs.Items)
        indirect case regex(Vercel.Conditions.Rhs.Regex)
        indirect case flag(Bool)
        case other(JSON)
    }
}
