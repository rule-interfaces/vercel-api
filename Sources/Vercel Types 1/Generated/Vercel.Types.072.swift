public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeChannels: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lint: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}
