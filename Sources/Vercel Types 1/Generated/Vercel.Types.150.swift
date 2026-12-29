import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeadInfo4: Hashable, Sendable, JSON.Coded {
        public var owner: String
        @Named("ownerId")
        public var ownerId: String
        public var ref: String
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public var sha: String

        public init(owner: String, ownerId: String, ref: String, repo: String, repoId: String, sha: String) {
            self.owner = owner
            self.ownerId = ownerId
            self.ref = ref
            self.repo = repo
            self.repoId = repoId
            self.sha = sha
        }
    }
}
