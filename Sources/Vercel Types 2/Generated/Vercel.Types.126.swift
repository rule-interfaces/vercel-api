import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxForwardRule: Hashable, Sendable, JSON.Coded {
        public var domain: String
        @Named("forwardURL")
        public var forwardUrl: String
        @Named("matchDimensions")
        public var matchDimensions: [String]?

        public init(domain: String, forwardUrl: String, matchDimensions: [String]? = nil) {
            self.domain = domain
            self.forwardUrl = forwardUrl
            self.matchDimensions = matchDimensions
        }
    }
}
