import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateLinkNetworkEndpoint: Hashable, Sendable, JSON.Coded {
        @Named("awsServiceName")
        public var awsServiceName: String
        @Named("createdAt")
        public var createdAt: Double
        @Named("endpointId")
        public var endpointId: String
        public var name: String
        @Named("networkId")
        public var networkId: String
        public var status: Vercel.PrivateLinkNetworkEndpoint.Status
        @Named("teamId")
        public var teamId: String
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("vercelRegion")
        public var vercelRegion: String
        @Named("awsDnsEntries")
        public var awsDnsEntries: [String]?
        @Named("privateDnsNames")
        public var privateDnsNames: [String]?
        @Named("statusMessage")
        public var statusMessage: String?
        @Named("vpcEndpointId")
        public var vpcEndpointId: String?

        public init(
            awsServiceName: String,
            createdAt: Double,
            endpointId: String,
            name: String,
            networkId: String,
            status: Vercel.PrivateLinkNetworkEndpoint.Status,
            teamId: String,
            updatedAt: Double,
            vercelRegion: String,
            awsDnsEntries: [String]? = nil,
            privateDnsNames: [String]? = nil,
            statusMessage: String? = nil,
            vpcEndpointId: String? = nil
        ) {
            self.awsServiceName = awsServiceName
            self.createdAt = createdAt
            self.endpointId = endpointId
            self.name = name
            self.networkId = networkId
            self.status = status
            self.teamId = teamId
            self.updatedAt = updatedAt
            self.vercelRegion = vercelRegion
            self.awsDnsEntries = awsDnsEntries
            self.privateDnsNames = privateDnsNames
            self.statusMessage = statusMessage
            self.vpcEndpointId = vpcEndpointId
        }
    }
}

extension Vercel.PrivateLinkNetworkEndpoint.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "available": .available
            case "creating": .creating
            case "deleting": .deleting
            case "failed": .failed
            case "pending-acceptance": .pendingAcceptance
            case "provisioning": .provisioning
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .available: "available"
        case .creating: "creating"
        case .deleting: "deleting"
        case .failed: "failed"
        case .pendingAcceptance: "pending-acceptance"
        case .provisioning: "provisioning"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Vercel.PrivateLinkNetworkEndpoint {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case creating
        case deleting
        case failed
        case pendingAcceptance
        case provisioning
        case rejected
        case other(String)
    }
}
