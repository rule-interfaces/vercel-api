import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeedInsights: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("canceledAt")
        public var canceledAt: Double?
        @Named("dataReceivedAt")
        public var dataReceivedAt: Double?
        @Named("disabledAt")
        public var disabledAt: Double?
        @Named("enabledAt")
        public var enabledAt: Double?
        @Named("hasData")
        public var hasData: Bool?
        @Named("paidAt")
        public var paidAt: Double?

        public init(id: String, canceledAt: Double? = nil, dataReceivedAt: Double? = nil, disabledAt: Double? = nil, enabledAt: Double? = nil, hasData: Bool? = nil, paidAt: Double? = nil) {
            self.id = id
            self.canceledAt = canceledAt
            self.dataReceivedAt = dataReceivedAt
            self.disabledAt = disabledAt
            self.enabledAt = enabledAt
            self.hasData = hasData
            self.paidAt = paidAt
        }
    }
}
