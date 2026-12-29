public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(Vercel.UiDisabled.Choice)
        case other(JSON)
    }
}

extension Vercel.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Vercel.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) { return .object(try Vercel.UiDisabled.Object.coder.parse(json: json)) }
                if json.isString && [.string("create"), .string("update")].contains(json) { return .choice(try Vercel.UiDisabled.Choice.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.UiDisabled.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try Vercel.UiDisabled.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension Vercel.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}
