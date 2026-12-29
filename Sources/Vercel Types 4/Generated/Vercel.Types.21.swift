import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value5: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [Vercel.ConditionGroup2]
        public var action: Vercel.Action5
        public var description: String?
        public var valid: Bool?
        @Named("validationErrors")
        public var validationErrors: Vercel.Value5.ValidationErrors?

        public init(
            name: String,
            active: Bool,
            conditionGroup: [Vercel.ConditionGroup2],
            action: Vercel.Action5,
            description: String? = nil,
            valid: Bool? = nil,
            validationErrors: Vercel.Value5.ValidationErrors? = nil
        ) {
            self.name = name
            self.active = active
            self.conditionGroup = conditionGroup
            self.action = action
            self.description = description
            self.valid = valid
            self.validationErrors = validationErrors
        }
    }
}

extension Vercel.Value5.ValidationErrors {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [].contains(json) { return .empty(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .empty(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Value5 {
    public enum ValidationErrors: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}
