public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectServiceSync: Hashable, Sendable, JSON.Coded {
        public var status: Vercel.ConnectServiceSync.Status
        public var errors: [Vercel.ConnectServiceSyncError]?

        public init(status: Vercel.ConnectServiceSync.Status, errors: [Vercel.ConnectServiceSyncError]? = nil) {
            self.status = status
            self.errors = errors
        }
    }
}

extension Vercel.ConnectServiceSync.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "done": .done
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .done: "done"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension Vercel.ConnectServiceSync {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case done
        case required
        case other(String)
    }
}
