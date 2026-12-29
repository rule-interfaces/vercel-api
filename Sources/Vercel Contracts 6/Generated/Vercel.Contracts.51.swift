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

extension VercelContracts6.Storage.Stores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Blob: Blob.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts6.Storage.Stores.Blob.Request.CreateQuery,
                _ request: VercelContracts6.Storage.Stores.Blob.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts6.Storage.Stores.Blob.Reply.Create
            func delete(id: String, _ query: VercelContracts6.Storage.Stores.Blob.Request.DeleteQuery) async throws(Vercel.Failure) -> Vercel.Project3
        }
    }
}

extension VercelContracts6.Storage.Stores.Blob: HTTP.Interface {}

extension VercelContracts6.Storage.Stores.Blob.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/stores/blob"
        HTTP.Query.form(VercelContracts6.Storage.Stores.Blob.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts6.Storage.Stores.Blob.Request.Create.self)
    }
}

extension VercelContracts6.Storage.Stores.Blob.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "storage/stores/blob"
        \.id
        HTTP.Query.form(VercelContracts6.Storage.Stores.Blob.Request.DeleteQuery.self)
    }
}

extension VercelContracts6.Storage.Stores.Blob {
    public enum Request {}
}

extension VercelContracts6.Storage.Stores.Blob.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.Storage.Stores.Blob.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var region: VercelContracts6.Storage.Stores.Blob.Request.Create.Region?
        public var access: VercelContracts6.Storage.Stores.Blob.Request.Create.Access?
        @Named("projectId")
        public var projectId: String?

        public init(
            name: String,
            region: VercelContracts6.Storage.Stores.Blob.Request.Create.Region? = nil,
            access: VercelContracts6.Storage.Stores.Blob.Request.Create.Access? = nil,
            projectId: String? = nil
        ) {
            self.name = name
            self.region = region
            self.access = access
            self.projectId = projectId
        }
    }
}

extension VercelContracts6.Storage.Stores.Blob.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.Storage.Stores.Blob {
    public enum Reply {}
}

extension VercelContracts6.Storage.Stores.Blob.Reply {
    @Coded(keys: .snake)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var store: VercelContracts6.Storage.Stores.Blob.Reply.Create.Store?

        public init(store: VercelContracts6.Storage.Stores.Blob.Reply.Create.Store? = nil) {
            self.store = store
        }
    }
}

extension VercelContracts6.Storage.Stores.Blob.Request.Create.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "arn1": .arn1
            case "bom1": .bom1
            case "cdg1": .cdg1
            case "cle1": .cle1
            case "cpt1": .cpt1
            case "dub1": .dub1
            case "dxb1": .dxb1
            case "fra1": .fra1
            case "gru1": .gru1
            case "hkg1": .hkg1
            case "hnd1": .hnd1
            case "iad1": .iad1
            case "icn1": .icn1
            case "kix1": .kix1
            case "lhr1": .lhr1
            case "pdx1": .pdx1
            case "sfo1": .sfo1
            case "sin1": .sin1
            case "syd1": .syd1
            case "yul1": .yul1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arn1: "arn1"
        case .bom1: "bom1"
        case .cdg1: "cdg1"
        case .cle1: "cle1"
        case .cpt1: "cpt1"
        case .dub1: "dub1"
        case .dxb1: "dxb1"
        case .fra1: "fra1"
        case .gru1: "gru1"
        case .hkg1: "hkg1"
        case .hnd1: "hnd1"
        case .iad1: "iad1"
        case .icn1: "icn1"
        case .kix1: "kix1"
        case .lhr1: "lhr1"
        case .pdx1: "pdx1"
        case .sfo1: "sfo1"
        case .sin1: "sin1"
        case .syd1: "syd1"
        case .yul1: "yul1"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.Storage.Stores.Blob.Request.Create.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "private": .`private`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .`private`: "private"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.Storage.Stores.Blob.Request.Create {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arn1
        case bom1
        case cdg1
        case cle1
        case cpt1
        case dub1
        case dxb1
        case fra1
        case gru1
        case hkg1
        case hnd1
        case iad1
        case icn1
        case kix1
        case lhr1
        case pdx1
        case sfo1
        case sin1
        case syd1
        case yul1
        case other(String)
    }
}

extension VercelContracts6.Storage.Stores.Blob.Request.Create {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case `private`
        case other(String)
    }
}

extension VercelContracts6.Storage.Stores.Blob.Reply.Create.Store.Status {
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

extension VercelContracts6.Storage.Stores.Blob.Reply.Create.Store.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "private": .`private`
            case "public": .`public`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`private`: "private"
        case .`public`: "public"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.Storage.Stores.Blob.Reply.Create.Store.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "project-default": .projectDefault
            case "user-created": .userCreated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .projectDefault: "project-default"
        case .userCreated: "user-created"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.Storage.Stores.Blob.Reply.Create.Store.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "arn1": .arn1
            case "bom1": .bom1
            case "cdg1": .cdg1
            case "cle1": .cle1
            case "cpt1": .cpt1
            case "dub1": .dub1
            case "dxb1": .dxb1
            case "fra1": .fra1
            case "gru1": .gru1
            case "hkg1": .hkg1
            case "hnd1": .hnd1
            case "iad1": .iad1
            case "icn1": .icn1
            case "kix1": .kix1
            case "lhr1": .lhr1
            case "pdx1": .pdx1
            case "sfo1": .sfo1
            case "sin1": .sin1
            case "syd1": .syd1
            case "yul1": .yul1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arn1: "arn1"
        case .bom1: "bom1"
        case .cdg1: "cdg1"
        case .cle1: "cle1"
        case .cpt1: "cpt1"
        case .dub1: "dub1"
        case .dxb1: "dxb1"
        case .fra1: "fra1"
        case .gru1: "gru1"
        case .hkg1: "hkg1"
        case .hnd1: "hnd1"
        case .iad1: "iad1"
        case .icn1: "icn1"
        case .kix1: "kix1"
        case .lhr1: "lhr1"
        case .pdx1: "pdx1"
        case .sfo1: "sfo1"
        case .sin1: "sin1"
        case .syd1: "syd1"
        case .yul1: "yul1"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.Storage.Stores.Blob.Reply.Create.Store.BillingState {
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

extension VercelContracts6.Storage.Stores.Blob.Reply.Create.Store.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.Storage.Stores.Blob.Reply.Create.Store {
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

extension VercelContracts6.Storage.Stores.Blob.Reply.Create.Store {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `private`
        case `public`
        case other(String)
    }
}

extension VercelContracts6.Storage.Stores.Blob.Reply.Create.Store {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case projectDefault
        case userCreated
        case other(String)
    }
}

extension VercelContracts6.Storage.Stores.Blob.Reply.Create.Store {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arn1
        case bom1
        case cdg1
        case cle1
        case cpt1
        case dub1
        case dxb1
        case fra1
        case gru1
        case hkg1
        case hnd1
        case iad1
        case icn1
        case kix1
        case lhr1
        case pdx1
        case sfo1
        case sin1
        case syd1
        case yul1
        case other(String)
    }
}

extension VercelContracts6.Storage.Stores.Blob.Reply.Create.Store {
    public enum BillingState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case suspended
        case other(String)
    }
}

extension VercelContracts6.Storage.Stores.Blob.Reply.Create.Store {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blob
    }
}

extension VercelContracts6.Storage.Stores.Blob.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Store: Hashable, Sendable, JSON.Coded {
        @Named("projectsMetadata")
        public var projectsMetadata: [Vercel.ProjectsMetadata2]
        @Named("usageQuotaExceeded")
        public var usageQuotaExceeded: Bool
        public var count: Double
        @Named("isTokenExpired")
        public var isTokenExpired: Bool
        public var region: VercelContracts6.Storage.Stores.Blob.Reply.Create.Store.Region
        public var size: Double
        @Named("billingState")
        public var billingState: VercelContracts6.Storage.Stores.Blob.Reply.Create.Store.BillingState
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        public let type: VercelContracts6.Storage.Stores.Blob.Reply.Create.Store.TypeValue
        @Named("projectFilter")
        public var projectFilter: Vercel.ProjectFilter?
        public var status: VercelContracts6.Storage.Stores.Blob.Reply.Create.Store.Status?
        @Named("totalConnectedProjects")
        public var totalConnectedProjects: Double?
        public var access: VercelContracts6.Storage.Stores.Blob.Reply.Create.Store.Access?
        public var kind: VercelContracts6.Storage.Stores.Blob.Reply.Create.Store.Kind?
        @Named("projectId")
        public var projectId: String?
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
            count: Double,
            isTokenExpired: Bool,
            region: VercelContracts6.Storage.Stores.Blob.Reply.Create.Store.Region,
            size: Double,
            billingState: VercelContracts6.Storage.Stores.Blob.Reply.Create.Store.BillingState,
            createdAt: Double,
            id: String,
            name: String,
            ownerId: String,
            projectFilter: Vercel.ProjectFilter? = nil,
            status: VercelContracts6.Storage.Stores.Blob.Reply.Create.Store.Status? = nil,
            totalConnectedProjects: Double? = nil,
            access: VercelContracts6.Storage.Stores.Blob.Reply.Create.Store.Access? = nil,
            kind: VercelContracts6.Storage.Stores.Blob.Reply.Create.Store.Kind? = nil,
            projectId: String? = nil,
            inactiveDeletesAt: Double? = nil,
            locked: Bool? = nil,
            lockedUpdatedAt: Double? = nil,
            lockedUpdatedBy: String? = nil,
            updatedAt: Double? = nil
        ) {
            self.projectsMetadata = projectsMetadata
            self.usageQuotaExceeded = usageQuotaExceeded
            self.count = count
            self.isTokenExpired = isTokenExpired
            self.region = region
            self.size = size
            self.billingState = billingState
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.projectFilter = projectFilter
            self.status = status
            self.totalConnectedProjects = totalConnectedProjects
            self.access = access
            self.kind = kind
            self.projectId = projectId
            self.inactiveDeletesAt = inactiveDeletesAt
            self.locked = locked
            self.lockedUpdatedAt = lockedUpdatedAt
            self.lockedUpdatedBy = lockedUpdatedBy
            self.updatedAt = updatedAt
            self.type = .blob
        }

        private init(
            projectsMetadata: [Vercel.ProjectsMetadata2],
            usageQuotaExceeded: Bool,
            count: Double,
            isTokenExpired: Bool,
            region: VercelContracts6.Storage.Stores.Blob.Reply.Create.Store.Region,
            size: Double,
            billingState: VercelContracts6.Storage.Stores.Blob.Reply.Create.Store.BillingState,
            createdAt: Double,
            id: String,
            name: String,
            ownerId: String,
            type: VercelContracts6.Storage.Stores.Blob.Reply.Create.Store.TypeValue,
            projectFilter: Vercel.ProjectFilter?,
            status: VercelContracts6.Storage.Stores.Blob.Reply.Create.Store.Status?,
            totalConnectedProjects: Double?,
            access: VercelContracts6.Storage.Stores.Blob.Reply.Create.Store.Access?,
            kind: VercelContracts6.Storage.Stores.Blob.Reply.Create.Store.Kind?,
            projectId: String?,
            inactiveDeletesAt: Double?,
            locked: Bool?,
            lockedUpdatedAt: Double?,
            lockedUpdatedBy: String?,
            updatedAt: Double?
        ) {
            self.projectsMetadata = projectsMetadata
            self.usageQuotaExceeded = usageQuotaExceeded
            self.count = count
            self.isTokenExpired = isTokenExpired
            self.region = region
            self.size = size
            self.billingState = billingState
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.type = type
            self.projectFilter = projectFilter
            self.status = status
            self.totalConnectedProjects = totalConnectedProjects
            self.access = access
            self.kind = kind
            self.projectId = projectId
            self.inactiveDeletesAt = inactiveDeletesAt
            self.locked = locked
            self.lockedUpdatedAt = lockedUpdatedAt
            self.lockedUpdatedBy = lockedUpdatedBy
            self.updatedAt = updatedAt
        }
    }
}
