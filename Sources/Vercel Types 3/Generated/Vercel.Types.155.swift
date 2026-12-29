public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(Vercel.Value.Object)
        case other(JSON)
    }
}

extension Vercel.Value.Object.Eq {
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

extension Vercel.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Vercel.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try Vercel.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try Vercel.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: Vercel.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: Vercel.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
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
            self.re = re
            self.suf = suf
        }
    }
}
