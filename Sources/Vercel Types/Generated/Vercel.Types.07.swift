public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutFirewallConfigReply: Hashable, Sendable, JSON.Coded {
        public var active: Vercel.Versions

        @inline(never)
        public init(active: Vercel.Versions) {
            self.active = active
        }
    }
}
