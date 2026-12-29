public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Secret: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integrationSecret(Vercel.Secret.IntegrationSecret)
        case other(JSON)
    }
}

extension Vercel.Secret.IntegrationSecret.Kind {
    public var description: String { rawValue }
}

extension Vercel.Secret.IntegrationSecret {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationSecret = "INTEGRATION_SECRET"
    }
}

extension Vercel.Secret {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("INTEGRATION_SECRET") { return .integrationSecret(try Vercel.Secret.IntegrationSecret.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integrationSecret(let value): try Vercel.Secret.IntegrationSecret.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Secret {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationSecret: Hashable, Sendable, JSON.Coded {
        public let kind: Vercel.Secret.IntegrationSecret.Kind

        public init() {
            self.kind = .integrationSecret
        }

        private init(kind: Vercel.Secret.IntegrationSecret.Kind) {
            self.kind = kind
        }
    }
}
