import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integrations: Hashable, Sendable, JSON.Coded {
        @Named("startedAt")
        public var startedAt: Double
        public var status: Vercel.Integrations.Status
        @Named("claimedAt")
        public var claimedAt: Double?
        @Named("completedAt")
        public var completedAt: Double?
        @Named("envVarWarning")
        public var envVarWarning: String?
        @Named("skippedAt")
        public var skippedAt: Double?
        @Named("skippedBy")
        public var skippedBy: String?

        public init(
            startedAt: Double,
            status: Vercel.Integrations.Status,
            claimedAt: Double? = nil,
            completedAt: Double? = nil,
            envVarWarning: String? = nil,
            skippedAt: Double? = nil,
            skippedBy: String? = nil
        ) {
            self.startedAt = startedAt
            self.status = status
            self.claimedAt = claimedAt
            self.completedAt = completedAt
            self.envVarWarning = envVarWarning
            self.skippedAt = skippedAt
            self.skippedBy = skippedBy
        }
    }
}

extension Vercel.Integrations.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "pending": .pending
            case "ready": .ready
            case "skipped": .skipped
            case "timeout": .timeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .pending: "pending"
        case .ready: "ready"
        case .skipped: "skipped"
        case .timeout: "timeout"
        case .other(let value): value
        }
    }
}

extension Vercel.Integrations {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case pending
        case ready
        case skipped
        case timeout
        case other(String)
    }
}
