public import JSON

extension Vercel {
    public enum GlobalConfigItemValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case object([String: Vercel.GlobalConfigItemValue?])
        indirect case list([Vercel.GlobalConfigItemValue?])
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Vercel.GlobalConfigItemValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(JSON.Optional(Vercel.GlobalConfigItemValue.coder)).parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.Optional(Vercel.GlobalConfigItemValue.coder)).parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .object(let value): try JSON.Dictionary(JSON.Optional(Vercel.GlobalConfigItemValue.coder)).json(value)
                case .list(let value): try JSON.Array(JSON.Optional(Vercel.GlobalConfigItemValue.coder)).json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
