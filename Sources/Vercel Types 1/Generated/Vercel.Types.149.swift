import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeadInfo2: Hashable, Sendable, JSON.Coded {
        public var org: String
        public var ref: String
        public var repo: String
        @Named("repoId")
        public var repoId: Double
        public var sha: String

        public init(org: String, ref: String, repo: String, repoId: Double, sha: String) {
            self.org = org
            self.ref = ref
            self.repo = repo
            self.repoId = repoId
            self.sha = sha
        }
    }
}
