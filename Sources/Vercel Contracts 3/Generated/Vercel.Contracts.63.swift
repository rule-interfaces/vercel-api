import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts3.V1.Installations.Resources.Experimentation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func create(
                integrationConfigurationId: String,
                resourceId: String,
                _ request: VercelContracts3.V1.Installations.Resources.Experimentation.Items.Request.Create
            ) async throws(Vercel.Failure)
            func update(
                integrationConfigurationId: String,
                resourceId: String,
                itemId: String,
                _ request: VercelContracts3.V1.Installations.Resources.Experimentation.Items.Request.Update
            ) async throws(Vercel.Failure)
            func delete(integrationConfigurationId: String, resourceId: String, itemId: String) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Experimentation.Items: HTTP.Interface {}

extension VercelContracts3.V1.Installations.Resources.Experimentation.Items.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/installations"
        \.integrationConfigurationId
        "resources"
        \.resourceId
        "experimentation/items"
        HTTP.Body.json(VercelContracts3.V1.Installations.Resources.Experimentation.Items.Request.Create.self)
    }
}

extension VercelContracts3.V1.Installations.Resources.Experimentation.Items.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/installations"
        \.integrationConfigurationId
        "resources"
        \.resourceId
        "experimentation/items"
        \.itemId
        HTTP.Body.json(VercelContracts3.V1.Installations.Resources.Experimentation.Items.Request.Update.self)
    }
}

extension VercelContracts3.V1.Installations.Resources.Experimentation.Items.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/installations"
        \.integrationConfigurationId
        "resources"
        \.resourceId
        "experimentation/items"
        \.itemId
    }
}

extension VercelContracts3.V1.Installations.Resources.Experimentation.Items {
    public enum Request {}
}

extension VercelContracts3.V1.Installations.Resources.Experimentation.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var items: [VercelContracts3.V1.Installations.Resources.Experimentation.Items.Request.Create.Items]

        public init(items: [VercelContracts3.V1.Installations.Resources.Experimentation.Items.Request.Create.Items]) {
            self.items = items
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Experimentation.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var origin: String
        public var name: String?
        public var category: VercelContracts3.V1.Installations.Resources.Experimentation.Items.Request.Update.Category?
        public var description: String?
        @Named("isArchived")
        public var isArchived: Bool?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            slug: String,
            origin: String,
            name: String? = nil,
            category: VercelContracts3.V1.Installations.Resources.Experimentation.Items.Request.Update.Category? = nil,
            description: String? = nil,
            isArchived: Bool? = nil,
            createdAt: Double? = nil,
            updatedAt: Double? = nil
        ) {
            self.slug = slug
            self.origin = origin
            self.name = name
            self.category = category
            self.description = description
            self.isArchived = isArchived
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Experimentation.Items.Request.Create.Items.Category {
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

extension VercelContracts3.V1.Installations.Resources.Experimentation.Items.Request.Create.Items {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case experiment
        case flag
        case other(String)
    }
}

extension VercelContracts3.V1.Installations.Resources.Experimentation.Items.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var slug: String
        public var origin: String
        public var category: VercelContracts3.V1.Installations.Resources.Experimentation.Items.Request.Create.Items.Category?
        public var name: String?
        public var description: String?
        @Named("isArchived")
        public var isArchived: Bool?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            id: String,
            slug: String,
            origin: String,
            category: VercelContracts3.V1.Installations.Resources.Experimentation.Items.Request.Create.Items.Category? = nil,
            name: String? = nil,
            description: String? = nil,
            isArchived: Bool? = nil,
            createdAt: Double? = nil,
            updatedAt: Double? = nil
        ) {
            self.id = id
            self.slug = slug
            self.origin = origin
            self.category = category
            self.name = name
            self.description = description
            self.isArchived = isArchived
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts3.V1.Installations.Resources.Experimentation.Items.Request.Update.Category {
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

extension VercelContracts3.V1.Installations.Resources.Experimentation.Items.Request.Update {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case experiment
        case flag
        case other(String)
    }
}
