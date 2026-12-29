public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Transforms: Hashable, Sendable, JSON.Coded {
        indirect case target(Vercel.Transforms.Target)
        indirect case set(Vercel.Transforms.Set)
        case other(JSON)
    }
}

extension Vercel.Transforms.Target.Args {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Transforms.Target.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "append": .append
            case "delete": .delete
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .append: "append"
        case .delete: "delete"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension Vercel.Transforms.Target.TargetValue.Key.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Transforms.Target.TargetValue.Key.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Vercel.Transforms.Target.TargetValue.Key {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try Vercel.Transforms.Target.TargetValue.Key.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try Vercel.Transforms.Target.TargetValue.Key.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Transforms.Target.TargetValue.Key {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: Vercel.Transforms.Target.TargetValue.Key.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var suf: String?

        public init(
            eq: Vercel.Transforms.Target.TargetValue.Key.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.suf = suf
        }
    }
}

extension Vercel.Transforms.Target.TargetValue {
    public enum Key: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(Vercel.Transforms.Target.TargetValue.Key.Object)
        case other(JSON)
    }
}

extension Vercel.Transforms.Target.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "request.headers": .requestHeaders
            case "request.query": .requestQuery
            case "response.headers": .responseHeaders
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requestHeaders: "request.headers"
        case .requestQuery: "request.query"
        case .responseHeaders: "response.headers"
        case .other(let value): value
        }
    }
}

extension Vercel.Transforms.Target {
    public enum Args: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Vercel.Transforms.Target {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case append
        case delete
        case set
        case other(String)
    }
}

extension Vercel.Transforms.Target {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetValue: Hashable, Sendable, JSON.Coded {
        public var key: Vercel.Transforms.Target.TargetValue.Key

        public init(key: Vercel.Transforms.Target.TargetValue.Key) {
            self.key = key
        }
    }
}

extension Vercel.Transforms.Target {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requestHeaders
        case requestQuery
        case responseHeaders
        case other(String)
    }
}

extension Vercel.Transforms.Set.Op {
    public var description: String { rawValue }
}

extension Vercel.Transforms.Set.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Transforms.Set {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case set
    }
}

extension Vercel.Transforms.Set {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requestPath = "request.path"
    }
}

extension Vercel.Transforms {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["op"] == .string("set") && json["type"] == .string("request.path") { return .set(try Vercel.Transforms.Set.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["op", "target", "type"]) { return .target(try Vercel.Transforms.Target.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .target(let value): try Vercel.Transforms.Target.coder.json(value)
                case .set(let value): try Vercel.Transforms.Set.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Transforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var op: Vercel.Transforms.Target.Op
        public var target: Vercel.Transforms.Target.TargetValue
        public var type: Vercel.Transforms.Target.TypeValue
        public var args: Vercel.Transforms.Target.Args?
        public var env: [String]?

        public init(
            op: Vercel.Transforms.Target.Op,
            target: Vercel.Transforms.Target.TargetValue,
            type: Vercel.Transforms.Target.TypeValue,
            args: Vercel.Transforms.Target.Args? = nil,
            env: [String]? = nil
        ) {
            self.op = op
            self.target = target
            self.type = type
            self.args = args
            self.env = env
        }
    }
}

extension Vercel.Transforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var args: String
        public let op: Vercel.Transforms.Set.Op
        public let type: Vercel.Transforms.Set.TypeValue
        public var env: [String]?
        public var fallback: Bool?

        public init(args: String, env: [String]? = nil, fallback: Bool? = nil) {
            self.args = args
            self.env = env
            self.fallback = fallback
            self.op = .set
            self.type = .requestPath
        }

        private init(args: String, op: Vercel.Transforms.Set.Op, type: Vercel.Transforms.Set.TypeValue, env: [String]?, fallback: Bool?) {
            self.args = args
            self.op = op
            self.type = type
            self.env = env
            self.fallback = fallback
        }
    }
}
