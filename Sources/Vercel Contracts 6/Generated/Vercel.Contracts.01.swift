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
public import Vercel_Types_2

extension VercelContracts6.V1.GlobalConfig {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func list(edgeConfigId: String, _ query: VercelContracts6.V1.GlobalConfig.Items.Request.ListQuery) async throws(Vercel.Failure) -> [Vercel.GlobalConfigItem]
            func update(
                edgeConfigId: String,
                _ query: VercelContracts6.V1.GlobalConfig.Items.Request.UpdateQuery,
                _ headers: VercelContracts6.V1.GlobalConfig.Items.Request.UpdateHeaders,
                _ request: VercelContracts6.V1.GlobalConfig.Items.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts6.V1.GlobalConfig.Items.Reply.Update
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Items: HTTP.Interface {}

extension VercelContracts6.V1.GlobalConfig.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/global-config"
        \.edgeConfigId
        "items"
        HTTP.Query.form(VercelContracts6.V1.GlobalConfig.Items.Request.ListQuery.self)
    }
}

extension VercelContracts6.V1.GlobalConfig.Items.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/global-config"
        \.edgeConfigId
        "items"
        HTTP.Query.form(VercelContracts6.V1.GlobalConfig.Items.Request.UpdateQuery.self)
        HTTP.Header.record(VercelContracts6.V1.GlobalConfig.Items.Request.UpdateHeaders.self)
        HTTP.Body.json(VercelContracts6.V1.GlobalConfig.Items.Request.Update.self)
    }
}

extension VercelContracts6.V1.GlobalConfig.Items {
    public enum Request {}
}

extension VercelContracts6.V1.GlobalConfig.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Items.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var items: [VercelContracts6.V1.GlobalConfig.Items.Request.Update.Items]

        public init(items: [VercelContracts6.V1.GlobalConfig.Items.Request.Update.Items]) {
            self.items = items
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Items {
    public enum Reply {}
}

extension VercelContracts6.V1.GlobalConfig.Items.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var digest: String
        public var status: String

        public init(digest: String, status: String) {
            self.digest = digest
            self.status = status
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Items.Request.UpdateHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension VercelContracts6.V1.GlobalConfig.Items.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Items.Request.Update.Items.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            case "upsert": .upsert
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .upsert: "upsert"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Items.Request.Update.Items {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case upsert
        case delete
        case other(String)
    }
}

extension VercelContracts6.V1.GlobalConfig.Items.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var operation: VercelContracts6.V1.GlobalConfig.Items.Request.Update.Items.Operation?
        public var key: String?
        public var value: JSON?
        public var description: String?

        public init(operation: VercelContracts6.V1.GlobalConfig.Items.Request.Update.Items.Operation? = nil, key: String? = nil, value: JSON? = nil, description: String? = nil) {
            self.operation = operation
            self.key = key
            self.value = value
            self.description = description
        }
    }
}
