public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OldOptionsAllowlist: Hashable, Sendable, JSON.Coded {
        public var paths: [Vercel.OldOptionsAllowlist.Paths]

        public init(paths: [Vercel.OldOptionsAllowlist.Paths]) {
            self.paths = paths
        }
    }
}

extension Vercel.OldOptionsAllowlist {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Paths: Hashable, Sendable, JSON.Coded {
        public var value: String

        public init(value: String) {
            self.value = value
        }
    }
}
