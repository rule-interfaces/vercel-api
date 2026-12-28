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

extension VercelContracts11.V5 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var records: VercelContracts11.V5.Domains.Records { get }
            func get(domain: String, _ query: VercelContracts11.V5.Domains.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts11.V5.Domains.Reply.Get
            func list(_ query: VercelContracts11.V5.Domains.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts11.V5.Domains.Reply.List
        }
    }
}

extension VercelContracts11.V5.Domains: HTTP.Interface {}

extension VercelContracts11.V5.Domains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v5/domains"
        \.domain
        HTTP.Query.form(VercelContracts11.V5.Domains.Request.GetQuery.self)
    }
}

extension VercelContracts11.V5.Domains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v5/domains"
        HTTP.Query.form(VercelContracts11.V5.Domains.Request.ListQuery.self)
    }
}

extension VercelContracts11.V5.Domains {
    public enum Request {}
}

extension VercelContracts11.V5.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts11.V5.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Double?
        public var since: Double?
        public var until: Double?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(limit: Double? = nil, since: Double? = nil, until: Double? = nil, teamId: String? = nil, slug: String? = nil) {
            self.limit = limit
            self.since = since
            self.until = until
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts11.V5.Domains {
    public enum Reply {}
}

extension VercelContracts11.V5.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var domain: VercelContracts11.V5.Domains.Reply.Get.Domain

        public init(domain: VercelContracts11.V5.Domains.Reply.Get.Domain) {
            self.domain = domain
        }
    }
}

extension VercelContracts11.V5.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var domains: [VercelContracts11.V5.Domains.Reply.List.Domains]
        public var pagination: Vercel.Pagination

        public init(domains: [VercelContracts11.V5.Domains.Reply.List.Domains], pagination: Vercel.Pagination) {
            self.domains = domains
            self.pagination = pagination
        }
    }
}

extension VercelContracts11.V5.Domains.Reply.Get.Domain.EchMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V5.Domains.Reply.Get.Domain.ServiceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "external": .external
            case "na": .na
            case "zeit.world": .zeitWorld
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .external: "external"
        case .na: "na"
        case .zeitWorld: "zeit.world"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V5.Domains.Reply.Get.Domain {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var id: String
        public var username: String
        @Named("customerId")
        public var customerId: String?
        @Named("isDomainReseller")
        public var isDomainReseller: Bool?

        public init(email: String, id: String, username: String, customerId: String? = nil, isDomainReseller: Bool? = nil) {
            self.email = email
            self.id = id
            self.username = username
            self.customerId = customerId
            self.isDomainReseller = isDomainReseller
        }
    }
}

extension VercelContracts11.V5.Domains.Reply.Get.Domain {
    public enum EchMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts11.V5.Domains.Reply.Get.Domain {
    public enum ServiceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case external
        case na
        case zeitWorld
        case other(String)
    }
}

extension VercelContracts11.V5.Domains.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domain: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var creator: VercelContracts11.V5.Domains.Reply.Get.Domain.Creator
        @Named("echMode")
        public var echMode: VercelContracts11.V5.Domains.Reply.Get.Domain.EchMode
        public var id: String
        @Named("intendedNameservers")
        public var intendedNameservers: [String]
        public var name: String
        public var nameservers: [String]
        @Named("serviceType")
        public var serviceType: VercelContracts11.V5.Domains.Reply.Get.Domain.ServiceType
        public var suffix: Bool
        @Named("userId")
        public var userId: String
        public var verified: Bool
        @Named("boughtAt")
        public var boughtAt: Double?
        @Named("customNameservers")
        public var customNameservers: [String]?
        @Named("expiresAt")
        public var expiresAt: Double?
        public var renew: Bool?
        @Named("teamId")
        public var teamId: String?
        @Named("transferredAt")
        public var transferredAt: Double?
        @Named("transferStartedAt")
        public var transferStartedAt: Double?

        public init(
            createdAt: Double,
            creator: VercelContracts11.V5.Domains.Reply.Get.Domain.Creator,
            echMode: VercelContracts11.V5.Domains.Reply.Get.Domain.EchMode,
            id: String,
            intendedNameservers: [String],
            name: String,
            nameservers: [String],
            serviceType: VercelContracts11.V5.Domains.Reply.Get.Domain.ServiceType,
            suffix: Bool,
            userId: String,
            verified: Bool,
            boughtAt: Double? = nil,
            customNameservers: [String]? = nil,
            expiresAt: Double? = nil,
            renew: Bool? = nil,
            teamId: String? = nil,
            transferredAt: Double? = nil,
            transferStartedAt: Double? = nil
        ) {
            self.createdAt = createdAt
            self.creator = creator
            self.echMode = echMode
            self.id = id
            self.intendedNameservers = intendedNameservers
            self.name = name
            self.nameservers = nameservers
            self.serviceType = serviceType
            self.suffix = suffix
            self.userId = userId
            self.verified = verified
            self.boughtAt = boughtAt
            self.customNameservers = customNameservers
            self.expiresAt = expiresAt
            self.renew = renew
            self.teamId = teamId
            self.transferredAt = transferredAt
            self.transferStartedAt = transferStartedAt
        }
    }
}

extension VercelContracts11.V5.Domains.Reply.List.Domains.EchMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V5.Domains.Reply.List.Domains.ServiceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "external": .external
            case "na": .na
            case "zeit.world": .zeitWorld
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .external: "external"
        case .na: "na"
        case .zeitWorld: "zeit.world"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V5.Domains.Reply.List.Domains {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var id: String
        public var username: String
        @Named("customerId")
        public var customerId: String?
        @Named("isDomainReseller")
        public var isDomainReseller: Bool?

        public init(email: String, id: String, username: String, customerId: String? = nil, isDomainReseller: Bool? = nil) {
            self.email = email
            self.id = id
            self.username = username
            self.customerId = customerId
            self.isDomainReseller = isDomainReseller
        }
    }
}

extension VercelContracts11.V5.Domains.Reply.List.Domains {
    public enum EchMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts11.V5.Domains.Reply.List.Domains {
    public enum ServiceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case external
        case na
        case zeitWorld
        case other(String)
    }
}

extension VercelContracts11.V5.Domains.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var creator: VercelContracts11.V5.Domains.Reply.List.Domains.Creator
        @Named("echMode")
        public var echMode: VercelContracts11.V5.Domains.Reply.List.Domains.EchMode
        public var id: String
        @Named("intendedNameservers")
        public var intendedNameservers: [String]
        public var name: String
        public var nameservers: [String]
        @Named("serviceType")
        public var serviceType: VercelContracts11.V5.Domains.Reply.List.Domains.ServiceType
        @Named("userId")
        public var userId: String
        public var verified: Bool
        @Named("boughtAt")
        public var boughtAt: Double?
        @Named("customNameservers")
        public var customNameservers: [String]?
        @Named("expiresAt")
        public var expiresAt: Double?
        public var renew: Bool?
        @Named("teamId")
        public var teamId: String?
        @Named("transferredAt")
        public var transferredAt: Double?
        @Named("transferStartedAt")
        public var transferStartedAt: Double?

        public init(
            createdAt: Double,
            creator: VercelContracts11.V5.Domains.Reply.List.Domains.Creator,
            echMode: VercelContracts11.V5.Domains.Reply.List.Domains.EchMode,
            id: String,
            intendedNameservers: [String],
            name: String,
            nameservers: [String],
            serviceType: VercelContracts11.V5.Domains.Reply.List.Domains.ServiceType,
            userId: String,
            verified: Bool,
            boughtAt: Double? = nil,
            customNameservers: [String]? = nil,
            expiresAt: Double? = nil,
            renew: Bool? = nil,
            teamId: String? = nil,
            transferredAt: Double? = nil,
            transferStartedAt: Double? = nil
        ) {
            self.createdAt = createdAt
            self.creator = creator
            self.echMode = echMode
            self.id = id
            self.intendedNameservers = intendedNameservers
            self.name = name
            self.nameservers = nameservers
            self.serviceType = serviceType
            self.userId = userId
            self.verified = verified
            self.boughtAt = boughtAt
            self.customNameservers = customNameservers
            self.expiresAt = expiresAt
            self.renew = renew
            self.teamId = teamId
            self.transferredAt = transferredAt
            self.transferStartedAt = transferStartedAt
        }
    }
}
