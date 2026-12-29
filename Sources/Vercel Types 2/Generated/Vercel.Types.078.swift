public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Managed: Hashable, Sendable, JSON.Coded {
        public var sync: Bool?

        public init(sync: Bool? = nil) {
            self.sync = sync
        }
    }
}
