import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action2: Hashable, Sendable, JSON.Coded {
        @Named("rewriteModel")
        public var rewriteModel: String?
        public var reason: String?

        public init(rewriteModel: String? = nil, reason: String? = nil) {
            self.rewriteModel = rewriteModel
            self.reason = reason
        }
    }
}
