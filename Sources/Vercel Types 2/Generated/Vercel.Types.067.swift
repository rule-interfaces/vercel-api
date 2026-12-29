import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManualProvisioning: Hashable, Sendable, JSON.Coded {
        public var state: Vercel.ManualProvisioning.State
        @Named("completedAt")
        public var completedAt: Double?

        public init(state: Vercel.ManualProvisioning.State, completedAt: Double? = nil) {
            self.state = state
            self.completedAt = completedAt
        }
    }
}

extension Vercel.ManualProvisioning.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPLETE": .complete
            case "PENDING": .pending
            case "TIMEOUT": .timeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "COMPLETE"
        case .pending: "PENDING"
        case .timeout: "TIMEOUT"
        case .other(let value): value
        }
    }
}

extension Vercel.ManualProvisioning {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case pending
        case timeout
        case other(String)
    }
}
