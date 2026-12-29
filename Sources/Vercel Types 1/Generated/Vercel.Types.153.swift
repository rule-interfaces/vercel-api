import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoRouter: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("memberCount")
        public var memberCount: Double?

        public init(id: String, memberCount: Double? = nil) {
            self.id = id
            self.memberCount = memberCount
        }
    }
}
