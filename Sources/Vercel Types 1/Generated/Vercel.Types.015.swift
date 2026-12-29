import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagsSdkKeyWithSecrets: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public var environment: String
        @Named("hashKey")
        public var hashKey: String
        @Named("partialKeyValue")
        public var partialKeyValue: String
        @Named("projectId")
        public var projectId: String
        public var type: Vercel.FlagsSdkKeyWithSecrets.TypeValue
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("keyValue")
        public var keyValue: String
        @Named("deletedAt")
        public var deletedAt: Double?
        public var label: String?
        @Named("tokenValue")
        public var tokenValue: String?

        public init(
            createdAt: Double,
            createdBy: String,
            environment: String,
            hashKey: String,
            partialKeyValue: String,
            projectId: String,
            type: Vercel.FlagsSdkKeyWithSecrets.TypeValue,
            updatedAt: Double,
            keyValue: String,
            deletedAt: Double? = nil,
            label: String? = nil,
            tokenValue: String? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.environment = environment
            self.hashKey = hashKey
            self.partialKeyValue = partialKeyValue
            self.projectId = projectId
            self.type = type
            self.updatedAt = updatedAt
            self.keyValue = keyValue
            self.deletedAt = deletedAt
            self.label = label
            self.tokenValue = tokenValue
        }
    }
}

extension Vercel.FlagsSdkKeyWithSecrets.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client": .client
            case "mobile": .mobile
            case "server": .server
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .client: "client"
        case .mobile: "mobile"
        case .server: "server"
        case .other(let value): value
        }
    }
}

extension Vercel.FlagsSdkKeyWithSecrets {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case mobile
        case server
        case other(String)
    }
}
