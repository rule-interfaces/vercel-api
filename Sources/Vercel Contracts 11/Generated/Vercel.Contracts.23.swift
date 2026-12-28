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
public import Vercel_Types_2

extension VercelContracts11.V6.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts11.V6.User.Tokens.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts11.V6.User.Tokens.Reply.List
        }
    }
}

extension VercelContracts11.V6.User.Tokens: HTTP.Interface {}

extension VercelContracts11.V6.User.Tokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v6/user/tokens"
        HTTP.Query.form(VercelContracts11.V6.User.Tokens.Request.ListQuery.self)
    }
}

extension VercelContracts11.V6.User.Tokens {
    public enum Request {}
}

extension VercelContracts11.V6.User.Tokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var kind: VercelContracts11.V6.User.Tokens.Request.ListQuery.Kind?
        public var status: VercelContracts11.V6.User.Tokens.Request.ListQuery.Status?

        public init(kind: VercelContracts11.V6.User.Tokens.Request.ListQuery.Kind? = nil, status: VercelContracts11.V6.User.Tokens.Request.ListQuery.Status? = nil) {
            self.kind = kind
            self.status = status
        }
    }
}

extension VercelContracts11.V6.User.Tokens {
    public enum Reply {}
}

extension VercelContracts11.V6.User.Tokens.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts11.V6.User.Tokens.Reply.List.Object)
        indirect case object2(VercelContracts11.V6.User.Tokens.Reply.List.Object2)
        case other(JSON)
    }
}

extension VercelContracts11.V6.User.Tokens.Request.ListQuery.Kind {
    public var description: String { rawValue }
}

extension VercelContracts11.V6.User.Tokens.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension VercelContracts11.V6.User.Tokens.Request.ListQuery {
    public enum Kind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessToken = "access-token"
        case all
        case app
        case signInSession = "sign-in-session"
    }
}

extension VercelContracts11.V6.User.Tokens.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case all
        case expired
        case revoked
    }
}

extension VercelContracts11.V6.User.Tokens.Reply.List.Object {
    @Coded(keys: .snake)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var count: Double
        public var next: String?
        public var prev: String?

        public init(count: Double, next: String? = nil, prev: String? = nil) {
            self.count = count
            self.next = next
            self.prev = prev
        }
    }
}

extension VercelContracts11.V6.User.Tokens.Reply.List {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["pagination", "tokens"]) {
                    do throws(JSON.Error) {
                        return .object(try VercelContracts11.V6.User.Tokens.Reply.List.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["pagination", "tokens"]) { return .object2(try VercelContracts11.V6.User.Tokens.Reply.List.Object2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts11.V6.User.Tokens.Reply.List.Object.coder.json(value)
                case .object2(let value): try VercelContracts11.V6.User.Tokens.Reply.List.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V6.User.Tokens.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var pagination: VercelContracts11.V6.User.Tokens.Reply.List.Object.Pagination
        public var tokens: [Vercel.AuthToken]

        public init(pagination: VercelContracts11.V6.User.Tokens.Reply.List.Object.Pagination, tokens: [Vercel.AuthToken]) {
            self.pagination = pagination
            self.tokens = tokens
        }
    }
}

extension VercelContracts11.V6.User.Tokens.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var pagination: Vercel.Pagination
        public var tokens: [Vercel.AuthToken]

        public init(pagination: Vercel.Pagination, tokens: [Vercel.AuthToken]) {
            self.pagination = pagination
            self.tokens = tokens
        }
    }
}
