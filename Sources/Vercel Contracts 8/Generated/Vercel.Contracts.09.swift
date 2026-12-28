public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts8.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            func delete(_ request: VercelContracts8.V1.User.Request.Delete) async throws(Vercel.Failure) -> VercelContracts8.V1.User.Reply.Delete
        }
    }
}

extension VercelContracts8.V1.User: HTTP.Interface {}

extension VercelContracts8.V1.User.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/user"
        HTTP.Body.json(VercelContracts8.V1.User.Request.Delete.self)
    }
}

extension VercelContracts8.V1.User {
    public enum Request {}
}

extension VercelContracts8.V1.User.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var reasons: [VercelContracts8.V1.User.Request.Delete.Reasons]?

        public init(reasons: [VercelContracts8.V1.User.Request.Delete.Reasons]? = nil) {
            self.reasons = reasons
        }
    }
}

extension VercelContracts8.V1.User {
    public enum Reply {}
}

extension VercelContracts8.V1.User.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var id: String
        public var message: String

        public init(email: String, id: String, message: String) {
            self.email = email
            self.id = id
            self.message = message
        }
    }
}

extension VercelContracts8.V1.User.Request.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reasons: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var description: String

        public init(slug: String, description: String) {
            self.slug = slug
            self.description = description
        }
    }
}
