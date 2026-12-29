import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake)
    public struct DismissedToasts: Hashable, Sendable, JSON.Coded {
        public var action: Vercel.DismissedToasts.Action
        @Named("dismissedAt")
        public var dismissedAt: Double
        public var key: String
        public var value: Vercel.DismissedToasts.Value?

        public init(action: Vercel.DismissedToasts.Action, dismissedAt: Double, key: String, value: Vercel.DismissedToasts.Value? = nil) {
            self.action = action
            self.dismissedAt = dismissedAt
            self.key = key
            self.value = value
        }
    }
}

extension Vercel.DismissedToasts.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accept": .accept
            case "cancel": .cancel
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accept: "accept"
        case .cancel: "cancel"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension Vercel.DismissedToasts.Value.Object.CurrentValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.DismissedToasts.Value.Object.PreviousValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.DismissedToasts.Value.Object {
    public enum CurrentValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Vercel.DismissedToasts.Value.Object {
    public enum PreviousValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Vercel.DismissedToasts.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["currentValue", "previousValue"]) { return .object(try Vercel.DismissedToasts.Value.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .object(let value): try Vercel.DismissedToasts.Value.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.DismissedToasts.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("currentValue")
        public var currentValue: Vercel.DismissedToasts.Value.Object.CurrentValue
        @Named("previousValue")
        public var previousValue: Vercel.DismissedToasts.Value.Object.PreviousValue

        public init(currentValue: Vercel.DismissedToasts.Value.Object.CurrentValue, previousValue: Vercel.DismissedToasts.Value.Object.PreviousValue) {
            self.currentValue = currentValue
            self.previousValue = previousValue
        }
    }
}

extension Vercel.DismissedToasts {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accept
        case cancel
        case delete
        case other(String)
    }
}

extension Vercel.DismissedToasts {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case object(Vercel.DismissedToasts.Value.Object)
        indirect case flag(Bool)
        case other(JSON)
    }
}
