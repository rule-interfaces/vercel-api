public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryString: Hashable, Sendable, JSON.Coded {
        public var key: Vercel.PathValue?
        public var value: Vercel.PathValue?

        public init(key: Vercel.PathValue? = nil, value: Vercel.PathValue? = nil) {
            self.key = key
            self.value = value
        }
    }
}
