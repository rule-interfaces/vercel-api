import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum ProtectionBypass2: Hashable, Sendable, JSON.Coded {
        indirect case shareableLink(Vercel.ProtectionBypass2.ShareableLink)
        indirect case user(Vercel.ProtectionBypass2.User)
        indirect case aliasProtectionOverride(Vercel.ProtectionBypass2.AliasProtectionOverride)
        indirect case emailInvite(Vercel.ProtectionBypass2.EmailInvite)
        case other(JSON)
    }
}

extension Vercel.ProtectionBypass2.ShareableLink.Scope {
    public var description: String { rawValue }
}

extension Vercel.ProtectionBypass2.ShareableLink {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shareableLink = "shareable-link"
    }
}

extension Vercel.ProtectionBypass2.User.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "granted": .granted
            case "requested": .requested
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .granted: "granted"
        case .requested: "requested"
        case .other(let value): value
        }
    }
}

extension Vercel.ProtectionBypass2.User.Scope {
    public var description: String { rawValue }
}

extension Vercel.ProtectionBypass2.User {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case granted
        case requested
        case other(String)
    }
}

extension Vercel.ProtectionBypass2.User {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Vercel.ProtectionBypass2.AliasProtectionOverride.Scope {
    public var description: String { rawValue }
}

extension Vercel.ProtectionBypass2.AliasProtectionOverride {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aliasProtectionOverride = "alias-protection-override"
    }
}

extension Vercel.ProtectionBypass2.EmailInvite.Scope {
    public var description: String { rawValue }
}

extension Vercel.ProtectionBypass2.EmailInvite {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailInvite = "email_invite"
    }
}

extension Vercel.ProtectionBypass2 {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["scope"] == .string("user") { return .user(try Vercel.ProtectionBypass2.User.coder.parse(json: json)) }
                if json.isObject && json["scope"] == .string("email_invite") { return .emailInvite(try Vercel.ProtectionBypass2.EmailInvite.coder.parse(json: json)) }
                if json.isObject && json["scope"] == .string("shareable-link") { return .shareableLink(try Vercel.ProtectionBypass2.ShareableLink.coder.parse(json: json)) }
                if json.isObject && json["scope"] == .string("alias-protection-override") {
                    return .aliasProtectionOverride(try Vercel.ProtectionBypass2.AliasProtectionOverride.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .shareableLink(let value): try Vercel.ProtectionBypass2.ShareableLink.coder.json(value)
                case .user(let value): try Vercel.ProtectionBypass2.User.coder.json(value)
                case .aliasProtectionOverride(let value): try Vercel.ProtectionBypass2.AliasProtectionOverride.coder.json(value)
                case .emailInvite(let value): try Vercel.ProtectionBypass2.EmailInvite.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.ProtectionBypass2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShareableLink: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public let scope: Vercel.ProtectionBypass2.ShareableLink.Scope
        public var expires: Double?

        public init(createdAt: Double, createdBy: String, expires: Double? = nil) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.expires = expires
            self.scope = .shareableLink
        }

        private init(createdAt: Double, createdBy: String, scope: Vercel.ProtectionBypass2.ShareableLink.Scope, expires: Double?) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = scope
            self.expires = expires
        }
    }
}

extension Vercel.ProtectionBypass2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var access: Vercel.ProtectionBypass2.User.Access
        @Named("createdAt")
        public var createdAt: Double
        @Named("lastUpdatedAt")
        public var lastUpdatedAt: Double
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String
        public let scope: Vercel.ProtectionBypass2.User.Scope

        public init(access: Vercel.ProtectionBypass2.User.Access, createdAt: Double, lastUpdatedAt: Double, lastUpdatedBy: String) {
            self.access = access
            self.createdAt = createdAt
            self.lastUpdatedAt = lastUpdatedAt
            self.lastUpdatedBy = lastUpdatedBy
            self.scope = .user
        }

        private init(access: Vercel.ProtectionBypass2.User.Access, createdAt: Double, lastUpdatedAt: Double, lastUpdatedBy: String, scope: Vercel.ProtectionBypass2.User.Scope) {
            self.access = access
            self.createdAt = createdAt
            self.lastUpdatedAt = lastUpdatedAt
            self.lastUpdatedBy = lastUpdatedBy
            self.scope = scope
        }
    }
}

extension Vercel.ProtectionBypass2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AliasProtectionOverride: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public let scope: Vercel.ProtectionBypass2.AliasProtectionOverride.Scope

        public init(createdAt: Double, createdBy: String) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = .aliasProtectionOverride
        }

        private init(createdAt: Double, createdBy: String, scope: Vercel.ProtectionBypass2.AliasProtectionOverride.Scope) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = scope
        }
    }
}

extension Vercel.ProtectionBypass2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailInvite: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("lastUpdatedAt")
        public var lastUpdatedAt: Double
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String
        public let scope: Vercel.ProtectionBypass2.EmailInvite.Scope

        public init(createdAt: Double, lastUpdatedAt: Double, lastUpdatedBy: String) {
            self.createdAt = createdAt
            self.lastUpdatedAt = lastUpdatedAt
            self.lastUpdatedBy = lastUpdatedBy
            self.scope = .emailInvite
        }

        private init(createdAt: Double, lastUpdatedAt: Double, lastUpdatedBy: String, scope: Vercel.ProtectionBypass2.EmailInvite.Scope) {
            self.createdAt = createdAt
            self.lastUpdatedAt = lastUpdatedAt
            self.lastUpdatedBy = lastUpdatedBy
            self.scope = scope
        }
    }
}
