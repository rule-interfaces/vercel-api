public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Changes: Hashable, Sendable, JSON.Coded {
        public var creator: Vercel.Creator5?

        public init(creator: Vercel.Creator5? = nil) {
            self.creator = creator
        }
    }
}
