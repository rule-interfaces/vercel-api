import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct APIKeyQuota: Hashable, Sendable, JSON.Coded {
        @Named("quotaEntityId")
        public var quotaEntityId: String
        @Named("limitAmount")
        public var limitAmount: Double
        @Named("currentSpend")
        public var currentSpend: Double
        @Named("currentByokSpend")
        public var currentByokSpend: Double
        @Named("includeByokInQuota")
        public var includeByokInQuota: Bool
        @Named("refreshPeriod")
        public var refreshPeriod: String
        public var active: Bool
        public var archived: Bool
        @Named("createdAt")
        public var createdAt: Double
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("alertThresholds")
        public var alertThresholds: [Double]?

        public init(
            quotaEntityId: String,
            limitAmount: Double,
            currentSpend: Double,
            currentByokSpend: Double,
            includeByokInQuota: Bool,
            refreshPeriod: String,
            active: Bool,
            archived: Bool,
            createdAt: Double,
            updatedAt: Double,
            alertThresholds: [Double]? = nil
        ) {
            self.quotaEntityId = quotaEntityId
            self.limitAmount = limitAmount
            self.currentSpend = currentSpend
            self.currentByokSpend = currentByokSpend
            self.includeByokInQuota = includeByokInQuota
            self.refreshPeriod = refreshPeriod
            self.active = active
            self.archived = archived
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.alertThresholds = alertThresholds
        }
    }
}
