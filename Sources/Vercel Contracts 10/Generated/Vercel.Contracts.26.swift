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

extension VercelContracts10.V9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var verification: VercelContracts10.V9.Domains.Verification { get }
            func claim(domain: String, _ query: VercelContracts10.V9.Domains.Request.ClaimQuery) async throws(Vercel.Failure) -> VercelContracts10.V9.Domains.Reply.Claim
        }
    }
}

extension VercelContracts10.V9.Domains: HTTP.Interface {}

extension VercelContracts10.V9.Domains.Claim: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v9/domains"
        \.domain
        "claim"
        HTTP.Query.form(VercelContracts10.V9.Domains.Request.ClaimQuery.self)
    }
}

extension VercelContracts10.V9.Domains {
    public enum Request {}
}

extension VercelContracts10.V9.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ClaimQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.V9.Domains {
    public enum Reply {}
}

extension VercelContracts10.V9.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Claim: Hashable, Sendable, JSON.Coded {
        public var domain: VercelContracts10.V9.Domains.Reply.Claim.Domain

        public init(domain: VercelContracts10.V9.Domains.Reply.Claim.Domain) {
            self.domain = domain
        }
    }
}

extension VercelContracts10.V9.Domains.Reply.Claim.Domain.EchMode {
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

extension VercelContracts10.V9.Domains.Reply.Claim.Domain.ServiceType {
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

extension VercelContracts10.V9.Domains.Reply.Claim.Domain {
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

extension VercelContracts10.V9.Domains.Reply.Claim.Domain {
    public enum EchMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts10.V9.Domains.Reply.Claim.Domain {
    public enum ServiceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case external
        case na
        case zeitWorld
        case other(String)
    }
}

extension VercelContracts10.V9.Domains.Reply.Claim {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domain: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var creator: VercelContracts10.V9.Domains.Reply.Claim.Domain.Creator
        @Named("echMode")
        public var echMode: VercelContracts10.V9.Domains.Reply.Claim.Domain.EchMode
        public var id: String
        @Named("intendedNameservers")
        public var intendedNameservers: [String]
        public var name: String
        public var nameservers: [String]
        @Named("serviceType")
        public var serviceType: VercelContracts10.V9.Domains.Reply.Claim.Domain.ServiceType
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
            creator: VercelContracts10.V9.Domains.Reply.Claim.Domain.Creator,
            echMode: VercelContracts10.V9.Domains.Reply.Claim.Domain.EchMode,
            id: String,
            intendedNameservers: [String],
            name: String,
            nameservers: [String],
            serviceType: VercelContracts10.V9.Domains.Reply.Claim.Domain.ServiceType,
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
