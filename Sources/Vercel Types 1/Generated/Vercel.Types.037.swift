import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Authentication: Hashable, Sendable, JSON.Coded {
        @Named("appUrls")
        public var appUrls: [Vercel.Authentication.AppUrls]?

        public init(appUrls: [Vercel.Authentication.AppUrls]? = nil) {
            self.appUrls = appUrls
        }
    }
}

extension Vercel.Authentication.AppUrls.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "development": .development
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .development: "development"
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension Vercel.Authentication.AppUrls {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension Vercel.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppUrls: Hashable, Sendable, JSON.Coded {
        public var target: Vercel.Authentication.AppUrls.Target
        public var url: String

        public init(target: Vercel.Authentication.AppUrls.Target, url: String) {
            self.target = target
            self.url = url
        }
    }
}
