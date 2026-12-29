public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRules2: Hashable, Sendable, JSON.Coded {
        public var aiBots: Vercel.AiBots?
        public var botProtection: Vercel.AiBots?
        public var owasp: Vercel.AiBots?
        public var trafficSources: Vercel.AiBots?
        public var vercelRuleset: Vercel.AiBots?

        public init(aiBots: Vercel.AiBots? = nil, botProtection: Vercel.AiBots? = nil, owasp: Vercel.AiBots? = nil, trafficSources: Vercel.AiBots? = nil, vercelRuleset: Vercel.AiBots? = nil) {
            self.aiBots = aiBots
            self.botProtection = botProtection
            self.owasp = owasp
            self.trafficSources = trafficSources
            self.vercelRuleset = vercelRuleset
        }
    }
}
