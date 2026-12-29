import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions3: Hashable, Sendable, JSON.Coded {
        public var lhs: Vercel.Conditions3.Lhs
        public var cmp: String
        public var rhs: Vercel.Conditions3.Rhs?
        @Named("cmpOptions")
        public var cmpOptions: Vercel.Conditions3.CmpOptions?

        public init(lhs: Vercel.Conditions3.Lhs, cmp: String, rhs: Vercel.Conditions3.Rhs? = nil, cmpOptions: Vercel.Conditions3.CmpOptions? = nil) {
            self.lhs = lhs
            self.cmp = cmp
            self.rhs = rhs
            self.cmpOptions = cmpOptions
        }
    }
}

extension Vercel.Conditions3.Lhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "kind", "attribute"]) { return .kind(try Vercel.Conditions3.Lhs.Kind.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["type"]) { return .object(try Vercel.Conditions3.Lhs.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.Conditions3.Lhs.Object.coder.json(value)
                case .kind(let value): try Vercel.Conditions3.Lhs.Kind.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Conditions3.Lhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: JSON

        public init(type: JSON) {
            self.type = type
        }
    }
}

extension Vercel.Conditions3.Lhs {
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

extension Vercel.Conditions3.Rhs.Items.TypeValue {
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

extension Vercel.Conditions3.Rhs.Items.ItemsValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .object(try Vercel.Conditions3.Rhs.Items.ItemsValue.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["value"]) { return .object2(try Vercel.Conditions3.Rhs.Items.ItemsValue.Object2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.Conditions3.Rhs.Items.ItemsValue.Object.coder.json(value)
                case .object2(let value): try Vercel.Conditions3.Rhs.Items.ItemsValue.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Conditions3.Rhs.Items.ItemsValue {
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

extension Vercel.Conditions3.Rhs.Items.ItemsValue {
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

extension Vercel.Conditions3.Rhs.Items {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case listInline
        case list
        case other(String)
    }
}

extension Vercel.Conditions3.Rhs.Items {
    public enum ItemsValue: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.Conditions3.Rhs.Items.ItemsValue.Object)
        indirect case object2(Vercel.Conditions3.Rhs.Items.ItemsValue.Object2)
        case other(JSON)
    }
}

extension Vercel.Conditions3.Rhs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "pattern", "flags"]) { return .pattern(try Vercel.Conditions3.Rhs.Pattern.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["type", "items"]) { return .items(try Vercel.Conditions3.Rhs.Items.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .items(let value): try Vercel.Conditions3.Rhs.Items.coder.json(value)
                case .pattern(let value): try Vercel.Conditions3.Rhs.Pattern.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Conditions3.Rhs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var type: Vercel.Conditions3.Rhs.Items.TypeValue
        public var items: [Vercel.Conditions3.Rhs.Items.ItemsValue]

        public init(type: Vercel.Conditions3.Rhs.Items.TypeValue, items: [Vercel.Conditions3.Rhs.Items.ItemsValue]) {
            self.type = type
            self.items = items
        }
    }
}

extension Vercel.Conditions3.Rhs {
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

extension Vercel.Conditions3 {
    public enum Lhs: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.Conditions3.Lhs.Object)
        indirect case kind(Vercel.Conditions3.Lhs.Kind)
        case other(JSON)
    }
}

extension Vercel.Conditions3 {
    public enum Rhs: Hashable, Sendable, JSON.Coded {
        indirect case items(Vercel.Conditions3.Rhs.Items)
        indirect case pattern(Vercel.Conditions3.Rhs.Pattern)
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Vercel.Conditions3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CmpOptions: Hashable, Sendable, JSON.Coded {
        @Named("ignoreCase")
        public var ignoreCase: Bool?

        public init(ignoreCase: Bool? = nil) {
            self.ignoreCase = ignoreCase
        }
    }
}
