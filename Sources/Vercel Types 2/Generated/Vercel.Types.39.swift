import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxInjectionRule: Hashable, Sendable, JSON.Coded {
        public var domain: String
        @Named("headerNames")
        public var headerNames: [String]?
        @Named("matchDimensions")
        public var matchDimensions: [String]?

        public init(domain: String, headerNames: [String]? = nil, matchDimensions: [String]? = nil) {
            self.domain = domain
            self.headerNames = headerNames
            self.matchDimensions = matchDimensions
        }
    }
}
