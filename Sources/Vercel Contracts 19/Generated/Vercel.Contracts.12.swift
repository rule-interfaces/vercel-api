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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateQuery,
                _ request: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody
            ) async throws(Vercel.Failure) -> VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch: HTTP.Interface {}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/security/page-integrity/resources/approve/batch"
        HTTP.Query.form(VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.self)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch {
    public enum Request {}
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case script(VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script)
        indirect case header(VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Header)
        indirect case connectSrc(VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc)
        case other(JSON)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch {
    public enum Reply {}
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var failed: Double
        public var results: [VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results]
        public var succeeded: Double

        public init(failed: Double, results: [VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results], succeeded: Double) {
            self.failed = failed
            self.results = results
            self.succeeded = succeeded
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script.Kind {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script.Scope {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case script
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Header.Kind {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Header {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case header
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Header {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var hash: String

        public init(id: String, hash: String) {
            self.id = id
            self.hash = hash
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.Kind {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.Items.AllowlistScope {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.Items {
    public enum AllowlistScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case origin
        case url
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.Scope {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectSrc
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("allowlistScope")
        public var allowlistScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.Items.AllowlistScope?

        public init(id: String, allowlistScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.Items.AllowlistScope? = nil) {
            self.id = id
            self.allowlistScope = allowlistScope
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("script") {
                    return .script(try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("header") {
                    return .header(try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Header.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("connectSrc") {
                    return .connectSrc(try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .script(let value): try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script.coder.json(value)
                case .header(let value): try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Header.coder.json(value)
                case .connectSrc(let value): try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Script: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script.Kind
        public var justification: String
        public var items: [VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script.Items]
        public var scope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script.Scope?

        public init(
            justification: String,
            items: [VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script.Items],
            scope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script.Scope? = nil
        ) {
            self.justification = justification
            self.items = items
            self.scope = scope
            self.kind = .script
        }

        private init(
            kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script.Kind,
            justification: String,
            items: [VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script.Items],
            scope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Script.Scope?
        ) {
            self.kind = kind
            self.justification = justification
            self.items = items
            self.scope = scope
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Header: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Header.Kind
        public var justification: String
        public var items: [VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Header.Items]

        public init(justification: String, items: [VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Header.Items]) {
            self.justification = justification
            self.items = items
            self.kind = .header
        }

        private init(
            kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Header.Kind,
            justification: String,
            items: [VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.Header.Items]
        ) {
            self.kind = kind
            self.justification = justification
            self.items = items
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectSrc: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.Kind
        public var justification: String
        public var items: [VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.Items]
        public var scope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.Scope?

        public init(
            justification: String,
            items: [VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.Items],
            scope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.Scope? = nil
        ) {
            self.justification = justification
            self.items = items
            self.scope = scope
            self.kind = .connectSrc
        }

        private init(
            kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.Kind,
            justification: String,
            items: [VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.Items],
            scope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody.ConnectSrc.Scope?
        ) {
            self.kind = kind
            self.justification = justification
            self.items = items
            self.scope = scope
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script.ApprovalScope {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script.Kind {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script.Modifier.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app": .app
            case "integration": .integration
            case "project": .project
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "app"
        case .integration: "integration"
        case .project: "project"
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script.Modifier {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script {
    public enum ApprovalScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case script
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Modifier: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script.Modifier.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script.Modifier.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Header.Kind {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Header.Modifier.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app": .app
            case "integration": .integration
            case "project": .project
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "app"
        case .integration: "integration"
        case .project: "project"
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Header.Modifier {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Header.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Header {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case header
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Header {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Modifier: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Header.Modifier.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Header.Modifier.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Header {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.AllowlistScope {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.ApprovalScope {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.Kind {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.Modifier.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app": .app
            case "integration": .integration
            case "project": .project
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "app"
        case .integration: "integration"
        case .project: "project"
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.Modifier {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc {
    public enum AllowlistScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case origin
        case url
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc {
    public enum ApprovalScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectSrc
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Modifier: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.Modifier.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.Modifier.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Error.ErrorValue.Code {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Error.ErrorValue {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conflict
        case internalServerError
        case invalidState
        case notFound
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Error {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorValue: Hashable, Sendable, JSON.Coded {
        public var code: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Error.ErrorValue.Code
        public var message: String

        public init(code: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Error.ErrorValue.Code, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("connectSrc") {
                    return .connectSrc(try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("script") {
                    return .script(try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("header") {
                    return .header(try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Header.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["error", "id"]) {
                    return .error(try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Error.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .script(let value): try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script.coder.json(value)
                case .header(let value): try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Header.coder.json(value)
                case .connectSrc(let value): try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.coder.json(value)
                case .error(let value): try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Error.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Script: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script.Kind
        @Named("modifiedBy")
        public var modifiedBy: String
        public var modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script.Modifier
        public var status: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script.Status
        @Named("approvalScope")
        public var approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script.ApprovalScope?
        public var justification: String?

        public init(
            id: String,
            modifiedBy: String,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script.Modifier,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script.Status,
            approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script.ApprovalScope? = nil,
            justification: String? = nil
        ) {
            self.id = id
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.status = status
            self.approvalScope = approvalScope
            self.justification = justification
            self.kind = .script
        }

        private init(
            id: String,
            kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script.Kind,
            modifiedBy: String,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script.Modifier,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script.Status,
            approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script.ApprovalScope?,
            justification: String?
        ) {
            self.id = id
            self.kind = kind
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.status = status
            self.approvalScope = approvalScope
            self.justification = justification
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Header: Hashable, Sendable, JSON.Coded {
        public var hash: String
        public var id: String
        public let kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Header.Kind
        public var status: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Header.Status
        public var justification: String?
        @Named("modifiedBy")
        public var modifiedBy: String?
        public var modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Header.Modifier?

        public init(
            hash: String,
            id: String,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Header.Status,
            justification: String? = nil,
            modifiedBy: String? = nil,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Header.Modifier? = nil
        ) {
            self.hash = hash
            self.id = id
            self.status = status
            self.justification = justification
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.kind = .header
        }

        private init(
            hash: String,
            id: String,
            kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Header.Kind,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Header.Status,
            justification: String?,
            modifiedBy: String?,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Header.Modifier?
        ) {
            self.hash = hash
            self.id = id
            self.kind = kind
            self.status = status
            self.justification = justification
            self.modifiedBy = modifiedBy
            self.modifier = modifier
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectSrc: Hashable, Sendable, JSON.Coded {
        @Named("allowlistScope")
        public var allowlistScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.AllowlistScope
        public var id: String
        public let kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.Kind
        @Named("modifiedBy")
        public var modifiedBy: String
        public var modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.Modifier
        public var status: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.Status
        @Named("approvalScope")
        public var approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.ApprovalScope?
        public var justification: String?

        public init(
            allowlistScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.AllowlistScope,
            id: String,
            modifiedBy: String,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.Modifier,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.Status,
            approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.ApprovalScope? = nil,
            justification: String? = nil
        ) {
            self.allowlistScope = allowlistScope
            self.id = id
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.status = status
            self.approvalScope = approvalScope
            self.justification = justification
            self.kind = .connectSrc
        }

        private init(
            allowlistScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.AllowlistScope,
            id: String,
            kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.Kind,
            modifiedBy: String,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.Modifier,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.Status,
            approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc.ApprovalScope?,
            justification: String?
        ) {
            self.allowlistScope = allowlistScope
            self.id = id
            self.kind = kind
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.status = status
            self.approvalScope = approvalScope
            self.justification = justification
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var error: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Error.ErrorValue
        public var id: String

        public init(error: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Error.ErrorValue, id: String) {
            self.error = error
            self.id = id
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create {
    public enum Results: Hashable, Sendable, JSON.Coded {
        indirect case script(VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Script)
        indirect case header(VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Header)
        indirect case connectSrc(VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.ConnectSrc)
        indirect case error(VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create.Results.Error)
        case other(JSON)
    }
}
