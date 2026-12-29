import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_4

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollbackDescription: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var description: String
        public var principal: Vercel.Creator4?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(createdAt: Double, description: String, principal: Vercel.Creator4? = nil, userId: String? = nil, username: String? = nil) {
            self.createdAt = createdAt
            self.description = description
            self.principal = principal
            self.userId = userId
            self.username = username
        }
    }
}
