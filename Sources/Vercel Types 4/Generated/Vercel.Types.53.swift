public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action3: Hashable, Sendable, JSON.Coded {
        public var mitigate: Vercel.Rulesets?

        public init(mitigate: Vercel.Rulesets? = nil) {
            self.mitigate = mitigate
        }
    }
}
