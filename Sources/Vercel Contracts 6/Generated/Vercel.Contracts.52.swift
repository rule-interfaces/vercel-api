import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_2

extension VercelContracts6.Storage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stores: Stores.Interface, Sendable {
        public protocol Interface {
            var blob: VercelContracts6.Storage.Stores.Blob { get }
            func get(id: String, _ query: VercelContracts6.Storage.Stores.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts6.Storage.Stores.Reply.Get
        }
    }
}

extension VercelContracts6.Storage.Stores: HTTP.Interface {}

extension VercelContracts6.Storage.Stores.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/stores"
        \.id
        HTTP.Query.form(VercelContracts6.Storage.Stores.Request.GetQuery.self)
    }
}

extension VercelContracts6.Storage.Stores {
    public enum Request {}
}

extension VercelContracts6.Storage.Stores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("skip-metadata")
        public var skipMetadata: Bool?
        @Named("include-guides")
        public var includeGuides: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(skipMetadata: Bool? = nil, includeGuides: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.skipMetadata = skipMetadata
            self.includeGuides = includeGuides
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.Storage.Stores {
    public enum Reply {}
}

extension VercelContracts6.Storage.Stores.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var store: VercelContracts6.Storage.Stores.Reply.Get.Store

        public init(store: VercelContracts6.Storage.Stores.Reply.Get.Store) {
            self.store = store
        }
    }
}

extension VercelContracts6.Storage.Stores.Reply.Get.Store.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "available": .available
            case "error": .error
            case "initializing": .initializing
            case "limits-exceeded-suspended": .limitsExceededSuspended
            case "limits-exceeded-suspended-store-count": .limitsExceededSuspendedStoreCount
            case "onboarding": .onboarding
            case "suspended": .suspended
            case "uninstalled": .uninstalled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .available: "available"
        case .error: "error"
        case .initializing: "initializing"
        case .limitsExceededSuspended: "limits-exceeded-suspended"
        case .limitsExceededSuspendedStoreCount: "limits-exceeded-suspended-store-count"
        case .onboarding: "onboarding"
        case .suspended: "suspended"
        case .uninstalled: "uninstalled"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.Storage.Stores.Reply.Get.Store.BillingState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "suspended": .suspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .suspended: "suspended"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.Storage.Stores.Reply.Get.Store.TypeValue {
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

extension VercelContracts6.Storage.Stores.Reply.Get.Store {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case error
        case initializing
        case limitsExceededSuspended
        case limitsExceededSuspendedStoreCount
        case onboarding
        case suspended
        case uninstalled
        case other(String)
    }
}

extension VercelContracts6.Storage.Stores.Reply.Get.Store {
    public enum BillingState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case suspended
        case other(String)
    }
}

extension VercelContracts6.Storage.Stores.Reply.Get.Store {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blob
        case edgeConfig
        case integration
        case postgres
        case redis
        case other(String)
    }
}

extension VercelContracts6.Storage.Stores.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Store: Hashable, Sendable, JSON.Coded {
        @Named("projectsMetadata")
        public var projectsMetadata: [Vercel.ProjectsMetadata2]
        @Named("usageQuotaExceeded")
        public var usageQuotaExceeded: Bool
        @Named("billingState")
        public var billingState: VercelContracts6.Storage.Stores.Reply.Get.Store.BillingState
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        public var type: VercelContracts6.Storage.Stores.Reply.Get.Store.TypeValue
        @Named("projectFilter")
        public var projectFilter: Vercel.ProjectFilter?
        public var status: VercelContracts6.Storage.Stores.Reply.Get.Store.Status?
        @Named("totalConnectedProjects")
        public var totalConnectedProjects: Double?
        @Named("inactiveDeletesAt")
        public var inactiveDeletesAt: Double?
        public var locked: Bool?
        @Named("lockedUpdatedAt")
        public var lockedUpdatedAt: Double?
        @Named("lockedUpdatedBy")
        public var lockedUpdatedBy: String?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            projectsMetadata: [Vercel.ProjectsMetadata2],
            usageQuotaExceeded: Bool,
            billingState: VercelContracts6.Storage.Stores.Reply.Get.Store.BillingState,
            createdAt: Double,
            id: String,
            name: String,
            ownerId: String,
            type: VercelContracts6.Storage.Stores.Reply.Get.Store.TypeValue,
            projectFilter: Vercel.ProjectFilter? = nil,
            status: VercelContracts6.Storage.Stores.Reply.Get.Store.Status? = nil,
            totalConnectedProjects: Double? = nil,
            inactiveDeletesAt: Double? = nil,
            locked: Bool? = nil,
            lockedUpdatedAt: Double? = nil,
            lockedUpdatedBy: String? = nil,
            updatedAt: Double? = nil
        ) {
            self.projectsMetadata = projectsMetadata
            self.usageQuotaExceeded = usageQuotaExceeded
            self.billingState = billingState
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.type = type
            self.projectFilter = projectFilter
            self.status = status
            self.totalConnectedProjects = totalConnectedProjects
            self.inactiveDeletesAt = inactiveDeletesAt
            self.locked = locked
            self.lockedUpdatedAt = lockedUpdatedAt
            self.lockedUpdatedBy = lockedUpdatedBy
            self.updatedAt = updatedAt
        }
    }
}
