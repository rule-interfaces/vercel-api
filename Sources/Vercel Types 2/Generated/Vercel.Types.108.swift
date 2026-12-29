public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next14: Hashable, Sendable, JSON.Coded {
        public var connections: Double

        public init(connections: Double) {
            self.connections = connections
        }
    }
}
