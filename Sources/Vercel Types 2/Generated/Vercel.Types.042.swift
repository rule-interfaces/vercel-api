public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Routing: Hashable, Sendable, JSON.Coded {
        public var paths: [String]
        public var flag: String?
        public var group: String?

        public init(paths: [String], flag: String? = nil, group: String? = nil) {
            self.paths = paths
            self.flag = flag
            self.group = group
        }
    }
}
