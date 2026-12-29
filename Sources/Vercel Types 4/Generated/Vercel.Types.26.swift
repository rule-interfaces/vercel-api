import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VcrRepositoryPermissionList: Hashable, Sendable, JSON.Coded {
        public var permissions: [Vercel.VcrRepositoryPermission]
        @Named("nextCursor")
        public var nextCursor: String?

        public init(permissions: [Vercel.VcrRepositoryPermission], nextCursor: String? = nil) {
            self.permissions = permissions
            self.nextCursor = nextCursor
        }
    }
}
