public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Store: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Vercel.Store.TypeValue
        public var name: String?

        public init(id: String, type: Vercel.Store.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension Vercel.Store.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "blob": .blob
            case "edge-config": .edgeConfig
            case "integration": .integration
            case "postgres": .postgres
            case "redis": .redis
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blob: "blob"
        case .edgeConfig: "edge-config"
        case .integration: "integration"
        case .postgres: "postgres"
        case .redis: "redis"
        case .other(let value): value
        }
    }
}

extension Vercel.Store {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blob
        case edgeConfig
        case integration
        case postgres
        case redis
        case other(String)
    }
}
