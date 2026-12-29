public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake)
    public struct ConnectPagination: Hashable, Sendable, JSON.Coded {
        public var next: String?

        public init(next: String? = nil) {
            self.next = next
        }
    }
}
