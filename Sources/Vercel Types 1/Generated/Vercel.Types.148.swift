import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeadInfo: Hashable, Sendable, JSON.Coded {
        public var owner: String
        public var ref: String
        @Named("repoUuid")
        public var repoUuid: String
        public var sha: String
        public var slug: String

        public init(owner: String, ref: String, repoUuid: String, sha: String, slug: String) {
            self.owner = owner
            self.ref = ref
            self.repoUuid = repoUuid
            self.sha = sha
            self.slug = slug
        }
    }
}
