import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Images: Hashable, Sendable, JSON.Coded {
        @Named("contentDispositionType")
        public var contentDispositionType: Vercel.Images.ContentDispositionType?
        @Named("contentSecurityPolicy")
        public var contentSecurityPolicy: String?
        @Named("dangerouslyAllowSVG")
        public var dangerouslyAllowSvg: Bool?
        public var domains: [String]?
        public var formats: [Vercel.Images.Formats]?
        @Named("localPatterns")
        public var localPatterns: [Vercel.Images.LocalPatterns]?
        @Named("minimumCacheTTL")
        public var minimumCacheTtl: Double?
        public var qualities: [Double]?
        @Named("remotePatterns")
        public var remotePatterns: [Vercel.Images.RemotePatterns]?
        public var sizes: [Double]?

        public init(
            contentDispositionType: Vercel.Images.ContentDispositionType? = nil,
            contentSecurityPolicy: String? = nil,
            dangerouslyAllowSvg: Bool? = nil,
            domains: [String]? = nil,
            formats: [Vercel.Images.Formats]? = nil,
            localPatterns: [Vercel.Images.LocalPatterns]? = nil,
            minimumCacheTtl: Double? = nil,
            qualities: [Double]? = nil,
            remotePatterns: [Vercel.Images.RemotePatterns]? = nil,
            sizes: [Double]? = nil
        ) {
            self.contentDispositionType = contentDispositionType
            self.contentSecurityPolicy = contentSecurityPolicy
            self.dangerouslyAllowSvg = dangerouslyAllowSvg
            self.domains = domains
            self.formats = formats
            self.localPatterns = localPatterns
            self.minimumCacheTtl = minimumCacheTtl
            self.qualities = qualities
            self.remotePatterns = remotePatterns
            self.sizes = sizes
        }
    }
}

extension Vercel.Images.ContentDispositionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "attachment": .attachment
            case "inline": .inline
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .attachment: "attachment"
        case .inline: "inline"
        case .other(let value): value
        }
    }
}

extension Vercel.Images.Formats {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "image/avif": .imageAvif
            case "image/webp": .imageWebp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .imageAvif: "image/avif"
        case .imageWebp: "image/webp"
        case .other(let value): value
        }
    }
}

extension Vercel.Images.RemotePatterns.ProtocolValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "https": .https
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .https: "https"
        case .other(let value): value
        }
    }
}

extension Vercel.Images.RemotePatterns {
    public enum ProtocolValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case https
        case other(String)
    }
}

extension Vercel.Images {
    public enum ContentDispositionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case attachment
        case inline
        case other(String)
    }
}

extension Vercel.Images {
    public enum Formats: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case imageAvif
        case imageWebp
        case other(String)
    }
}

extension Vercel.Images {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalPatterns: Hashable, Sendable, JSON.Coded {
        public var pathname: String?
        public var search: String?

        public init(pathname: String? = nil, search: String? = nil) {
            self.pathname = pathname
            self.search = search
        }
    }
}

extension Vercel.Images {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemotePatterns: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var pathname: String?
        public var port: String?
        public var `protocol`: Vercel.Images.RemotePatterns.ProtocolValue?
        public var search: String?

        public init(hostname: String, pathname: String? = nil, port: String? = nil, protocol: Vercel.Images.RemotePatterns.ProtocolValue? = nil, search: String? = nil) {
            self.hostname = hostname
            self.pathname = pathname
            self.port = port
            self.`protocol` = `protocol`
            self.search = search
        }
    }
}
