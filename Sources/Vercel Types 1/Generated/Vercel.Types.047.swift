import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Features: Hashable, Sendable, JSON.Coded {
        @Named("webAnalytics")
        public var webAnalytics: Bool?

        public init(webAnalytics: Bool? = nil) {
            self.webAnalytics = webAnalytics
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitComments: Hashable, Sendable, JSON.Coded {
        @Named("onCommit")
        public var onCommit: Bool
        @Named("onPullRequest")
        public var onPullRequest: Bool

        public init(onCommit: Bool, onPullRequest: Bool) {
            self.onCommit = onCommit
            self.onPullRequest = onPullRequest
        }
    }
}
