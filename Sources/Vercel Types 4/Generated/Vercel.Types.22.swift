import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value8: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [Vercel.ConditionGroup2]
        public var description: String?
        public var action: Vercel.Action4?
        public var valid: Bool?
        @Named("validationErrors")
        public var validationErrors: Vercel.Value8.ValidationErrors?

        public init(
            name: String,
            active: Bool,
            conditionGroup: [Vercel.ConditionGroup2],
            description: String? = nil,
            action: Vercel.Action4? = nil,
            valid: Bool? = nil,
            validationErrors: Vercel.Value8.ValidationErrors? = nil
        ) {
            self.name = name
            self.active = active
            self.conditionGroup = conditionGroup
            self.description = description
            self.action = action
            self.valid = valid
            self.validationErrors = validationErrors
        }
    }
}

extension Vercel.Value8.ValidationErrors {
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

extension Vercel.Value8 {
    public enum ValidationErrors: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}
