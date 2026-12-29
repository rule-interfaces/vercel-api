public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}
