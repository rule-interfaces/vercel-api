import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectWebAnalytics: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("canceledAt")
        public var canceledAt: Double?
        @Named("disabledAt")
        public var disabledAt: Double?
        @Named("enabledAt")
        public var enabledAt: Double?
        @Named("hasData")
        public var hasData: Bool?

        public init(id: String, canceledAt: Double? = nil, disabledAt: Double? = nil, enabledAt: Double? = nil, hasData: Bool? = nil) {
            self.id = id
            self.canceledAt = canceledAt
            self.disabledAt = disabledAt
            self.enabledAt = enabledAt
            self.hasData = hasData
        }
    }
}
