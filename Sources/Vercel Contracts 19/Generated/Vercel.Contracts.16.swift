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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateQuery,
                _ request: VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody
            ) async throws(Vercel.Failure) -> VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Reply.Create
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch: HTTP.Interface {}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/security/page-integrity/resources/delete/batch"
        HTTP.Query.form(VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.self)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch {
    public enum Request {}
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case script(VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.Script)
        indirect case header(VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.Header)
        indirect case connectSrc(VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.ConnectSrc)
        case other(JSON)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch {
    public enum Reply {}
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var failed: Double
        public var results: [VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Reply.Create.Results]
        public var succeeded: Double

        public init(failed: Double, results: [VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Reply.Create.Results], succeeded: Double) {
            self.failed = failed
            self.results = results
            self.succeeded = succeeded
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.Script.Kind {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.Script {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case script
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.Script {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.Header.Kind {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.Header {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case header
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.Header {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.ConnectSrc.Kind {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.ConnectSrc {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectSrc
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.ConnectSrc {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("script") {
                    return .script(try VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.Script.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("header") {
                    return .header(try VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.Header.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("connectSrc") {
                    return .connectSrc(try VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.ConnectSrc.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .script(let value): try VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.Script.coder.json(value)
                case .header(let value): try VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.Header.coder.json(value)
                case .connectSrc(let value): try VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.ConnectSrc.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Script: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.Script.Kind
        public var items: [VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.Script.Items]

        public init(items: [VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.Script.Items]) {
            self.items = items
            self.kind = .script
        }

        private init(
            kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.Script.Kind,
            items: [VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.Script.Items]
        ) {
            self.kind = kind
            self.items = items
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Header: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.Header.Kind
        public var items: [VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.Header.Items]

        public init(items: [VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.Header.Items]) {
            self.items = items
            self.kind = .header
        }

        private init(
            kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.Header.Kind,
            items: [VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.Header.Items]
        ) {
            self.kind = kind
            self.items = items
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectSrc: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.ConnectSrc.Kind
        public var items: [VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.ConnectSrc.Items]

        public init(items: [VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.ConnectSrc.Items]) {
            self.items = items
            self.kind = .connectSrc
        }

        private init(
            kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.ConnectSrc.Kind,
            items: [VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody.ConnectSrc.Items]
        ) {
            self.kind = kind
            self.items = items
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Reply.Create.Results.Error.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "conflict": .conflict
            case "internal_server_error": .internalServerError
            case "invalid_state": .invalidState
            case "not_found": .notFound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .conflict: "conflict"
        case .internalServerError: "internal_server_error"
        case .invalidState: "invalid_state"
        case .notFound: "not_found"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Reply.Create.Results.Error {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conflict
        case internalServerError
        case invalidState
        case notFound
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Reply.Create.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Reply.Create.Results.Error.Code
        public var message: String

        public init(code: VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Reply.Create.Results.Error.Code, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var error: VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Reply.Create.Results.Error?

        public init(id: String, error: VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Reply.Create.Results.Error? = nil) {
            self.id = id
            self.error = error
        }
    }
}
