import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionHistory: Hashable, Sendable, JSON.Coded {
        public var actor: Vercel.Creator5
        public var status: Vercel.DecisionHistory.Status
        public var timestamp: Double
        @Named("userId")
        public var userId: String
        @Named("approvalRuleKey")
        public var approvalRuleKey: String?
        public var hash: String?
        public var justification: String?
        @Named("ruleCreatedAt")
        public var ruleCreatedAt: Double?
        public var source: String?

        public init(
            actor: Vercel.Creator5,
            status: Vercel.DecisionHistory.Status,
            timestamp: Double,
            userId: String,
            approvalRuleKey: String? = nil,
            hash: String? = nil,
            justification: String? = nil,
            ruleCreatedAt: Double? = nil,
            source: String? = nil
        ) {
            self.actor = actor
            self.status = status
            self.timestamp = timestamp
            self.userId = userId
            self.approvalRuleKey = approvalRuleKey
            self.hash = hash
            self.justification = justification
            self.ruleCreatedAt = ruleCreatedAt
            self.source = source
        }
    }
}

extension Vercel.DecisionHistory.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Vercel.DecisionHistory {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(String)
    }
}
