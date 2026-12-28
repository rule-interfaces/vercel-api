import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Network: Hashable, Sendable, JSON.Coded {
        @Named("awsAccountId")
        public var awsAccountId: String
        @Named("awsRegion")
        public var awsRegion: String
        public var cidr: String
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        public var status: Vercel.Network.Status
        @Named("teamId")
        public var teamId: String
        @Named("awsAvailabilityZoneIds")
        public var awsAvailabilityZoneIds: [String]?
        @Named("connectionTesting")
        public var connectionTesting: Vercel.Network.ConnectionTesting?
        @Named("egressIpAddresses")
        public var egressIpAddresses: [String]?
        @Named("hostedZones")
        public var hostedZones: Vercel.Network.HostedZones?
        @Named("peeringConnections")
        public var peeringConnections: Vercel.Network.PeeringConnections?
        @Named("privateLinks")
        public var privateLinks: Vercel.Network.PrivateLinks?
        public var projects: Vercel.Network.Projects?
        public var region: String?
        @Named("vpcId")
        public var vpcId: String?

        public init(
            awsAccountId: String,
            awsRegion: String,
            cidr: String,
            createdAt: Double,
            id: String,
            name: String,
            status: Vercel.Network.Status,
            teamId: String,
            awsAvailabilityZoneIds: [String]? = nil,
            connectionTesting: Vercel.Network.ConnectionTesting? = nil,
            egressIpAddresses: [String]? = nil,
            hostedZones: Vercel.Network.HostedZones? = nil,
            peeringConnections: Vercel.Network.PeeringConnections? = nil,
            privateLinks: Vercel.Network.PrivateLinks? = nil,
            projects: Vercel.Network.Projects? = nil,
            region: String? = nil,
            vpcId: String? = nil
        ) {
            self.awsAccountId = awsAccountId
            self.awsRegion = awsRegion
            self.cidr = cidr
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.status = status
            self.teamId = teamId
            self.awsAvailabilityZoneIds = awsAvailabilityZoneIds
            self.connectionTesting = connectionTesting
            self.egressIpAddresses = egressIpAddresses
            self.hostedZones = hostedZones
            self.peeringConnections = peeringConnections
            self.privateLinks = privateLinks
            self.projects = projects
            self.region = region
            self.vpcId = vpcId
        }
    }
}

extension Vercel.Network.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create_in_progress": .createInProgress
            case "delete_in_progress": .deleteInProgress
            case "error": .error
            case "ready": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .createInProgress: "create_in_progress"
        case .deleteInProgress: "delete_in_progress"
        case .error: "error"
        case .ready: "ready"
        case .other(let value): value
        }
    }
}

extension Vercel.Network {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionTesting: Hashable, Sendable, JSON.Coded {
        public var available: Bool

        public init(available: Bool) {
            self.available = available
        }
    }
}

extension Vercel.Network {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedZones: Hashable, Sendable, JSON.Coded {
        public var count: Double

        public init(count: Double) {
            self.count = count
        }
    }
}

extension Vercel.Network {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PeeringConnections: Hashable, Sendable, JSON.Coded {
        public var count: Double

        public init(count: Double) {
            self.count = count
        }
    }
}

extension Vercel.Network {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateLinks: Hashable, Sendable, JSON.Coded {
        public var count: Double

        public init(count: Double) {
            self.count = count
        }
    }
}

extension Vercel.Network {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        public var count: Double
        public var ids: [String]

        public init(count: Double, ids: [String]) {
            self.count = count
            self.ids = ids
        }
    }
}

extension Vercel.Network {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case createInProgress
        case deleteInProgress
        case error
        case ready
        case other(String)
    }
}
