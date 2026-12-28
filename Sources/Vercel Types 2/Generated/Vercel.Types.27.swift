import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketplaceFlag: Hashable, Sendable, JSON.Coded {
        @Named("externalId")
        public var externalId: String
        public var id: String
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        public var origin: String
        @Named("ownerId")
        public var ownerId: String
        @Named("projectId")
        public var projectId: String
        @Named("resourceId")
        public var resourceId: String
        public var slug: String
        public var state: Vercel.MarketplaceFlag.State
        @Named("typeName")
        public let typeName: Vercel.MarketplaceFlag.TypeName
        public var category: Vercel.MarketplaceFlag.Category?
        @Named("createdAt")
        public var createdAt: Double?
        public var description: String?
        public var name: String?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            externalId: String,
            id: String,
            integrationConfigurationId: String,
            origin: String,
            ownerId: String,
            projectId: String,
            resourceId: String,
            slug: String,
            state: Vercel.MarketplaceFlag.State,
            category: Vercel.MarketplaceFlag.Category? = nil,
            createdAt: Double? = nil,
            description: String? = nil,
            name: String? = nil,
            updatedAt: Double? = nil
        ) {
            self.externalId = externalId
            self.id = id
            self.integrationConfigurationId = integrationConfigurationId
            self.origin = origin
            self.ownerId = ownerId
            self.projectId = projectId
            self.resourceId = resourceId
            self.slug = slug
            self.state = state
            self.category = category
            self.createdAt = createdAt
            self.description = description
            self.name = name
            self.updatedAt = updatedAt
            self.typeName = .marketplaceFlag
        }

        private init(
            externalId: String,
            id: String,
            integrationConfigurationId: String,
            origin: String,
            ownerId: String,
            projectId: String,
            resourceId: String,
            slug: String,
            state: Vercel.MarketplaceFlag.State,
            typeName: Vercel.MarketplaceFlag.TypeName,
            category: Vercel.MarketplaceFlag.Category?,
            createdAt: Double?,
            description: String?,
            name: String?,
            updatedAt: Double?
        ) {
            self.externalId = externalId
            self.id = id
            self.integrationConfigurationId = integrationConfigurationId
            self.origin = origin
            self.ownerId = ownerId
            self.projectId = projectId
            self.resourceId = resourceId
            self.slug = slug
            self.state = state
            self.typeName = typeName
            self.category = category
            self.createdAt = createdAt
            self.description = description
            self.name = name
            self.updatedAt = updatedAt
        }
    }
}

extension Vercel.MarketplaceFlag.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "experiment": .experiment
            case "flag": .flag
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .experiment: "experiment"
        case .flag: "flag"
        case .other(let value): value
        }
    }
}

extension Vercel.MarketplaceFlag.State {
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

extension Vercel.MarketplaceFlag.TypeName {
    public var description: String { rawValue }
}

extension Vercel.MarketplaceFlag {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case experiment
        case flag
        case other(String)
    }
}

extension Vercel.MarketplaceFlag {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}

extension Vercel.MarketplaceFlag {
    public enum TypeName: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case marketplaceFlag
    }
}
