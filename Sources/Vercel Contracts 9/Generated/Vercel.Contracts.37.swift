public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts9.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts9.V2.Files.Request.CreateQuery,
                _ headers: VercelContracts9.V2.Files.Request.CreateHeaders,
                _ request: [Byte]
            ) async throws(Vercel.Failure) -> VercelContracts9.V2.Files.Reply.Create
        }
    }
}

extension VercelContracts9.V2.Files: HTTP.Interface {}

extension VercelContracts9.V2.Files.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/files"
        HTTP.Query.form(VercelContracts9.V2.Files.Request.CreateQuery.self)
        HTTP.Header.record(VercelContracts9.V2.Files.Request.CreateHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension VercelContracts9.V2.Files {
    public enum Request {}
}

extension VercelContracts9.V2.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts9.V2.Files.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentLength: Double?
        public var xVercelDigest: String?
        public var xNowDigest: String?
        public var xNowSize: Double?

        public init(contentLength: Double? = nil, xVercelDigest: String? = nil, xNowDigest: String? = nil, xNowSize: Double? = nil) {
            self.contentLength = contentLength
            self.xVercelDigest = xVercelDigest
            self.xNowDigest = xNowDigest
            self.xNowSize = xNowSize
        }
    }
}

extension VercelContracts9.V2.Files {
    public enum Reply {}
}

extension VercelContracts9.V2.Files.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case urls(VercelContracts9.V2.Files.Reply.Create.Urls)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Files.Request.CreateHeaders {
    public static var names: [String] { ["Content-Length", "x-vercel-digest", "x-now-digest", "x-now-size"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentLength: values.contentLength, xVercelDigest: values.xVercelDigest, xNowDigest: values.xNowDigest, xNowSize: values.xNowSize)
    }

    public var values: Values { .init(contentLength: contentLength, xVercelDigest: xVercelDigest, xNowDigest: xNowDigest, xNowSize: xNowSize) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension VercelContracts9.V2.Files.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Length")
        public var contentLength: Double?
        @Named("x-vercel-digest")
        public var xVercelDigest: String?
        @Named("x-now-digest")
        public var xNowDigest: String?
        @Named("x-now-size")
        public var xNowSize: Double?

        public init(contentLength: Double? = nil, xVercelDigest: String? = nil, xNowDigest: String? = nil, xNowSize: Double? = nil) {
            self.contentLength = contentLength
            self.xVercelDigest = xVercelDigest
            self.xNowDigest = xNowDigest
            self.xNowSize = xNowSize
        }
    }
}

extension VercelContracts9.V2.Files.Reply.Create {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["urls"]) { return .urls(try VercelContracts9.V2.Files.Reply.Create.Urls.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .urls(let value): try VercelContracts9.V2.Files.Reply.Create.Urls.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Files.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Urls: Hashable, Sendable, JSON.Coded {
        public var urls: [String]

        public init(urls: [String]) {
            self.urls = urls
        }
    }
}
