import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryStats: Hashable, Sendable, JSON.Coded {
        public var attempts: Double
        public var failures: Double
        public var state: Vercel.DeliveryStats.State
        @Named("totalFailedDeliveries")
        public var totalFailedDeliveries: Double
        @Named("totalRetriedDeliveries")
        public var totalRetriedDeliveries: Double
        @Named("totalSuccessfulDeliveries")
        public var totalSuccessfulDeliveries: Double
        public let window: Vercel.DeliveryStats.Window

        public init(attempts: Double, failures: Double, state: Vercel.DeliveryStats.State, totalFailedDeliveries: Double, totalRetriedDeliveries: Double, totalSuccessfulDeliveries: Double) {
            self.attempts = attempts
            self.failures = failures
            self.state = state
            self.totalFailedDeliveries = totalFailedDeliveries
            self.totalRetriedDeliveries = totalRetriedDeliveries
            self.totalSuccessfulDeliveries = totalSuccessfulDeliveries
            self.window = ._24H
        }

        private init(
            attempts: Double,
            failures: Double,
            state: Vercel.DeliveryStats.State,
            totalFailedDeliveries: Double,
            totalRetriedDeliveries: Double,
            totalSuccessfulDeliveries: Double,
            window: Vercel.DeliveryStats.Window
        ) {
            self.attempts = attempts
            self.failures = failures
            self.state = state
            self.totalFailedDeliveries = totalFailedDeliveries
            self.totalRetriedDeliveries = totalRetriedDeliveries
            self.totalSuccessfulDeliveries = totalSuccessfulDeliveries
            self.window = window
        }
    }
}

extension Vercel.DeliveryStats.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failing": .failing
            case "healthy": .healthy
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failing: "failing"
        case .healthy: "healthy"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Vercel.DeliveryStats.Window {
    public var description: String { rawValue }
}

extension Vercel.DeliveryStats {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failing
        case healthy
        case unknown
        case other(String)
    }
}

extension Vercel.DeliveryStats {
    public enum Window: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _24H = "24h"
    }
}
