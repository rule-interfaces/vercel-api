import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxResponseRule: Hashable, Sendable, JSON.Coded {
        public var domain: String
        @Named("statusCode")
        public var statusCode: Double
        @Named("matchDimensions")
        public var matchDimensions: [String]?

        public init(domain: String, statusCode: Double, matchDimensions: [String]? = nil) {
            self.domain = domain
            self.statusCode = statusCode
            self.matchDimensions = matchDimensions
        }
    }
}
