public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitMetadata: Hashable, Sendable, JSON.Coded {
        public var author: Vercel.Author
        public var committer: Vercel.Author
        public var message: String

        public init(author: Vercel.Author, committer: Vercel.Author, message: String) {
            self.author = author
            self.committer = committer
            self.message = message
        }
    }
}
