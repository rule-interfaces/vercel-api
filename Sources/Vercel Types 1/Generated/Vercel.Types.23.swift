import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthToken: Hashable, Sendable, JSON.Coded {
        @Named("activeAt")
        public var activeAt: Double
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var kind: Vercel.AuthToken.Kind
        public var name: String
        public var type: String
        @Named("expiresAt")
        public var expiresAt: Double?
        @Named("leakedAt")
        public var leakedAt: Double?
        @Named("leakedUrl")
        public var leakedUrl: String?
        @Named("organizationId")
        public var organizationId: String?
        public var origin: String?
        public var prefix: String?
        @Named("revokedAt")
        public var revokedAt: Double?
        public var scopes: [Vercel.AuthToken.Scopes]?
        public var suffix: String?

        public init(
            activeAt: Double,
            createdAt: Double,
            id: String,
            kind: Vercel.AuthToken.Kind,
            name: String,
            type: String,
            expiresAt: Double? = nil,
            leakedAt: Double? = nil,
            leakedUrl: String? = nil,
            organizationId: String? = nil,
            origin: String? = nil,
            prefix: String? = nil,
            revokedAt: Double? = nil,
            scopes: [Vercel.AuthToken.Scopes]? = nil,
            suffix: String? = nil
        ) {
            self.activeAt = activeAt
            self.createdAt = createdAt
            self.id = id
            self.kind = kind
            self.name = name
            self.type = type
            self.expiresAt = expiresAt
            self.leakedAt = leakedAt
            self.leakedUrl = leakedUrl
            self.organizationId = organizationId
            self.origin = origin
            self.prefix = prefix
            self.revokedAt = revokedAt
            self.scopes = scopes
            self.suffix = suffix
        }
    }
}

extension Vercel.AuthToken.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "access-token": .accessToken
            case "app": .app
            case "other": .other
            case "sign-in-session": .signInSession
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessToken: "access-token"
        case .app: "app"
        case .other: "other"
        case .signInSession: "sign-in-session"
        case .otherValue(let value): value
        }
    }
}

extension Vercel.AuthToken.Scopes.User.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app": .app
            case "apple": .apple
            case "bitbucket": .bitbucket
            case "chatgpt": .chatgpt
            case "claude": .claude
            case "email": .email
            case "emu": .emu
            case "github": .github
            case "github-webhook": .githubWebhook
            case "gitlab": .gitlab
            case "google": .google
            case "invite": .invite
            case "manual": .manual
            case "otp": .otp
            case "passkey": .passkey
            case "saml": .saml
            case "sms": .sms
            case "token-exchange-oidc": .tokenExchangeOidc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "app"
        case .apple: "apple"
        case .bitbucket: "bitbucket"
        case .chatgpt: "chatgpt"
        case .claude: "claude"
        case .email: "email"
        case .emu: "emu"
        case .github: "github"
        case .githubWebhook: "github-webhook"
        case .gitlab: "gitlab"
        case .google: "google"
        case .invite: "invite"
        case .manual: "manual"
        case .otp: "otp"
        case .passkey: "passkey"
        case .saml: "saml"
        case .sms: "sms"
        case .tokenExchangeOidc: "token-exchange-oidc"
        case .other(let value): value
        }
    }
}

extension Vercel.AuthToken.Scopes.User.Sudo.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email-otp": .emailOtp
            case "otp": .otp
            case "recovery-code": .recoveryCode
            case "totp": .totp
            case "webauthn": .webauthn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .emailOtp: "email-otp"
        case .otp: "otp"
        case .recoveryCode: "recovery-code"
        case .totp: "totp"
        case .webauthn: "webauthn"
        case .other(let value): value
        }
    }
}

extension Vercel.AuthToken.Scopes.User.Sudo {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emailOtp
        case otp
        case recoveryCode
        case totp
        case webauthn
        case other(String)
    }
}

extension Vercel.AuthToken.Scopes.User.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.AuthToken.Scopes.User {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case apple
        case bitbucket
        case chatgpt
        case claude
        case email
        case emu
        case github
        case githubWebhook
        case gitlab
        case google
        case invite
        case manual
        case otp
        case passkey
        case saml
        case sms
        case tokenExchangeOidc
        case other(String)
    }
}

extension Vercel.AuthToken.Scopes.User {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sudo: Hashable, Sendable, JSON.Coded {
        @Named("expiresAt")
        public var expiresAt: Double
        public var origin: Vercel.AuthToken.Scopes.User.Sudo.Origin
        public var email: String?
        @Named("verifiedAt")
        public var verifiedAt: Double?

        public init(expiresAt: Double, origin: Vercel.AuthToken.Scopes.User.Sudo.Origin, email: String? = nil, verifiedAt: Double? = nil) {
            self.expiresAt = expiresAt
            self.origin = origin
            self.email = email
            self.verifiedAt = verifiedAt
        }
    }
}

extension Vercel.AuthToken.Scopes.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Vercel.AuthToken.Scopes.Team.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app": .app
            case "apple": .apple
            case "bitbucket": .bitbucket
            case "chatgpt": .chatgpt
            case "claude": .claude
            case "email": .email
            case "emu": .emu
            case "github": .github
            case "github-webhook": .githubWebhook
            case "gitlab": .gitlab
            case "google": .google
            case "invite": .invite
            case "manual": .manual
            case "otp": .otp
            case "passkey": .passkey
            case "saml": .saml
            case "sms": .sms
            case "token-exchange-oidc": .tokenExchangeOidc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "app"
        case .apple: "apple"
        case .bitbucket: "bitbucket"
        case .chatgpt: "chatgpt"
        case .claude: "claude"
        case .email: "email"
        case .emu: "emu"
        case .github: "github"
        case .githubWebhook: "github-webhook"
        case .gitlab: "gitlab"
        case .google: "google"
        case .invite: "invite"
        case .manual: "manual"
        case .otp: "otp"
        case .passkey: "passkey"
        case .saml: "saml"
        case .sms: "sms"
        case .tokenExchangeOidc: "token-exchange-oidc"
        case .other(let value): value
        }
    }
}

extension Vercel.AuthToken.Scopes.Team.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.AuthToken.Scopes.Team {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case apple
        case bitbucket
        case chatgpt
        case claude
        case email
        case emu
        case github
        case githubWebhook
        case gitlab
        case google
        case invite
        case manual
        case otp
        case passkey
        case saml
        case sms
        case tokenExchangeOidc
        case other(String)
    }
}

extension Vercel.AuthToken.Scopes.Team {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}

extension Vercel.AuthToken.Scopes {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("team") { return .team(try Vercel.AuthToken.Scopes.Team.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("user") { return .user(try Vercel.AuthToken.Scopes.User.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try Vercel.AuthToken.Scopes.User.coder.json(value)
                case .team(let value): try Vercel.AuthToken.Scopes.Team.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.AuthToken.Scopes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public let type: Vercel.AuthToken.Scopes.User.TypeValue
        @Named("expiresAt")
        public var expiresAt: Double?
        @Named("lastAuthenticatedAt")
        public var lastAuthenticatedAt: Double?
        public var origin: Vercel.AuthToken.Scopes.User.Origin?
        public var sudo: Vercel.AuthToken.Scopes.User.Sudo?

        public init(
            createdAt: Double,
            expiresAt: Double? = nil,
            lastAuthenticatedAt: Double? = nil,
            origin: Vercel.AuthToken.Scopes.User.Origin? = nil,
            sudo: Vercel.AuthToken.Scopes.User.Sudo? = nil
        ) {
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.lastAuthenticatedAt = lastAuthenticatedAt
            self.origin = origin
            self.sudo = sudo
            self.type = .user
        }

        private init(
            createdAt: Double,
            type: Vercel.AuthToken.Scopes.User.TypeValue,
            expiresAt: Double?,
            lastAuthenticatedAt: Double?,
            origin: Vercel.AuthToken.Scopes.User.Origin?,
            sudo: Vercel.AuthToken.Scopes.User.Sudo?
        ) {
            self.createdAt = createdAt
            self.type = type
            self.expiresAt = expiresAt
            self.lastAuthenticatedAt = lastAuthenticatedAt
            self.origin = origin
            self.sudo = sudo
        }
    }
}

extension Vercel.AuthToken.Scopes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Team: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("teamId")
        public var teamId: String
        public let type: Vercel.AuthToken.Scopes.Team.TypeValue
        @Named("expiresAt")
        public var expiresAt: Double?
        @Named("lastAuthenticatedAt")
        public var lastAuthenticatedAt: Double?
        public var origin: Vercel.AuthToken.Scopes.Team.Origin?

        public init(createdAt: Double, teamId: String, expiresAt: Double? = nil, lastAuthenticatedAt: Double? = nil, origin: Vercel.AuthToken.Scopes.Team.Origin? = nil) {
            self.createdAt = createdAt
            self.teamId = teamId
            self.expiresAt = expiresAt
            self.lastAuthenticatedAt = lastAuthenticatedAt
            self.origin = origin
            self.type = .team
        }

        private init(createdAt: Double, teamId: String, type: Vercel.AuthToken.Scopes.Team.TypeValue, expiresAt: Double?, lastAuthenticatedAt: Double?, origin: Vercel.AuthToken.Scopes.Team.Origin?) {
            self.createdAt = createdAt
            self.teamId = teamId
            self.type = type
            self.expiresAt = expiresAt
            self.lastAuthenticatedAt = lastAuthenticatedAt
            self.origin = origin
        }
    }
}

extension Vercel.AuthToken {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessToken
        case app
        case other
        case signInSession
        case otherValue(String)
    }
}

extension Vercel.AuthToken {
    public enum Scopes: Hashable, Sendable, JSON.Coded {
        indirect case user(Vercel.AuthToken.Scopes.User)
        indirect case team(Vercel.AuthToken.Scopes.Team)
        case other(JSON)
    }
}
