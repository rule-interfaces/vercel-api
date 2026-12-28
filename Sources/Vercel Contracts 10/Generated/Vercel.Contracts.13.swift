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

extension VercelContracts10.V8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Artifacts: Artifacts.Interface, Sendable {
        public protocol Interface {
            var events: VercelContracts10.V8.Artifacts.Events { get }
            var status: VercelContracts10.V8.Artifacts.Status { get }
            func get(hash: String, _ query: VercelContracts10.V8.Artifacts.Request.GetQuery, _ headers: VercelContracts10.V8.Artifacts.Request.GetHeaders) async throws(Vercel.Failure) -> String
            func replace(
                hash: String,
                _ query: VercelContracts10.V8.Artifacts.Request.ReplaceQuery,
                _ headers: VercelContracts10.V8.Artifacts.Request.ReplaceHeaders,
                _ request: [Byte]
            ) async throws(Vercel.Failure) -> VercelContracts10.V8.Artifacts.Reply.Replace
            func head(hash: String, _ query: VercelContracts10.V8.Artifacts.Request.HeadQuery) async throws(Vercel.Failure)
            func create(
                _ query: VercelContracts10.V8.Artifacts.Request.CreateQuery,
                _ request: VercelContracts10.V8.Artifacts.Request.Create
            ) async throws(Vercel.Failure) -> [String: VercelContracts10.V8.Artifacts.Reply.Create]
            func delete(_ query: VercelContracts10.V8.Artifacts.Request.DeleteQuery) async throws(Vercel.Failure) -> VercelContracts10.V8.Artifacts.Reply.Delete
        }
    }
}

extension VercelContracts10.V8.Artifacts: HTTP.Interface {}

extension VercelContracts10.V8.Artifacts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v8/artifacts/status")
        "v8/artifacts"
        \.hash
        HTTP.Query.form(VercelContracts10.V8.Artifacts.Request.GetQuery.self)
        HTTP.Header.record(VercelContracts10.V8.Artifacts.Request.GetHeaders.self)
    }
}

extension VercelContracts10.V8.Artifacts.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v8/artifacts"
        \.hash
        HTTP.Query.form(VercelContracts10.V8.Artifacts.Request.ReplaceQuery.self)
        HTTP.Header.record(VercelContracts10.V8.Artifacts.Request.ReplaceHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension VercelContracts10.V8.Artifacts.Head: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "v8/artifacts"
        \.hash
        HTTP.Query.form(VercelContracts10.V8.Artifacts.Request.HeadQuery.self)
    }
}

extension VercelContracts10.V8.Artifacts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v8/artifacts"
        HTTP.Query.form(VercelContracts10.V8.Artifacts.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts10.V8.Artifacts.Request.Create.self)
    }
}

extension VercelContracts10.V8.Artifacts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v8/artifacts"
        HTTP.Query.form(VercelContracts10.V8.Artifacts.Request.DeleteQuery.self)
    }
}

extension VercelContracts10.V8.Artifacts {
    public enum Request {}
}

extension VercelContracts10.V8.Artifacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.V8.Artifacts.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xArtifactClientCi: String?
        public var xArtifactClientInteractive: Int64?

        public init(xArtifactClientCi: String? = nil, xArtifactClientInteractive: Int64? = nil) {
            self.xArtifactClientCi = xArtifactClientCi
            self.xArtifactClientInteractive = xArtifactClientInteractive
        }
    }
}

extension VercelContracts10.V8.Artifacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.V8.Artifacts.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentLength: Double
        public var xArtifactDuration: Double?
        public var xArtifactClientCi: String?
        public var xArtifactClientInteractive: Int64?
        public var xArtifactTag: String?
        public var xArtifactSha: String?
        public var xArtifactDirtyHash: String?

        public init(
            contentLength: Double,
            xArtifactDuration: Double? = nil,
            xArtifactClientCi: String? = nil,
            xArtifactClientInteractive: Int64? = nil,
            xArtifactTag: String? = nil,
            xArtifactSha: String? = nil,
            xArtifactDirtyHash: String? = nil
        ) {
            self.contentLength = contentLength
            self.xArtifactDuration = xArtifactDuration
            self.xArtifactClientCi = xArtifactClientCi
            self.xArtifactClientInteractive = xArtifactClientInteractive
            self.xArtifactTag = xArtifactTag
            self.xArtifactSha = xArtifactSha
            self.xArtifactDirtyHash = xArtifactDirtyHash
        }
    }
}

extension VercelContracts10.V8.Artifacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct HeadQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.V8.Artifacts.Request {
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

extension VercelContracts10.V8.Artifacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var hashes: [String]

        public init(hashes: [String]) {
            self.hashes = hashes
        }
    }
}

extension VercelContracts10.V8.Artifacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.V8.Artifacts {
    public enum Reply {}
}

extension VercelContracts10.V8.Artifacts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var urls: [String]

        public init(urls: [String]) {
            self.urls = urls
        }
    }
}

extension VercelContracts10.V8.Artifacts.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case size(VercelContracts10.V8.Artifacts.Reply.Create.Size)
        indirect case error(VercelContracts10.V8.Artifacts.Reply.Create.Error)
        case other(JSON)
    }
}

extension VercelContracts10.V8.Artifacts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("deletedCount")
        public var deletedCount: Double

        public init(deletedCount: Double) {
            self.deletedCount = deletedCount
        }
    }
}

extension VercelContracts10.V8.Artifacts.Request.GetHeaders {
    public static var names: [String] { ["x-artifact-client-ci", "x-artifact-client-interactive"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xArtifactClientCi: values.xArtifactClientCi, xArtifactClientInteractive: values.xArtifactClientInteractive)
    }

    public var values: Values { .init(xArtifactClientCi: xArtifactClientCi, xArtifactClientInteractive: xArtifactClientInteractive) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension VercelContracts10.V8.Artifacts.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-artifact-client-ci")
        public var xArtifactClientCi: String?
        @Named("x-artifact-client-interactive")
        public var xArtifactClientInteractive: Int64?

        public init(xArtifactClientCi: String? = nil, xArtifactClientInteractive: Int64? = nil) {
            self.xArtifactClientCi = xArtifactClientCi
            self.xArtifactClientInteractive = xArtifactClientInteractive
        }
    }
}

extension VercelContracts10.V8.Artifacts.Request.ReplaceHeaders {
    public static var names: [String] {
        ["Content-Length", "x-artifact-duration", "x-artifact-client-ci", "x-artifact-client-interactive", "x-artifact-tag", "x-artifact-sha", "x-artifact-dirty-hash"]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            contentLength: values.contentLength,
            xArtifactDuration: values.xArtifactDuration,
            xArtifactClientCi: values.xArtifactClientCi,
            xArtifactClientInteractive: values.xArtifactClientInteractive,
            xArtifactTag: values.xArtifactTag,
            xArtifactSha: values.xArtifactSha,
            xArtifactDirtyHash: values.xArtifactDirtyHash
        )
    }

    public var values: Values {
        .init(
            contentLength: contentLength,
            xArtifactDuration: xArtifactDuration,
            xArtifactClientCi: xArtifactClientCi,
            xArtifactClientInteractive: xArtifactClientInteractive,
            xArtifactTag: xArtifactTag,
            xArtifactSha: xArtifactSha,
            xArtifactDirtyHash: xArtifactDirtyHash
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension VercelContracts10.V8.Artifacts.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Length")
        public var contentLength: Double
        @Named("x-artifact-duration")
        public var xArtifactDuration: Double?
        @Named("x-artifact-client-ci")
        public var xArtifactClientCi: String?
        @Named("x-artifact-client-interactive")
        public var xArtifactClientInteractive: Int64?
        @Named("x-artifact-tag")
        public var xArtifactTag: String?
        @Named("x-artifact-sha")
        public var xArtifactSha: String?
        @Named("x-artifact-dirty-hash")
        public var xArtifactDirtyHash: String?

        public init(
            contentLength: Double,
            xArtifactDuration: Double? = nil,
            xArtifactClientCi: String? = nil,
            xArtifactClientInteractive: Int64? = nil,
            xArtifactTag: String? = nil,
            xArtifactSha: String? = nil,
            xArtifactDirtyHash: String? = nil
        ) {
            self.contentLength = contentLength
            self.xArtifactDuration = xArtifactDuration
            self.xArtifactClientCi = xArtifactClientCi
            self.xArtifactClientInteractive = xArtifactClientInteractive
            self.xArtifactTag = xArtifactTag
            self.xArtifactSha = xArtifactSha
            self.xArtifactDirtyHash = xArtifactDirtyHash
        }
    }
}

extension VercelContracts10.V8.Artifacts.Reply.Create.Error {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorValue: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension VercelContracts10.V8.Artifacts.Reply.Create {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["size", "taskDurationMs"]) { return .size(try VercelContracts10.V8.Artifacts.Reply.Create.Size.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["error"]) { return .error(try VercelContracts10.V8.Artifacts.Reply.Create.Error.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .size(let value): try VercelContracts10.V8.Artifacts.Reply.Create.Size.coder.json(value)
                case .error(let value): try VercelContracts10.V8.Artifacts.Reply.Create.Error.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V8.Artifacts.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Size: Hashable, Sendable, JSON.Coded {
        public var size: Double
        @Named("taskDurationMs")
        public var taskDurationMs: Double
        @Named("dirtyHash")
        public var dirtyHash: String?
        public var sha: String?
        public var tag: String?

        public init(size: Double, taskDurationMs: Double, dirtyHash: String? = nil, sha: String? = nil, tag: String? = nil) {
            self.size = size
            self.taskDurationMs = taskDurationMs
            self.dirtyHash = dirtyHash
            self.sha = sha
            self.tag = tag
        }
    }
}

extension VercelContracts10.V8.Artifacts.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var error: VercelContracts10.V8.Artifacts.Reply.Create.Error.ErrorValue

        public init(error: VercelContracts10.V8.Artifacts.Reply.Create.Error.ErrorValue) {
            self.error = error
        }
    }
}
