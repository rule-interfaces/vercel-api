import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRuleListItem: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var enabled: Bool
        @Named("ownerId")
        public var ownerId: String
        @Named("ruleId")
        public var ruleId: String
        public var type: Vercel.AiGatewayRuleListItem.TypeValue
        @Named("updatedAt")
        public var updatedAt: Double
        public var action: Vercel.AiGatewayRuleListItem.Action?
        @Named("createdBy")
        public var createdBy: String?
        public var deleted: Bool?
        public var description: String?
        public var match: Vercel.AiGatewayRuleListItem.Match?
        @Named("shadowedBy")
        public var shadowedBy: String?
        @Named("updatedBy")
        public var updatedBy: String?

        public init(
            createdAt: Double,
            enabled: Bool,
            ownerId: String,
            ruleId: String,
            type: Vercel.AiGatewayRuleListItem.TypeValue,
            updatedAt: Double,
            action: Vercel.AiGatewayRuleListItem.Action? = nil,
            createdBy: String? = nil,
            deleted: Bool? = nil,
            description: String? = nil,
            match: Vercel.AiGatewayRuleListItem.Match? = nil,
            shadowedBy: String? = nil,
            updatedBy: String? = nil
        ) {
            self.createdAt = createdAt
            self.enabled = enabled
            self.ownerId = ownerId
            self.ruleId = ruleId
            self.type = type
            self.updatedAt = updatedAt
            self.action = action
            self.createdBy = createdBy
            self.deleted = deleted
            self.description = description
            self.match = match
            self.shadowedBy = shadowedBy
            self.updatedBy = updatedBy
        }
    }
}

extension Vercel.AiGatewayRuleListItem.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deny": .deny
            case "rewrite": .rewrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "deny"
        case .rewrite: "rewrite"
        case .other(let value): value
        }
    }
}

extension Vercel.AiGatewayRuleListItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var reason: String?
        @Named("rewriteModel")
        public var rewriteModel: String?

        public init(reason: String? = nil, rewriteModel: String? = nil) {
            self.reason = reason
            self.rewriteModel = rewriteModel
        }
    }
}

extension Vercel.AiGatewayRuleListItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var model: String?

        public init(model: String? = nil) {
            self.model = model
        }
    }
}

extension Vercel.AiGatewayRuleListItem {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case rewrite
        case other(String)
    }
}
