import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domain: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var creator: Vercel.Creator2
        @Named("echMode")
        public var echMode: Vercel.Domain.EchMode
        public var id: String
        @Named("intendedNameservers")
        public var intendedNameservers: [String]
        public var name: String
        public var nameservers: [String]
        @Named("serviceType")
        public var serviceType: Vercel.Domain.ServiceType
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
            creator: Vercel.Creator2,
            echMode: Vercel.Domain.EchMode,
            id: String,
            intendedNameservers: [String],
            name: String,
            nameservers: [String],
            serviceType: Vercel.Domain.ServiceType,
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

extension Vercel.Domain.EchMode {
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

extension Vercel.Domain.ServiceType {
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

extension Vercel.Domain {
    public enum EchMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case enabled
        case other(String)
    }
}

extension Vercel.Domain {
    public enum ServiceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case external
        case na
        case zeitWorld
        case other(String)
    }
}
