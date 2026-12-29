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
public import Vercel_Types_1
public import Vercel_Types_3

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Approve {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateQuery,
                _ request: VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody
            ) async throws(Vercel.Failure) -> Vercel.BatchApprovePageIntegrityItemsReply
        }
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch: HTTP.Interface {}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/security/page-integrity/resources/approve/batch"
        HTTP.Query.form(VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.self)
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch {
    public enum Request {}
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request {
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

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case script(VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script)
        indirect case header(VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Header)
        indirect case connectSrc(VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script.Kind {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "preview": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .preview: "preview"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case script
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Header.Kind {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Header {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case header
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.Kind {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "preview": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .preview: "preview"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectSrc
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("script") {
                    return .script(try VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("header") {
                    return .header(try VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Header.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("connectSrc") {
                    return .connectSrc(try VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .script(let value): try VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script.coder.json(value)
                case .header(let value): try VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Header.coder.json(value)
                case .connectSrc(let value): try VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Script: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script.Kind
        public var justification: String
        public var items: [Vercel.Items2]
        public var scope: VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script.Scope?

        public init(justification: String, items: [Vercel.Items2], scope: VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script.Scope? = nil) {
            self.justification = justification
            self.items = items
            self.scope = scope
            self.kind = .script
        }

        private init(
            kind: VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script.Kind,
            justification: String,
            items: [Vercel.Items2],
            scope: VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script.Scope?
        ) {
            self.kind = kind
            self.justification = justification
            self.items = items
            self.scope = scope
        }
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Header: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Header.Kind
        public var justification: String
        public var items: [Vercel.Items3]

        public init(justification: String, items: [Vercel.Items3]) {
            self.justification = justification
            self.items = items
            self.kind = .header
        }

        private init(kind: VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Header.Kind, justification: String, items: [Vercel.Items3]) {
            self.kind = kind
            self.justification = justification
            self.items = items
        }
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectSrc: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.Kind
        public var justification: String
        public var items: [Vercel.Items4]
        public var scope: VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.Scope?

        public init(justification: String, items: [Vercel.Items4], scope: VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.Scope? = nil) {
            self.justification = justification
            self.items = items
            self.scope = scope
            self.kind = .connectSrc
        }

        private init(
            kind: VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.Kind,
            justification: String,
            items: [Vercel.Items4],
            scope: VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.Scope?
        ) {
            self.kind = kind
            self.justification = justification
            self.items = items
            self.scope = scope
        }
    }
}
