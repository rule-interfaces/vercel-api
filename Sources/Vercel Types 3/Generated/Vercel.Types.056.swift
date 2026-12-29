import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageStatus: Hashable, Sendable, JSON.Coded {
        public let kind: Vercel.UsageStatus.Kind
        @Named("bypassThrottleUntil")
        public var bypassThrottleUntil: Double?
        @Named("exceededAllowanceUntil")
        public var exceededAllowanceUntil: Double?
        @Named("teamThrottled")
        public var teamThrottled: Bool?
        public var throttled: Bool?

        public init(bypassThrottleUntil: Double? = nil, exceededAllowanceUntil: Double? = nil, teamThrottled: Bool? = nil, throttled: Bool? = nil) {
            self.bypassThrottleUntil = bypassThrottleUntil
            self.exceededAllowanceUntil = exceededAllowanceUntil
            self.teamThrottled = teamThrottled
            self.throttled = throttled
            self.kind = .flat
        }

        private init(kind: Vercel.UsageStatus.Kind, bypassThrottleUntil: Double?, exceededAllowanceUntil: Double?, teamThrottled: Bool?, throttled: Bool?) {
            self.kind = kind
            self.bypassThrottleUntil = bypassThrottleUntil
            self.exceededAllowanceUntil = exceededAllowanceUntil
            self.teamThrottled = teamThrottled
            self.throttled = throttled
        }
    }
}

extension Vercel.UsageStatus.Kind {
    public var description: String { rawValue }
}

extension Vercel.UsageStatus {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flat
    }
}
