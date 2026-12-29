public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value2: Hashable, Sendable, JSON.Coded {
        public var eq: String

        public init(eq: String) {
            self.eq = eq
        }
    }
}
