public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lines: Hashable, Sendable, JSON.Coded {
        public var level: String
        public var timestamp: Double
        public var message: String

        public init(level: String, timestamp: Double, message: String) {
            self.level = level
            self.timestamp = timestamp
            self.message = message
        }
    }
}
