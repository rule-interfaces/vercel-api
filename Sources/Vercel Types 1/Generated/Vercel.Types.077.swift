import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    public enum KeepLastSnapshots2: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(Vercel.KeepLastSnapshots2.Object)
        case other(JSON)
    }
}

extension Vercel.KeepLastSnapshots2 {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["count"]) { return .object(try Vercel.KeepLastSnapshots2.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try Vercel.KeepLastSnapshots2.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.KeepLastSnapshots2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var expiration: Int64?
        @Named("deleteEvicted")
        public var deleteEvicted: Bool?

        public init(count: Int64, expiration: Int64? = nil, deleteEvicted: Bool? = nil) {
            self.count = count
            self.expiration = expiration
            self.deleteEvicted = deleteEvicted
        }
    }
}
