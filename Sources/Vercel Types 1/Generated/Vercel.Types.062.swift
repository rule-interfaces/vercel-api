import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetVercelCiRepositorySettingsReply: Hashable, Sendable, JSON.Coded {
        public var provider: Vercel.GetVercelCiRepositorySettingsReply.Provider
        @Named("organizationId")
        public var organizationId: String
        public var repository: String
        @Named("ciEnabled")
        public var ciEnabled: Bool
        @Named("ciEnabledAt")
        public var ciEnabledAt: Double?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(provider: Vercel.GetVercelCiRepositorySettingsReply.Provider, organizationId: String, repository: String, ciEnabled: Bool, ciEnabledAt: Double? = nil, updatedAt: Double? = nil) {
            self.provider = provider
            self.organizationId = organizationId
            self.repository = repository
            self.ciEnabled = ciEnabled
            self.ciEnabledAt = ciEnabledAt
            self.updatedAt = updatedAt
        }
    }
}

extension Vercel.GetVercelCiRepositorySettingsReply.Provider {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("bitbucket")].contains(json) { return .bitbucket(try String.coder.parse(json: json)) }
                if json.isString && [.string("cursor-origin")].contains(json) { return .cursorOrigin(try String.coder.parse(json: json)) }
                if json.isString && [.string("entire")].contains(json) { return .entire(try String.coder.parse(json: json)) }
                if json.isString && [.string("github")].contains(json) { return .github(try String.coder.parse(json: json)) }
                if json.isString && [.string("gitlab")].contains(json) { return .gitlab(try String.coder.parse(json: json)) }
                if json.isString && [.string("vercel")].contains(json) { return .vercel(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .bitbucket(let value): try String.coder.json(value)
                case .cursorOrigin(let value): try String.coder.json(value)
                case .entire(let value): try String.coder.json(value)
                case .github(let value): try String.coder.json(value)
                case .gitlab(let value): try String.coder.json(value)
                case .vercel(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.GetVercelCiRepositorySettingsReply {
    public enum Provider: Hashable, Sendable, JSON.Coded {
        indirect case bitbucket(String)
        indirect case cursorOrigin(String)
        indirect case entire(String)
        indirect case github(String)
        indirect case gitlab(String)
        indirect case vercel(String)
        case other(JSON)
    }
}
