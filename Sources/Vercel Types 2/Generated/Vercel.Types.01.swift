import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerimeterVersion: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        public var name: String
        public var operation: Vercel.PerimeterVersion.Operation
        public var version: Double
        @Named("createdBy")
        public var createdBy: Vercel.PerimeterVersion.CreatedBy?
        public var description: String?
        @Named("sourceVersion")
        public var sourceVersion: Double?

        public init(
            createdAt: String,
            name: String,
            operation: Vercel.PerimeterVersion.Operation,
            version: Double,
            createdBy: Vercel.PerimeterVersion.CreatedBy? = nil,
            description: String? = nil,
            sourceVersion: Double? = nil
        ) {
            self.createdAt = createdAt
            self.name = name
            self.operation = operation
            self.version = version
            self.createdBy = createdBy
            self.description = description
            self.sourceVersion = sourceVersion
        }
    }
}

extension Vercel.PerimeterVersion.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "put": .put
            case "rename": .rename
            case "rollback": .rollback
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .put: "put"
        case .rename: "rename"
        case .rollback: "rollback"
        case .other(let value): value
        }
    }
}

extension Vercel.PerimeterVersion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension Vercel.PerimeterVersion {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case put
        case rename
        case rollback
        case other(String)
    }
}
