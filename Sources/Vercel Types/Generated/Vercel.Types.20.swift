import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_4

extension Vercel {
    public enum Rules: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.Rules.Object)
        indirect case object2(Vercel.Rules.Object2)
        case other(JSON)
    }
}

extension Vercel.Rules.Object.Valid {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Vercel.Rules.Object {
    public enum Valid: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Vercel.Rules.Object2.Valid {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension Vercel.Rules.Object2 {
    public enum Valid: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension Vercel.Rules {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["valid"] == .bool(false) { return .object2(try Vercel.Rules.Object2.coder.parse(json: json)) }
                if json.isObject && json["valid"] == .bool(true) { return .object(try Vercel.Rules.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.Rules.Object.coder.json(value)
                case .object2(let value): try Vercel.Rules.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var action: Vercel.Action3
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [Vercel.ConditionGroup]
        public var id: String
        public var name: String
        public let valid: Vercel.Rules.Object.Valid
        public var description: String?
        @Named("validationErrors")
        public var validationErrors: JSON?

        public init(action: Vercel.Action3, active: Bool, conditionGroup: [Vercel.ConditionGroup], id: String, name: String, description: String? = nil, validationErrors: JSON? = nil) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.description = description
            self.validationErrors = validationErrors
            self.valid = .`true`
        }

        private init(
            action: Vercel.Action3,
            active: Bool,
            conditionGroup: [Vercel.ConditionGroup],
            id: String,
            name: String,
            valid: Vercel.Rules.Object.Valid,
            description: String?,
            validationErrors: JSON?
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.valid = valid
            self.description = description
            self.validationErrors = validationErrors
        }
    }
}

extension Vercel.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var action: Vercel.Action3
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [Vercel.ConditionGroup]
        public var id: String
        public var name: String
        public let valid: Vercel.Rules.Object2.Valid
        @Named("validationErrors")
        public var validationErrors: [String]
        public var description: String?

        public init(action: Vercel.Action3, active: Bool, conditionGroup: [Vercel.ConditionGroup], id: String, name: String, validationErrors: [String], description: String? = nil) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.validationErrors = validationErrors
            self.description = description
            self.valid = .`false`
        }

        private init(
            action: Vercel.Action3,
            active: Bool,
            conditionGroup: [Vercel.ConditionGroup],
            id: String,
            name: String,
            valid: Vercel.Rules.Object2.Valid,
            validationErrors: [String],
            description: String?
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.valid = valid
            self.validationErrors = validationErrors
            self.description = description
        }
    }
}
