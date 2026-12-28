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

extension VercelContracts19.V1.Security.PageIntegrity.Resources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Approve: Approve.Interface, Sendable {
        public protocol Interface {
            var batch: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch { get }
            func create(
                _ query: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateQuery,
                _ request: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody
            ) async throws(Vercel.Failure) -> VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve: HTTP.Interface {}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/security/page-integrity/resources/approve"
        HTTP.Query.form(VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.self)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve {
    public enum Request {}
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case script(VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.Script)
        indirect case header(VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.Header)
        indirect case connectSrc(VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.ConnectSrc)
        case other(JSON)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve {
    public enum Reply {}
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case script(VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script)
        indirect case header(VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Header)
        indirect case connectSrc(VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc)
        case other(JSON)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.Script.Kind {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.Script.Scope {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.Script {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case script
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.Script {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.Header.Kind {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.Header {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case header
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.ConnectSrc.Kind {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.ConnectSrc.AllowlistScope {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.ConnectSrc.Scope {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.ConnectSrc {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectSrc
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.ConnectSrc {
    public enum AllowlistScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case origin
        case url
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.ConnectSrc {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("header") {
                    return .header(try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.Header.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("script") {
                    return .script(try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.Script.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("connectSrc") {
                    return .connectSrc(try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.ConnectSrc.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .script(let value): try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.Script.coder.json(value)
                case .header(let value): try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.Header.coder.json(value)
                case .connectSrc(let value): try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.ConnectSrc.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Script: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.Script.Kind
        public var id: String
        public var justification: String
        public var scope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.Script.Scope?

        public init(id: String, justification: String, scope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.Script.Scope? = nil) {
            self.id = id
            self.justification = justification
            self.scope = scope
            self.kind = .script
        }

        private init(
            kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.Script.Kind,
            id: String,
            justification: String,
            scope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.Script.Scope?
        ) {
            self.kind = kind
            self.id = id
            self.justification = justification
            self.scope = scope
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Header: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.Header.Kind
        public var id: String
        public var justification: String
        public var hash: String

        public init(id: String, justification: String, hash: String) {
            self.id = id
            self.justification = justification
            self.hash = hash
            self.kind = .header
        }

        private init(kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.Header.Kind, id: String, justification: String, hash: String) {
            self.kind = kind
            self.id = id
            self.justification = justification
            self.hash = hash
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectSrc: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.ConnectSrc.Kind
        public var id: String
        public var justification: String
        @Named("allowlistScope")
        public var allowlistScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.ConnectSrc.AllowlistScope?
        public var scope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.ConnectSrc.Scope?

        public init(
            id: String,
            justification: String,
            allowlistScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.ConnectSrc.AllowlistScope? = nil,
            scope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.ConnectSrc.Scope? = nil
        ) {
            self.id = id
            self.justification = justification
            self.allowlistScope = allowlistScope
            self.scope = scope
            self.kind = .connectSrc
        }

        private init(
            kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.ConnectSrc.Kind,
            id: String,
            justification: String,
            allowlistScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.ConnectSrc.AllowlistScope?,
            scope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody.ConnectSrc.Scope?
        ) {
            self.kind = kind
            self.id = id
            self.justification = justification
            self.allowlistScope = allowlistScope
            self.scope = scope
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script.ApprovalScope {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script.Kind {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script.Modifier.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script.Modifier {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script.Status {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script {
    public enum ApprovalScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case script
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Modifier: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script.Modifier.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script.Modifier.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Header.Kind {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Header.Modifier.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Header.Modifier {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Header.Status {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Header {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case header
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Header {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Modifier: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Header.Modifier.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Header.Modifier.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Header {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.AllowlistScope {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.ApprovalScope {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.Kind {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.Modifier.TypeValue {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.Modifier {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.Status {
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc {
    public enum AllowlistScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case origin
        case url
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc {
    public enum ApprovalScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectSrc
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Modifier: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.Modifier.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.Modifier.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("connectSrc") {
                    return .connectSrc(try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("script") { return .script(try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("header") { return .header(try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Header.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .script(let value): try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script.coder.json(value)
                case .header(let value): try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Header.coder.json(value)
                case .connectSrc(let value): try VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Script: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script.Kind
        @Named("modifiedBy")
        public var modifiedBy: String
        public var status: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script.Status
        @Named("approvalScope")
        public var approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script.ApprovalScope?
        public var justification: String?
        public var modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script.Modifier?

        public init(
            id: String,
            modifiedBy: String,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script.Status,
            approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script.ApprovalScope? = nil,
            justification: String? = nil,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script.Modifier? = nil
        ) {
            self.id = id
            self.modifiedBy = modifiedBy
            self.status = status
            self.approvalScope = approvalScope
            self.justification = justification
            self.modifier = modifier
            self.kind = .script
        }

        private init(
            id: String,
            kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script.Kind,
            modifiedBy: String,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script.Status,
            approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script.ApprovalScope?,
            justification: String?,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Script.Modifier?
        ) {
            self.id = id
            self.kind = kind
            self.modifiedBy = modifiedBy
            self.status = status
            self.approvalScope = approvalScope
            self.justification = justification
            self.modifier = modifier
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Header: Hashable, Sendable, JSON.Coded {
        public var hash: String
        public var id: String
        public let kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Header.Kind
        public var status: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Header.Status
        public var justification: String?
        @Named("modifiedBy")
        public var modifiedBy: String?
        public var modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Header.Modifier?

        public init(
            hash: String,
            id: String,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Header.Status,
            justification: String? = nil,
            modifiedBy: String? = nil,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Header.Modifier? = nil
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
            kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Header.Kind,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Header.Status,
            justification: String?,
            modifiedBy: String?,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.Header.Modifier?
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

extension VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectSrc: Hashable, Sendable, JSON.Coded {
        @Named("allowlistScope")
        public var allowlistScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.AllowlistScope
        public var id: String
        public let kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.Kind
        @Named("modifiedBy")
        public var modifiedBy: String
        public var status: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.Status
        @Named("approvalScope")
        public var approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.ApprovalScope?
        public var justification: String?
        public var modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.Modifier?

        public init(
            allowlistScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.AllowlistScope,
            id: String,
            modifiedBy: String,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.Status,
            approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.ApprovalScope? = nil,
            justification: String? = nil,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.Modifier? = nil
        ) {
            self.allowlistScope = allowlistScope
            self.id = id
            self.modifiedBy = modifiedBy
            self.status = status
            self.approvalScope = approvalScope
            self.justification = justification
            self.modifier = modifier
            self.kind = .connectSrc
        }

        private init(
            allowlistScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.AllowlistScope,
            id: String,
            kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.Kind,
            modifiedBy: String,
            status: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.Status,
            approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.ApprovalScope?,
            justification: String?,
            modifier: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create.ConnectSrc.Modifier?
        ) {
            self.allowlistScope = allowlistScope
            self.id = id
            self.kind = kind
            self.modifiedBy = modifiedBy
            self.status = status
            self.approvalScope = approvalScope
            self.justification = justification
            self.modifier = modifier
        }
    }
}
