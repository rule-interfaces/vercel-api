import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Router: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("displayName")
        public var displayName: String?
        @Named("memberCount")
        public var memberCount: Double?

        public init(id: String, displayName: String? = nil, memberCount: Double? = nil) {
            self.id = id
            self.displayName = displayName
            self.memberCount = memberCount
        }
    }
}
