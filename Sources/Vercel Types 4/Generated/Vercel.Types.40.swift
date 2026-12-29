import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLimited: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("directorySyncSource")
        public var directorySyncSource: Vercel.TeamLimited.DirectorySyncSource
        public var id: String
        public let limited: Vercel.TeamLimited.Limited
        @Named("limitedBy")
        public var limitedBy: [Vercel.TeamLimited.LimitedBy]
        public var slug: String
        public var avatar: String?
        @Named("directorySyncType")
        public var directorySyncType: String?
        public var membership: Vercel.Membership?
        public var name: String?
        @Named("orgRootTeamId")
        public var orgRootTeamId: String?
        @Named("parentId")
        public var parentId: String?
        public var saml: Vercel.TeamLimited.Saml?

        @inline(never)
        public init(
            createdAt: Double,
            directorySyncSource: Vercel.TeamLimited.DirectorySyncSource,
            id: String,
            limitedBy: [Vercel.TeamLimited.LimitedBy],
            slug: String,
            avatar: String? = nil,
            directorySyncType: String? = nil,
            membership: Vercel.Membership? = nil,
            name: String? = nil,
            orgRootTeamId: String? = nil,
            parentId: String? = nil,
            saml: Vercel.TeamLimited.Saml? = nil
        ) {
            self.createdAt = createdAt
            self.directorySyncSource = directorySyncSource
            self.id = id
            self.limitedBy = limitedBy
            self.slug = slug
            self.avatar = avatar
            self.directorySyncType = directorySyncType
            self.membership = membership
            self.name = name
            self.orgRootTeamId = orgRootTeamId
            self.parentId = parentId
            self.saml = saml
            self.limited = .`true`
        }

        private init(
            createdAt: Double,
            directorySyncSource: Vercel.TeamLimited.DirectorySyncSource,
            id: String,
            limited: Vercel.TeamLimited.Limited,
            limitedBy: [Vercel.TeamLimited.LimitedBy],
            slug: String,
            avatar: String?,
            directorySyncType: String?,
            membership: Vercel.Membership?,
            name: String?,
            orgRootTeamId: String?,
            parentId: String?,
            saml: Vercel.TeamLimited.Saml?
        ) {
            self.createdAt = createdAt
            self.directorySyncSource = directorySyncSource
            self.id = id
            self.limited = limited
            self.limitedBy = limitedBy
            self.slug = slug
            self.avatar = avatar
            self.directorySyncType = directorySyncType
            self.membership = membership
            self.name = name
            self.orgRootTeamId = orgRootTeamId
            self.parentId = parentId
            self.saml = saml
        }
    }
}

extension Vercel.TeamLimited.DirectorySyncSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "organization": .organization
            case "team": .team
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .organization: "organization"
        case .team: "team"
        case .other(let value): value
        }
    }
}

extension Vercel.TeamLimited.Limited {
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

extension Vercel.TeamLimited.LimitedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invalidated": .invalidated
            case "mfa": .mfa
            case "scope": .scope
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invalidated: "invalidated"
        case .mfa: "mfa"
        case .scope: "scope"
        case .other(let value): value
        }
    }
}

extension Vercel.TeamLimited {
    public enum DirectorySyncSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case organization
        case team
        case other(String)
    }
}

extension Vercel.TeamLimited {
    public enum Limited: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Vercel.TeamLimited {
    public enum LimitedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalidated
        case mfa
        case scope
        case other(String)
    }
}

extension Vercel.TeamLimited {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Saml: Hashable, Sendable, JSON.Coded {
        public var enforced: Bool
        public var connection: Vercel.Connection?
        public var directory: Vercel.Directory?

        public init(enforced: Bool, connection: Vercel.Connection? = nil, directory: Vercel.Directory? = nil) {
            self.enforced = enforced
            self.connection = connection
            self.directory = directory
        }
    }
}
