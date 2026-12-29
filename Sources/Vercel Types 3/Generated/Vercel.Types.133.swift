import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancellation: Hashable, Sendable, JSON.Coded {
        public var mode: Vercel.Cancellation.Mode
        @Named("requestedAt")
        public var requestedAt: Double
        @Named("requestedBy")
        public var requestedBy: Vercel.RequestedBy
        @Named("raisedToStop")
        public var raisedToStop: Vercel.Cancellation.RaisedToStop?

        public init(mode: Vercel.Cancellation.Mode, requestedAt: Double, requestedBy: Vercel.RequestedBy, raisedToStop: Vercel.Cancellation.RaisedToStop? = nil) {
            self.mode = mode
            self.requestedAt = requestedAt
            self.requestedBy = requestedBy
            self.raisedToStop = raisedToStop
        }
    }
}

extension Vercel.Cancellation.Mode {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("cancel")].contains(json) { return .cancel(try String.coder.parse(json: json)) }
                if json.isString && [.string("stop")].contains(json) { return .stop(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cancel(let value): try String.coder.json(value)
                case .stop(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Cancellation {
    public enum Mode: Hashable, Sendable, JSON.Coded {
        indirect case cancel(String)
        indirect case stop(String)
        case other(JSON)
    }
}

extension Vercel.Cancellation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RaisedToStop: Hashable, Sendable, JSON.Coded {
        @Named("raisedAt")
        public var raisedAt: Double
        @Named("raisedBy")
        public var raisedBy: Vercel.RequestedBy

        public init(raisedAt: Double, raisedBy: Vercel.RequestedBy) {
            self.raisedAt = raisedAt
            self.raisedBy = raisedBy
        }
    }
}
