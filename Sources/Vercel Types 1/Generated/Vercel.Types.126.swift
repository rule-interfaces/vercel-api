import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator3: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var uid: String
        public var username: String
        @Named("githubLogin")
        public var githubLogin: String?
        @Named("gitlabLogin")
        public var gitlabLogin: String?

        public init(email: String, uid: String, username: String, githubLogin: String? = nil, gitlabLogin: String? = nil) {
            self.email = email
            self.uid = uid
            self.username = username
            self.githubLogin = githubLogin
            self.gitlabLogin = gitlabLogin
        }
    }
}
