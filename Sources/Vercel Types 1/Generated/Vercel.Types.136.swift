import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var reason: String?
        @Named("rewriteModel")
        public var rewriteModel: String?

        public init(reason: String? = nil, rewriteModel: String? = nil) {
            self.reason = reason
            self.rewriteModel = rewriteModel
        }
    }
}
