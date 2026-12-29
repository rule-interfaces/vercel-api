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
public import Vercel_Types_2
public import Vercel_Types_3

extension VercelContracts2.V1.Drains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Test: Test.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts2.V1.Drains.Test.Request.CreateQuery,
                _ request: VercelContracts2.V1.Drains.Test.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts2.V1.Drains.Test.Reply.Create
        }
    }
}

extension VercelContracts2.V1.Drains.Test: HTTP.Interface {}

extension VercelContracts2.V1.Drains.Test.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/drains/test"
        HTTP.Query.form(VercelContracts2.V1.Drains.Test.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Drains.Test.Request.Create.self)
    }
}

extension VercelContracts2.V1.Drains.Test {
    public enum Request {}
}

extension VercelContracts2.V1.Drains.Test.Request {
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

extension VercelContracts2.V1.Drains.Test.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var schemas: [String: Vercel.Schemas2]
        public var delivery: Vercel.Delivery2

        public init(schemas: [String: Vercel.Schemas2], delivery: Vercel.Delivery2) {
            self.schemas = schemas
            self.delivery = delivery
        }
    }
}

extension VercelContracts2.V1.Drains.Test {
    public enum Reply {}
}

extension VercelContracts2.V1.Drains.Test.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case endpoint(VercelContracts2.V1.Drains.Test.Reply.Create.Endpoint)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Drains.Test.Reply.Create {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["endpoint", "error", "status"]) { return .endpoint(try VercelContracts2.V1.Drains.Test.Reply.Create.Endpoint.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .endpoint(let value): try VercelContracts2.V1.Drains.Test.Reply.Create.Endpoint.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Drains.Test.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Endpoint: Hashable, Sendable, JSON.Coded {
        public var endpoint: String
        public var error: String
        public var status: String

        public init(endpoint: String, error: String, status: String) {
            self.endpoint = endpoint
            self.error = error
            self.status = status
        }
    }
}
