import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum SecretRotation: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.SecretRotation.Object)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Vercel.SecretRotation {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["maxDelayHours"]) { return .object(try Vercel.SecretRotation.Object.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.SecretRotation.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.SecretRotation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("maxDelayHours")
        public var maxDelayHours: Double
        @Named("customRotationWarning")
        public var customRotationWarning: String?

        public init(maxDelayHours: Double, customRotationWarning: String? = nil) {
            self.maxDelayHours = maxDelayHours
            self.customRotationWarning = customRotationWarning
        }
    }
}
