import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetWebhooksReply: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var events: [String]
        public var id: String
        @Named("ownerId")
        public var ownerId: String
        @Named("updatedAt")
        public var updatedAt: Double
        public var url: String
        @Named("alertRuleIds")
        public var alertRuleIds: [String]?
        @Named("projectIds")
        public var projectIds: [String]?

        public init(createdAt: Double, events: [String], id: String, ownerId: String, updatedAt: Double, url: String, alertRuleIds: [String]? = nil, projectIds: [String]? = nil) {
            self.createdAt = createdAt
            self.events = events
            self.id = id
            self.ownerId = ownerId
            self.updatedAt = updatedAt
            self.url = url
            self.alertRuleIds = alertRuleIds
            self.projectIds = projectIds
        }
    }
}
