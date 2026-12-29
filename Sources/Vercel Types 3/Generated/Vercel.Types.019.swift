public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var creator: Vercel.Project?

        public init(creator: Vercel.Project? = nil) {
            self.creator = creator
        }
    }
}
