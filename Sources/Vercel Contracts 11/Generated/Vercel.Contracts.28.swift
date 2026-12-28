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

extension VercelContracts11.V7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts11.V7.Domains.Request.CreateQuery,
                _ request: VercelContracts11.V7.Domains.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts11.V7.Domains.Reply.Create
        }
    }
}

extension VercelContracts11.V7.Domains: HTTP.Interface {}

extension VercelContracts11.V7.Domains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v7/domains"
        HTTP.Query.form(VercelContracts11.V7.Domains.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts11.V7.Domains.Request.Create.self)
    }
}

extension VercelContracts11.V7.Domains {
    public enum Request {}
}

extension VercelContracts11.V7.Domains.Request {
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

extension VercelContracts11.V7.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var method: String?
        @Named("cdnEnabled")
        public var cdnEnabled: Bool?
        public var zone: Bool?
        public var token: String?

        public init(name: String, method: String? = nil, cdnEnabled: Bool? = nil, zone: Bool? = nil, token: String? = nil) {
            self.name = name
            self.method = method
            self.cdnEnabled = cdnEnabled
            self.zone = zone
            self.token = token
        }
    }
}

extension VercelContracts11.V7.Domains {
    public enum Reply {}
}

extension VercelContracts11.V7.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domain: VercelContracts11.V7.Domains.Reply.Create.Domain

        public init(domain: VercelContracts11.V7.Domains.Reply.Create.Domain) {
            self.domain = domain
        }
    }
}

extension VercelContracts11.V7.Domains.Reply.Create.Domain.EchMode {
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

extension VercelContracts11.V7.Domains.Reply.Create.Domain.ServiceType {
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

extension VercelContracts11.V7.Domains.Reply.Create.Domain {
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

extension VercelContracts11.V7.Domains.Reply.Create.Domain {
    public enum EchMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts11.V7.Domains.Reply.Create.Domain {
    public enum ServiceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case external
        case na
        case zeitWorld
        case other(String)
    }
}

extension VercelContracts11.V7.Domains.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domain: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var creator: VercelContracts11.V7.Domains.Reply.Create.Domain.Creator
        @Named("echMode")
        public var echMode: VercelContracts11.V7.Domains.Reply.Create.Domain.EchMode
        public var id: String
        @Named("intendedNameservers")
        public var intendedNameservers: [String]
        public var name: String
        public var nameservers: [String]
        @Named("serviceType")
        public var serviceType: VercelContracts11.V7.Domains.Reply.Create.Domain.ServiceType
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
            creator: VercelContracts11.V7.Domains.Reply.Create.Domain.Creator,
            echMode: VercelContracts11.V7.Domains.Reply.Create.Domain.EchMode,
            id: String,
            intendedNameservers: [String],
            name: String,
            nameservers: [String],
            serviceType: VercelContracts11.V7.Domains.Reply.Create.Domain.ServiceType,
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
