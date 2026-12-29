public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRules: Hashable, Sendable, JSON.Coded {
        public var aiBots: Vercel.RuleGroups
        public var botFilter: Vercel.RuleGroups
        public var owasp: Vercel.RuleGroups
        public var trafficSources: Vercel.RuleGroups
        public var vercelRuleset: Vercel.RuleGroups

        public init(aiBots: Vercel.RuleGroups, botFilter: Vercel.RuleGroups, owasp: Vercel.RuleGroups, trafficSources: Vercel.RuleGroups, vercelRuleset: Vercel.RuleGroups) {
            self.aiBots = aiBots
            self.botFilter = botFilter
            self.owasp = owasp
            self.trafficSources = trafficSources
            self.vercelRuleset = vercelRuleset
        }
    }
}
