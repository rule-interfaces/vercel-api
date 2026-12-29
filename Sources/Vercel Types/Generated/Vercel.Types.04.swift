import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3
public import Vercel_Types_4

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Flag: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public var environments: [String: Vercel.Environments]
        public var id: String
        public var kind: Vercel.Flag.Kind
        @Named("ownerId")
        public var ownerId: String
        @Named("projectId")
        public var projectId: String
        public var revision: Double
        public var seed: Double
        public var slug: String
        public var state: Vercel.Flag.State
        @Named("typeName")
        public let typeName: Vercel.Flag.TypeName
        @Named("updatedAt")
        public var updatedAt: Double
        public var variants: [Vercel.Variants]
        public var description: String?
        @Named("maintainerIds")
        public var maintainerIds: [String]?
        public var permanent: Bool?
        @Named("seenInProduction")
        public var seenInProduction: Bool?
        public var tags: [String]?
        @Named("updatedBy")
        public var updatedBy: String?
        public var metadata: Vercel.Metadata?

        public init(
            createdAt: Double,
            createdBy: String,
            environments: [String: Vercel.Environments],
            id: String,
            kind: Vercel.Flag.Kind,
            ownerId: String,
            projectId: String,
            revision: Double,
            seed: Double,
            slug: String,
            state: Vercel.Flag.State,
            updatedAt: Double,
            variants: [Vercel.Variants],
            description: String? = nil,
            maintainerIds: [String]? = nil,
            permanent: Bool? = nil,
            seenInProduction: Bool? = nil,
            tags: [String]? = nil,
            updatedBy: String? = nil,
            metadata: Vercel.Metadata? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.environments = environments
            self.id = id
            self.kind = kind
            self.ownerId = ownerId
            self.projectId = projectId
            self.revision = revision
            self.seed = seed
            self.slug = slug
            self.state = state
            self.updatedAt = updatedAt
            self.variants = variants
            self.description = description
            self.maintainerIds = maintainerIds
            self.permanent = permanent
            self.seenInProduction = seenInProduction
            self.tags = tags
            self.updatedBy = updatedBy
            self.metadata = metadata
            self.typeName = .flag
        }

        private init(
            createdAt: Double,
            createdBy: String,
            environments: [String: Vercel.Environments],
            id: String,
            kind: Vercel.Flag.Kind,
            ownerId: String,
            projectId: String,
            revision: Double,
            seed: Double,
            slug: String,
            state: Vercel.Flag.State,
            typeName: Vercel.Flag.TypeName,
            updatedAt: Double,
            variants: [Vercel.Variants],
            description: String?,
            maintainerIds: [String]?,
            permanent: Bool?,
            seenInProduction: Bool?,
            tags: [String]?,
            updatedBy: String?,
            metadata: Vercel.Metadata?
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.environments = environments
            self.id = id
            self.kind = kind
            self.ownerId = ownerId
            self.projectId = projectId
            self.revision = revision
            self.seed = seed
            self.slug = slug
            self.state = state
            self.typeName = typeName
            self.updatedAt = updatedAt
            self.variants = variants
            self.description = description
            self.maintainerIds = maintainerIds
            self.permanent = permanent
            self.seenInProduction = seenInProduction
            self.tags = tags
            self.updatedBy = updatedBy
            self.metadata = metadata
        }
    }
}

extension Vercel.Flag.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "boolean": .boolean
            case "json": .json
            case "number": .number
            case "string": .string
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .boolean: "boolean"
        case .json: "json"
        case .number: "number"
        case .string: "string"
        case .other(let value): value
        }
    }
}

extension Vercel.Flag.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension Vercel.Flag.TypeName {
    public var description: String { rawValue }
}

extension Vercel.Flag {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case json
        case number
        case string
        case other(String)
    }
}

extension Vercel.Flag {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}

extension Vercel.Flag {
    public enum TypeName: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flag
    }
}
