public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(Vercel.UiDescription.Object)
        case other(JSON)
    }
}

extension Vercel.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) { return .object(try Vercel.UiDescription.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try Vercel.UiDescription.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}
