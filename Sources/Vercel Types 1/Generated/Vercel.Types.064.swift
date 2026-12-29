import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Definition: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        @Named("invocationAttempt")
        public var invocationAttempt: Double
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        public var kind: Vercel.Definition.Kind
        public var name: String
        public var command: String
        @Named("createdAt")
        public var createdAt: Double

        public init(invocationId: String, invocationAttempt: Double, jobDefinitionId: String, kind: Vercel.Definition.Kind, name: String, command: String, createdAt: Double) {
            self.invocationId = invocationId
            self.invocationAttempt = invocationAttempt
            self.jobDefinitionId = jobDefinitionId
            self.kind = kind
            self.name = name
            self.command = command
            self.createdAt = createdAt
        }
    }
}

extension Vercel.Definition.Kind {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("command")].contains(json) { return .command(try String.coder.parse(json: json)) }
                if json.isString && [.string("turbo")].contains(json) { return .turbo(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .command(let value): try String.coder.json(value)
                case .turbo(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Definition {
    public enum Kind: Hashable, Sendable, JSON.Coded {
        indirect case command(String)
        indirect case turbo(String)
        case other(JSON)
    }
}
