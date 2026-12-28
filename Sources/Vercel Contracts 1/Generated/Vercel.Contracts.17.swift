import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts1.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TrustedSources: TrustedSources.Interface, Sendable {
        public protocol Interface {
            func list(idOrName: String, _ query: VercelContracts1.V1.Projects.TrustedSources.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.TrustedSources.Reply.List
            func update(
                idOrName: String,
                _ query: VercelContracts1.V1.Projects.TrustedSources.Request.UpdateQuery,
                _ request: VercelContracts1.V1.Projects.TrustedSources.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.TrustedSources.Reply.Update
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources: HTTP.Interface {}

extension VercelContracts1.V1.Projects.TrustedSources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "trusted-sources"
        HTTP.Query.form(VercelContracts1.V1.Projects.TrustedSources.Request.ListQuery.self)
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.idOrName
        "trusted-sources"
        HTTP.Query.form(VercelContracts1.V1.Projects.TrustedSources.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Projects.TrustedSources.Request.Update.self)
    }
}

extension VercelContracts1.V1.Projects.TrustedSources {
    public enum Request {}
}

extension VercelContracts1.V1.Projects.TrustedSources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Request {
    @Coded(keys: .snake)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("trustedSources")
        public var trustedSources: VercelContracts1.V1.Projects.TrustedSources.Request.Update.TrustedSources?

        public init(trustedSources: VercelContracts1.V1.Projects.TrustedSources.Request.Update.TrustedSources? = nil) {
            self.trustedSources = trustedSources
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources {
    public enum Reply {}
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply {
    @Coded(keys: .snake)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("trustedSources")
        public var trustedSources: VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources?

        public init(trustedSources: VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources? = nil) {
            self.trustedSources = trustedSources
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply {
    @Coded(keys: .snake)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("trustedSources")
        public var trustedSources: VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources?

        public init(trustedSources: VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources? = nil) {
            self.trustedSources = trustedSources
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.OidcProviders.To.AllCustom2.Preset {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.OidcProviders.To.AllCustom2 {
    public enum Preset: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allCustom = "all-custom"
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.OidcProviders.To {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["preset"] == .string("all-custom") {
                    return .allCustom2(try VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.OidcProviders.To.AllCustom2.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["slugs"]) {
                    return .allCustom(try VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.OidcProviders.To.AllCustom.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allCustom(let value): try VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.OidcProviders.To.AllCustom.coder.json(value)
                case .allCustom2(let value): try VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.OidcProviders.To.AllCustom2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.OidcProviders.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom: Hashable, Sendable, JSON.Coded {
        public var slugs: [String]
        public var preset: String?

        public init(slugs: [String], preset: String? = nil) {
            self.slugs = slugs
            self.preset = preset
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.OidcProviders.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom2: Hashable, Sendable, JSON.Coded {
        public let preset: VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.OidcProviders.To.AllCustom2.Preset
        public var slugs: [String]?

        public init(slugs: [String]? = nil) {
            self.slugs = slugs
            self.preset = .allCustom
        }

        private init(preset: VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.OidcProviders.To.AllCustom2.Preset, slugs: [String]?) {
            self.preset = preset
            self.slugs = slugs
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.OidcProviders {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case allCustom(VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.OidcProviders.To.AllCustom)
        indirect case allCustom2(VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.OidcProviders.To.AllCustom2)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.From.AllCustom2.Preset {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.From.AllCustom2 {
    public enum Preset: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allCustom = "all-custom"
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.From {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["preset"] == .string("all-custom") {
                    return .allCustom2(try VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.From.AllCustom2.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["slugs"]) {
                    return .allCustom(try VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.From.AllCustom.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allCustom(let value): try VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.From.AllCustom.coder.json(value)
                case .allCustom2(let value): try VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.From.AllCustom2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.From {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom: Hashable, Sendable, JSON.Coded {
        public var slugs: [String]
        public var preset: String?

        public init(slugs: [String], preset: String? = nil) {
            self.slugs = slugs
            self.preset = preset
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.From {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom2: Hashable, Sendable, JSON.Coded {
        public let preset: VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.From.AllCustom2.Preset
        public var slugs: [String]?

        public init(slugs: [String]? = nil) {
            self.slugs = slugs
            self.preset = .allCustom
        }

        private init(preset: VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.From.AllCustom2.Preset, slugs: [String]?) {
            self.preset = preset
            self.slugs = slugs
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.To.AllCustom2.Preset {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.To.AllCustom2 {
    public enum Preset: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allCustom = "all-custom"
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.To {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["preset"] == .string("all-custom") {
                    return .allCustom2(try VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.To.AllCustom2.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["slugs"]) {
                    return .allCustom(try VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.To.AllCustom.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allCustom(let value): try VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.To.AllCustom.coder.json(value)
                case .allCustom2(let value): try VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.To.AllCustom2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom: Hashable, Sendable, JSON.Coded {
        public var slugs: [String]
        public var preset: String?

        public init(slugs: [String], preset: String? = nil) {
            self.slugs = slugs
            self.preset = preset
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom2: Hashable, Sendable, JSON.Coded {
        public let preset: VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.To.AllCustom2.Preset
        public var slugs: [String]?

        public init(slugs: [String]? = nil) {
            self.slugs = slugs
            self.preset = .allCustom
        }

        private init(preset: VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.To.AllCustom2.Preset, slugs: [String]?) {
            self.preset = preset
            self.slugs = slugs
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow {
    public enum From: Hashable, Sendable, JSON.Coded {
        indirect case allCustom(VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.From.AllCustom)
        indirect case allCustom2(VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.From.AllCustom2)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case allCustom(VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.To.AllCustom)
        indirect case allCustom2(VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.To.AllCustom2)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAllow: Hashable, Sendable, JSON.Coded {
        public var from: VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.From
        public var to: VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.To

        public init(
            from: VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.From,
            to: VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow.To
        ) {
            self.from = from
            self.to = to
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcProviders: Hashable, Sendable, JSON.Coded {
        public var to: VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.OidcProviders.To
        public var claims: [String: [String]]
        public var label: String?

        public init(to: VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.OidcProviders.To, claims: [String: [String]], label: String? = nil) {
            self.to = to
            self.claims = claims
            self.label = label
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        @Named("customAllow")
        public var customAllow: [VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow]?
        public var label: String?

        public init(customAllow: [VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects.CustomAllow]? = nil, label: String? = nil) {
            self.customAllow = customAllow
            self.label = label
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrustedSources: Hashable, Sendable, JSON.Coded {
        @Named("enableVercelCiSameRepository")
        public var enableVercelCiSameRepository: Bool?
        @Named("oidcProviders")
        public var oidcProviders: [String: [VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.OidcProviders]]?
        public var projects: [String: VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects]?

        public init(
            enableVercelCiSameRepository: Bool? = nil,
            oidcProviders: [String: [VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.OidcProviders]]? = nil,
            projects: [String: VercelContracts1.V1.Projects.TrustedSources.Reply.List.TrustedSources.Projects]? = nil
        ) {
            self.enableVercelCiSameRepository = enableVercelCiSameRepository
            self.oidcProviders = oidcProviders
            self.projects = projects
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Request.Update.TrustedSources.Projects.CustomAllow {
    @Coded(keys: .snake, nulls: .omitted)
    public struct To: Hashable, Sendable, JSON.Coded {
        public var slugs: [String]?
        public var preset: String?

        public init(slugs: [String]? = nil, preset: String? = nil) {
            self.slugs = slugs
            self.preset = preset
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Request.Update.TrustedSources.Projects.CustomAllow {
    @Coded(keys: .snake, nulls: .omitted)
    public struct From: Hashable, Sendable, JSON.Coded {
        public var slugs: [String]?
        public var preset: String?

        public init(slugs: [String]? = nil, preset: String? = nil) {
            self.slugs = slugs
            self.preset = preset
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Request.Update.TrustedSources.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAllow: Hashable, Sendable, JSON.Coded {
        public var to: VercelContracts1.V1.Projects.TrustedSources.Request.Update.TrustedSources.Projects.CustomAllow.To
        public var from: VercelContracts1.V1.Projects.TrustedSources.Request.Update.TrustedSources.Projects.CustomAllow.From

        public init(
            to: VercelContracts1.V1.Projects.TrustedSources.Request.Update.TrustedSources.Projects.CustomAllow.To,
            from: VercelContracts1.V1.Projects.TrustedSources.Request.Update.TrustedSources.Projects.CustomAllow.From
        ) {
            self.to = to
            self.from = from
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Request.Update.TrustedSources.OidcProviders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct To: Hashable, Sendable, JSON.Coded {
        public var slugs: [String]?
        public var preset: String?

        public init(slugs: [String]? = nil, preset: String? = nil) {
            self.slugs = slugs
            self.preset = preset
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Request.Update.TrustedSources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        public var label: String?
        @Named("customAllow")
        public var customAllow: [VercelContracts1.V1.Projects.TrustedSources.Request.Update.TrustedSources.Projects.CustomAllow]?

        public init(label: String? = nil, customAllow: [VercelContracts1.V1.Projects.TrustedSources.Request.Update.TrustedSources.Projects.CustomAllow]? = nil) {
            self.label = label
            self.customAllow = customAllow
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Request.Update.TrustedSources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcProviders: Hashable, Sendable, JSON.Coded {
        public var to: VercelContracts1.V1.Projects.TrustedSources.Request.Update.TrustedSources.OidcProviders.To
        public var claims: [String: [String]]
        public var label: String?

        public init(to: VercelContracts1.V1.Projects.TrustedSources.Request.Update.TrustedSources.OidcProviders.To, claims: [String: [String]], label: String? = nil) {
            self.to = to
            self.claims = claims
            self.label = label
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrustedSources: Hashable, Sendable, JSON.Coded {
        @Named("enableVercelCiSameRepository")
        public var enableVercelCiSameRepository: Bool?
        public var projects: [String: VercelContracts1.V1.Projects.TrustedSources.Request.Update.TrustedSources.Projects]?
        @Named("oidcProviders")
        public var oidcProviders: [String: [VercelContracts1.V1.Projects.TrustedSources.Request.Update.TrustedSources.OidcProviders]]?

        public init(
            enableVercelCiSameRepository: Bool? = nil,
            projects: [String: VercelContracts1.V1.Projects.TrustedSources.Request.Update.TrustedSources.Projects]? = nil,
            oidcProviders: [String: [VercelContracts1.V1.Projects.TrustedSources.Request.Update.TrustedSources.OidcProviders]]? = nil
        ) {
            self.enableVercelCiSameRepository = enableVercelCiSameRepository
            self.projects = projects
            self.oidcProviders = oidcProviders
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.OidcProviders.To.AllCustom2.Preset {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.OidcProviders.To.AllCustom2 {
    public enum Preset: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allCustom = "all-custom"
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.OidcProviders.To {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["preset"] == .string("all-custom") {
                    return .allCustom2(try VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.OidcProviders.To.AllCustom2.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["slugs"]) {
                    return .allCustom(try VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.OidcProviders.To.AllCustom.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allCustom(let value): try VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.OidcProviders.To.AllCustom.coder.json(value)
                case .allCustom2(let value): try VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.OidcProviders.To.AllCustom2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.OidcProviders.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom: Hashable, Sendable, JSON.Coded {
        public var slugs: [String]
        public var preset: String?

        public init(slugs: [String], preset: String? = nil) {
            self.slugs = slugs
            self.preset = preset
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.OidcProviders.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom2: Hashable, Sendable, JSON.Coded {
        public let preset: VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.OidcProviders.To.AllCustom2.Preset
        public var slugs: [String]?

        public init(slugs: [String]? = nil) {
            self.slugs = slugs
            self.preset = .allCustom
        }

        private init(preset: VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.OidcProviders.To.AllCustom2.Preset, slugs: [String]?) {
            self.preset = preset
            self.slugs = slugs
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.OidcProviders {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case allCustom(VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.OidcProviders.To.AllCustom)
        indirect case allCustom2(VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.OidcProviders.To.AllCustom2)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.From.AllCustom2.Preset {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.From.AllCustom2 {
    public enum Preset: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allCustom = "all-custom"
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.From {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["preset"] == .string("all-custom") {
                    return .allCustom2(try VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.From.AllCustom2.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["slugs"]) {
                    return .allCustom(try VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.From.AllCustom.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allCustom(let value): try VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.From.AllCustom.coder.json(value)
                case .allCustom2(let value): try VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.From.AllCustom2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.From {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom: Hashable, Sendable, JSON.Coded {
        public var slugs: [String]
        public var preset: String?

        public init(slugs: [String], preset: String? = nil) {
            self.slugs = slugs
            self.preset = preset
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.From {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom2: Hashable, Sendable, JSON.Coded {
        public let preset: VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.From.AllCustom2.Preset
        public var slugs: [String]?

        public init(slugs: [String]? = nil) {
            self.slugs = slugs
            self.preset = .allCustom
        }

        private init(preset: VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.From.AllCustom2.Preset, slugs: [String]?) {
            self.preset = preset
            self.slugs = slugs
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.To.AllCustom2.Preset {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.To.AllCustom2 {
    public enum Preset: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allCustom = "all-custom"
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.To {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["preset"] == .string("all-custom") {
                    return .allCustom2(try VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.To.AllCustom2.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["slugs"]) {
                    return .allCustom(try VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.To.AllCustom.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allCustom(let value): try VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.To.AllCustom.coder.json(value)
                case .allCustom2(let value): try VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.To.AllCustom2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom: Hashable, Sendable, JSON.Coded {
        public var slugs: [String]
        public var preset: String?

        public init(slugs: [String], preset: String? = nil) {
            self.slugs = slugs
            self.preset = preset
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom2: Hashable, Sendable, JSON.Coded {
        public let preset: VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.To.AllCustom2.Preset
        public var slugs: [String]?

        public init(slugs: [String]? = nil) {
            self.slugs = slugs
            self.preset = .allCustom
        }

        private init(preset: VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.To.AllCustom2.Preset, slugs: [String]?) {
            self.preset = preset
            self.slugs = slugs
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow {
    public enum From: Hashable, Sendable, JSON.Coded {
        indirect case allCustom(VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.From.AllCustom)
        indirect case allCustom2(VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.From.AllCustom2)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case allCustom(VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.To.AllCustom)
        indirect case allCustom2(VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.To.AllCustom2)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAllow: Hashable, Sendable, JSON.Coded {
        public var from: VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.From
        public var to: VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.To

        public init(
            from: VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.From,
            to: VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow.To
        ) {
            self.from = from
            self.to = to
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcProviders: Hashable, Sendable, JSON.Coded {
        public var to: VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.OidcProviders.To
        public var claims: [String: [String]]
        public var label: String?

        public init(to: VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.OidcProviders.To, claims: [String: [String]], label: String? = nil) {
            self.to = to
            self.claims = claims
            self.label = label
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        @Named("customAllow")
        public var customAllow: [VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow]?
        public var label: String?

        public init(customAllow: [VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects.CustomAllow]? = nil, label: String? = nil) {
            self.customAllow = customAllow
            self.label = label
        }
    }
}

extension VercelContracts1.V1.Projects.TrustedSources.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrustedSources: Hashable, Sendable, JSON.Coded {
        @Named("enableVercelCiSameRepository")
        public var enableVercelCiSameRepository: Bool?
        @Named("oidcProviders")
        public var oidcProviders: [String: [VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.OidcProviders]]?
        public var projects: [String: VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects]?

        public init(
            enableVercelCiSameRepository: Bool? = nil,
            oidcProviders: [String: [VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.OidcProviders]]? = nil,
            projects: [String: VercelContracts1.V1.Projects.TrustedSources.Reply.Update.TrustedSources.Projects]? = nil
        ) {
            self.enableVercelCiSameRepository = enableVercelCiSameRepository
            self.oidcProviders = oidcProviders
            self.projects = projects
        }
    }
}
