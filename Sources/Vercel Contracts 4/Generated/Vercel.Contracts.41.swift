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
public import Vercel_Types_3

extension VercelContracts4.V1.Security.PageIntegrity.Resources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reject: Reject.Interface, Sendable {
        public protocol Interface {
            var batch: VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Batch { get }
            func create(
                _ query: VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateQuery,
                _ request: VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody
            ) async throws(Vercel.Failure) -> Vercel.ApprovePageIntegrityItemReply
        }
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Reject: HTTP.Interface {}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/security/page-integrity/resources/reject"
        HTTP.Query.form(VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.self)
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Reject {
    public enum Request {}
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request {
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

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case script(VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.Script)
        indirect case header(VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.Header)
        indirect case connectSrc(VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.ConnectSrc)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.Script.Kind {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.Script {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case script
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.Header.Kind {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.Header {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case header
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.ConnectSrc.Kind {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.ConnectSrc.AllowlistScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "origin": .origin
            case "url": .url
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .origin: "origin"
        case .url: "url"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.ConnectSrc {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectSrc
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.ConnectSrc {
    public enum AllowlistScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case origin
        case url
        case other(String)
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("header") {
                    return .header(try VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.Header.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("script") {
                    return .script(try VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.Script.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("connectSrc") {
                    return .connectSrc(try VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.ConnectSrc.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .script(let value): try VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.Script.coder.json(value)
                case .header(let value): try VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.Header.coder.json(value)
                case .connectSrc(let value): try VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.ConnectSrc.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Script: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.Script.Kind
        public var id: String
        public var justification: String?

        public init(id: String, justification: String? = nil) {
            self.id = id
            self.justification = justification
            self.kind = .script
        }

        private init(kind: VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.Script.Kind, id: String, justification: String?) {
            self.kind = kind
            self.id = id
            self.justification = justification
        }
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Header: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.Header.Kind
        public var id: String
        public var hash: String
        public var justification: String?

        public init(id: String, hash: String, justification: String? = nil) {
            self.id = id
            self.hash = hash
            self.justification = justification
            self.kind = .header
        }

        private init(kind: VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.Header.Kind, id: String, hash: String, justification: String?) {
            self.kind = kind
            self.id = id
            self.hash = hash
            self.justification = justification
        }
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectSrc: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.ConnectSrc.Kind
        public var id: String
        public var justification: String?
        @Named("allowlistScope")
        public var allowlistScope: VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.ConnectSrc.AllowlistScope?

        public init(id: String, justification: String? = nil, allowlistScope: VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.ConnectSrc.AllowlistScope? = nil) {
            self.id = id
            self.justification = justification
            self.allowlistScope = allowlistScope
            self.kind = .connectSrc
        }

        private init(
            kind: VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.ConnectSrc.Kind,
            id: String,
            justification: String?,
            allowlistScope: VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody.ConnectSrc.AllowlistScope?
        ) {
            self.kind = kind
            self.id = id
            self.justification = justification
            self.allowlistScope = allowlistScope
        }
    }
}
