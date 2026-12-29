import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrevProjectAnalytics: Hashable, Sendable, JSON.Coded {
        @Named("disabledAt")
        public var disabledAt: Double
        @Named("enabledAt")
        public var enabledAt: Double
        public var id: String
        @Named("canceledAt")
        public var canceledAt: Double?
        @Named("paidAt")
        public var paidAt: Double?
        @Named("sampleRatePercent")
        public var sampleRatePercent: Double?
        @Named("spendLimitInDollars")
        public var spendLimitInDollars: Double?

        public init(disabledAt: Double, enabledAt: Double, id: String, canceledAt: Double? = nil, paidAt: Double? = nil, sampleRatePercent: Double? = nil, spendLimitInDollars: Double? = nil) {
            self.disabledAt = disabledAt
            self.enabledAt = enabledAt
            self.id = id
            self.canceledAt = canceledAt
            self.paidAt = paidAt
            self.sampleRatePercent = sampleRatePercent
            self.spendLimitInDollars = spendLimitInDollars
        }
    }
}
