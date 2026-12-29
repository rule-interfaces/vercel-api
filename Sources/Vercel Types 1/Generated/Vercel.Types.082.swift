import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Duration: Hashable, Sendable, JSON.Coded {
        @Named("endTime")
        public var endTime: Double?
        @Named("endTimeCapped")
        public var endTimeCapped: Double?
        @Named("startTime")
        public var startTime: Double?
        @Named("timeForBilling")
        public var timeForBilling: Double?
        @Named("timeToContainerExit")
        public var timeToContainerExit: Double?
        @Named("timeToContainerExitCapped")
        public var timeToContainerExitCapped: Double?
        @Named("timeToReady")
        public var timeToReady: Double?

        public init(
            endTime: Double? = nil,
            endTimeCapped: Double? = nil,
            startTime: Double? = nil,
            timeForBilling: Double? = nil,
            timeToContainerExit: Double? = nil,
            timeToContainerExitCapped: Double? = nil,
            timeToReady: Double? = nil
        ) {
            self.endTime = endTime
            self.endTimeCapped = endTimeCapped
            self.startTime = startTime
            self.timeForBilling = timeForBilling
            self.timeToContainerExit = timeToContainerExit
            self.timeToContainerExitCapped = timeToContainerExitCapped
            self.timeToReady = timeToReady
        }
    }
}
