import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lambdas: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var output: [Vercel.Lambdas.Output]
        @Named("createdAt")
        public var createdAt: Double?
        public var entrypoint: String?
        @Named("readyState")
        public var readyState: Vercel.Lambdas.ReadyState?
        @Named("readyStateAt")
        public var readyStateAt: Double?

        public init(id: String, output: [Vercel.Lambdas.Output], createdAt: Double? = nil, entrypoint: String? = nil, readyState: Vercel.Lambdas.ReadyState? = nil, readyStateAt: Double? = nil) {
            self.id = id
            self.output = output
            self.createdAt = createdAt
            self.entrypoint = entrypoint
            self.readyState = readyState
            self.readyStateAt = readyStateAt
        }
    }
}

extension Vercel.Lambdas.ReadyState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUILDING": .building
            case "ERROR": .error
            case "INITIALIZING": .initializing
            case "READY": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .building: "BUILDING"
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension Vercel.Lambdas {
    public enum ReadyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case building
        case error
        case initializing
        case ready
        case other(String)
    }
}

extension Vercel.Lambdas {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        @Named("functionName")
        public var functionName: String
        public var path: String

        public init(functionName: String, path: String) {
            self.functionName = functionName
            self.path = path
        }
    }
}
