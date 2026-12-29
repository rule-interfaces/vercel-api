public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildQueue: Hashable, Sendable, JSON.Coded {
        public var configuration: Vercel.BuildQueue.Configuration?

        public init(configuration: Vercel.BuildQueue.Configuration? = nil) {
            self.configuration = configuration
        }
    }
}

extension Vercel.BuildQueue.Configuration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SKIP_NAMESPACE_QUEUE": .skipNamespaceQueue
            case "WAIT_FOR_NAMESPACE_QUEUE": .waitForNamespaceQueue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .skipNamespaceQueue: "SKIP_NAMESPACE_QUEUE"
        case .waitForNamespaceQueue: "WAIT_FOR_NAMESPACE_QUEUE"
        case .other(let value): value
        }
    }
}

extension Vercel.BuildQueue {
    public enum Configuration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skipNamespaceQueue
        case waitForNamespaceQueue
        case other(String)
    }
}
