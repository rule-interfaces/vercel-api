public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum ProviderTimeouts: Hashable, Sendable, JSON.Coded {
        indirect case `default`(String)
        indirect case object(Vercel.ProviderTimeouts.Object)
        case other(JSON)
    }
}

extension Vercel.ProviderTimeouts {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("@default")].contains(json) { return .`default`(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try Vercel.ProviderTimeouts.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try String.coder.json(value)
                case .object(let value): try Vercel.ProviderTimeouts.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.ProviderTimeouts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var byok: [String: Int64]?

        public init(byok: [String: Int64]? = nil) {
            self.byok = byok
        }
    }
}
