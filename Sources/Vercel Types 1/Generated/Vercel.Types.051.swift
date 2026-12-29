public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Development: Hashable, Sendable, JSON.Coded {
        public var fallback: String
        public var local: Vercel.Development.Local?
        public var task: String?

        public init(fallback: String, local: Vercel.Development.Local? = nil, task: String? = nil) {
            self.fallback = fallback
            self.local = local
            self.task = task
        }
    }
}

extension Vercel.Development.Local {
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

extension Vercel.Development {
    public enum Local: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}
