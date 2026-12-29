import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Issuers: Hashable, Sendable, JSON.Coded {
        public var algorithm: Vercel.Issuers.Algorithm
        @Named("createdAt")
        public var createdAt: String
        @Named("discoveryLayout")
        public var discoveryLayout: Vercel.Issuers.DiscoveryLayout
        public var id: String
        public var name: String
        public var origin: Vercel.Issuers.Origin
        @Named("ownerId")
        public var ownerId: String
        public var policies: [Vercel.Policies]
        @Named("signingKeys")
        public var signingKeys: [Vercel.SigningKeys]
        @Named("updatedAt")
        public var updatedAt: String
        @Named("claimsSchema")
        public var claimsSchema: JSON?
        @Named("managedBy")
        public var managedBy: String?
        @Named("rotationPolicy")
        public var rotationPolicy: Vercel.Issuers.RotationPolicy?

        public init(
            algorithm: Vercel.Issuers.Algorithm,
            createdAt: String,
            discoveryLayout: Vercel.Issuers.DiscoveryLayout,
            id: String,
            name: String,
            origin: Vercel.Issuers.Origin,
            ownerId: String,
            policies: [Vercel.Policies],
            signingKeys: [Vercel.SigningKeys],
            updatedAt: String,
            claimsSchema: JSON? = nil,
            managedBy: String? = nil,
            rotationPolicy: Vercel.Issuers.RotationPolicy? = nil
        ) {
            self.algorithm = algorithm
            self.createdAt = createdAt
            self.discoveryLayout = discoveryLayout
            self.id = id
            self.name = name
            self.origin = origin
            self.ownerId = ownerId
            self.policies = policies
            self.signingKeys = signingKeys
            self.updatedAt = updatedAt
            self.claimsSchema = claimsSchema
            self.managedBy = managedBy
            self.rotationPolicy = rotationPolicy
        }
    }
}

extension Vercel.Issuers.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ES256": .es256
            case "ES384": .es384
            case "ES512": .es512
            case "PS256": .ps256
            case "PS384": .ps384
            case "PS512": .ps512
            case "RS256": .rs256
            case "RS384": .rs384
            case "RS512": .rs512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .es256: "ES256"
        case .es384: "ES384"
        case .es512: "ES512"
        case .ps256: "PS256"
        case .ps384: "PS384"
        case .ps512: "PS512"
        case .rs256: "RS256"
        case .rs384: "RS384"
        case .rs512: "RS512"
        case .other(let value): value
        }
    }
}

extension Vercel.Issuers.DiscoveryLayout {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "connect": .connect
            case "integrations": .integrations
            case "kms": .kms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connect: "connect"
        case .integrations: "integrations"
        case .kms: "kms"
        case .other(let value): value
        }
    }
}

extension Vercel.Issuers.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "external": .external
            case "vercel": .vercel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .external: "external"
        case .vercel: "vercel"
        case .other(let value): value
        }
    }
}

extension Vercel.Issuers {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case es256
        case es384
        case es512
        case ps256
        case ps384
        case ps512
        case rs256
        case rs384
        case rs512
        case other(String)
    }
}

extension Vercel.Issuers {
    public enum DiscoveryLayout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connect
        case integrations
        case kms
        case other(String)
    }
}

extension Vercel.Issuers {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case external
        case vercel
        case other(String)
    }
}

extension Vercel.Issuers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotationPolicy: Hashable, Sendable, JSON.Coded {
        @Named("activationDelayHours")
        public var activationDelayHours: Double
        @Named("intervalHours")
        public var intervalHours: Double
        @Named("nextRotationAt")
        public var nextRotationAt: String
        @Named("revokePreviousAfterHours")
        public var revokePreviousAfterHours: Double

        public init(activationDelayHours: Double, intervalHours: Double, nextRotationAt: String, revokePreviousAfterHours: Double) {
            self.activationDelayHours = activationDelayHours
            self.intervalHours = intervalHours
            self.nextRotationAt = nextRotationAt
            self.revokePreviousAfterHours = revokePreviousAfterHours
        }
    }
}
