public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    public enum UiOptions2: Hashable, Sendable, JSON.Coded {
        indirect case label(Vercel.UiOptions2.Label)
        indirect case text(String)
        indirect case object(Vercel.UiOptions2.Object)
        case other(JSON)
    }
}

extension Vercel.UiOptions2 {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["label", "value"]) { return .label(try Vercel.UiOptions2.Label.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["value"]) { return .object(try Vercel.UiOptions2.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .label(let value): try Vercel.UiOptions2.Label.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .object(let value): try Vercel.UiOptions2.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.UiOptions2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Label: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String
        public var description: String?
        public var disabled: Vercel.UiDisabled?
        public var hidden: Vercel.UiDisabled?

        public init(label: String, value: String, description: String? = nil, disabled: Vercel.UiDisabled? = nil, hidden: Vercel.UiDisabled? = nil) {
            self.label = label
            self.value = value
            self.description = description
            self.disabled = disabled
            self.hidden = hidden
        }
    }
}

extension Vercel.UiOptions2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var description: String?
        public var disabled: Vercel.UiDisabled?
        public var hidden: Vercel.UiDisabled?

        public init(value: String, description: String? = nil, disabled: Vercel.UiDisabled? = nil, hidden: Vercel.UiDisabled? = nil) {
            self.value = value
            self.description = description
            self.disabled = disabled
            self.hidden = hidden
        }
    }
}
