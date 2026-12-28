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

extension VercelContracts19.V1.Security.PageIntegrity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Inventory: Inventory.Interface, Sendable {
        public protocol Interface {
            var clear: VercelContracts19.V1.Security.PageIntegrity.Inventory.Clear { get }
            func delete(
                _ query: VercelContracts19.V1.Security.PageIntegrity.Inventory.Request.DeleteQuery,
                _ request: VercelContracts19.V1.Security.PageIntegrity.Inventory.Request.Delete
            ) async throws(Vercel.Failure) -> VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory: HTTP.Interface {}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/security/page-integrity/inventory"
        HTTP.Query.form(VercelContracts19.V1.Security.PageIntegrity.Inventory.Request.DeleteQuery.self)
        HTTP.Body.json(VercelContracts19.V1.Security.PageIntegrity.Inventory.Request.Delete.self)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory {
    public enum Request {}
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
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

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts19.V1.Security.PageIntegrity.Inventory.Request.Delete.TypeValue
        @Named("resourceUrl")
        public var resourceUrl: String?
        @Named("headerName")
        public var headerName: String?

        public init(type: VercelContracts19.V1.Security.PageIntegrity.Inventory.Request.Delete.TypeValue, resourceUrl: String? = nil, headerName: String? = nil) {
            self.type = type
            self.resourceUrl = resourceUrl
            self.headerName = headerName
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory {
    public enum Reply {}
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply {
    public enum Delete: Hashable, Sendable, JSON.Coded {
        indirect case script(VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete.Script)
        indirect case header(VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete.Header)
        indirect case connectSrc(VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete.ConnectSrc)
        case other(JSON)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Request.Delete.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "script": .script
            case "header": .header
            case "connectSrc": .connectSrc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .script: "script"
        case .header: "header"
        case .connectSrc: "connectSrc"
        case .other(let value): value
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Request.Delete {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case script
        case header
        case connectSrc
        case other(String)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete.Script.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete.Script {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case script
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete.Header.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete.Header {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case header
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete.ConnectSrc.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete.ConnectSrc {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectSrc
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("script") { return .script(try VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete.Script.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("header") { return .header(try VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete.Header.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("connectSrc") {
                    return .connectSrc(try VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete.ConnectSrc.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .script(let value): try VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete.Script.coder.json(value)
                case .header(let value): try VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete.Header.coder.json(value)
                case .connectSrc(let value): try VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete.ConnectSrc.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Script: Hashable, Sendable, JSON.Coded {
        @Named("resourceUrl")
        public var resourceUrl: String
        public let type: VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete.Script.TypeValue

        public init(resourceUrl: String) {
            self.resourceUrl = resourceUrl
            self.type = .script
        }

        private init(resourceUrl: String, type: VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete.Script.TypeValue) {
            self.resourceUrl = resourceUrl
            self.type = type
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Header: Hashable, Sendable, JSON.Coded {
        @Named("headerName")
        public var headerName: String
        public let type: VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete.Header.TypeValue

        public init(headerName: String) {
            self.headerName = headerName
            self.type = .header
        }

        private init(headerName: String, type: VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete.Header.TypeValue) {
            self.headerName = headerName
            self.type = type
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectSrc: Hashable, Sendable, JSON.Coded {
        @Named("resourceUrl")
        public var resourceUrl: String
        public let type: VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete.ConnectSrc.TypeValue

        public init(resourceUrl: String) {
            self.resourceUrl = resourceUrl
            self.type = .connectSrc
        }

        private init(resourceUrl: String, type: VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete.ConnectSrc.TypeValue) {
            self.resourceUrl = resourceUrl
            self.type = type
        }
    }
}
