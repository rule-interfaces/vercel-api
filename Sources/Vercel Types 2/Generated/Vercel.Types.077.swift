public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var cidrs: [String]?
        public var domains: [String]?

        public init(cidrs: [String]? = nil, domains: [String]? = nil) {
            self.cidrs = cidrs
            self.domains = domains
        }
    }
}
