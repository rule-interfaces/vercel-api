import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthUserLimited: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var id: String
        public let limited: Vercel.AuthUserLimited.Limited
        public var username: String
        public var avatar: String?
        @Named("defaultTeamId")
        public var defaultTeamId: String?
        @Named("isEnterpriseManaged")
        public var isEnterpriseManaged: Bool?
        public var name: String?
        @Named("shouldShowEnterpriseManagedWelcome")
        public var shouldShowEnterpriseManagedWelcome: Bool?

        public init(
            email: String,
            id: String,
            username: String,
            avatar: String? = nil,
            defaultTeamId: String? = nil,
            isEnterpriseManaged: Bool? = nil,
            name: String? = nil,
            shouldShowEnterpriseManagedWelcome: Bool? = nil
        ) {
            self.email = email
            self.id = id
            self.username = username
            self.avatar = avatar
            self.defaultTeamId = defaultTeamId
            self.isEnterpriseManaged = isEnterpriseManaged
            self.name = name
            self.shouldShowEnterpriseManagedWelcome = shouldShowEnterpriseManagedWelcome
            self.limited = .`true`
        }

        private init(
            email: String,
            id: String,
            limited: Vercel.AuthUserLimited.Limited,
            username: String,
            avatar: String?,
            defaultTeamId: String?,
            isEnterpriseManaged: Bool?,
            name: String?,
            shouldShowEnterpriseManagedWelcome: Bool?
        ) {
            self.email = email
            self.id = id
            self.limited = limited
            self.username = username
            self.avatar = avatar
            self.defaultTeamId = defaultTeamId
            self.isEnterpriseManaged = isEnterpriseManaged
            self.name = name
            self.shouldShowEnterpriseManagedWelcome = shouldShowEnterpriseManagedWelcome
        }
    }
}

extension Vercel.AuthUserLimited.Limited {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Vercel.AuthUserLimited {
    public enum Limited: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
