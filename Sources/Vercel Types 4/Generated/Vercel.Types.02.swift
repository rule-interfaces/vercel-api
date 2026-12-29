import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCheckReply: Hashable, Sendable, JSON.Coded {
        public var blocking: Bool
        @Named("createdAt")
        public var createdAt: Double
        @Named("deploymentId")
        public var deploymentId: String
        public var id: String
        @Named("integrationId")
        public var integrationId: String
        public var name: String
        public var status: Vercel.CreateCheckReply.Status
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("completedAt")
        public var completedAt: Double?
        public var conclusion: Vercel.CreateCheckReply.Conclusion?
        @Named("detailsUrl")
        public var detailsUrl: String?
        @Named("externalId")
        public var externalId: String?
        public var output: Vercel.Output3?
        public var path: String?
        public var rerequestable: Bool?
        @Named("startedAt")
        public var startedAt: Double?

        public init(
            blocking: Bool,
            createdAt: Double,
            deploymentId: String,
            id: String,
            integrationId: String,
            name: String,
            status: Vercel.CreateCheckReply.Status,
            updatedAt: Double,
            completedAt: Double? = nil,
            conclusion: Vercel.CreateCheckReply.Conclusion? = nil,
            detailsUrl: String? = nil,
            externalId: String? = nil,
            output: Vercel.Output3? = nil,
            path: String? = nil,
            rerequestable: Bool? = nil,
            startedAt: Double? = nil
        ) {
            self.blocking = blocking
            self.createdAt = createdAt
            self.deploymentId = deploymentId
            self.id = id
            self.integrationId = integrationId
            self.name = name
            self.status = status
            self.updatedAt = updatedAt
            self.completedAt = completedAt
            self.conclusion = conclusion
            self.detailsUrl = detailsUrl
            self.externalId = externalId
            self.output = output
            self.path = path
            self.rerequestable = rerequestable
            self.startedAt = startedAt
        }
    }
}

extension Vercel.CreateCheckReply.Conclusion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "failed": .failed
            case "neutral": .neutral
            case "skipped": .skipped
            case "stale": .stale
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .failed: "failed"
        case .neutral: "neutral"
        case .skipped: "skipped"
        case .stale: "stale"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension Vercel.CreateCheckReply.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "registered": .registered
            case "running": .running
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .registered: "registered"
        case .running: "running"
        case .other(let value): value
        }
    }
}

extension Vercel.CreateCheckReply {
    public enum Conclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case neutral
        case skipped
        case stale
        case succeeded
        case other(String)
    }
}

extension Vercel.CreateCheckReply {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case registered
        case running
        case other(String)
    }
}
