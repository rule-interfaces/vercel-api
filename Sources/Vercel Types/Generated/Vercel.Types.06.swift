public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake)
    public struct GetSecurityFirewallConfigReply: Hashable, Sendable, JSON.Coded {
        public var versions: [Vercel.Versions]
        public var active: Vercel.Active?
        public var draft: Vercel.Active?

        @inline(never)
        public init(versions: [Vercel.Versions], active: Vercel.Active? = nil, draft: Vercel.Active? = nil) {
            self.versions = versions
            self.active = active
            self.draft = draft
        }
    }
}
