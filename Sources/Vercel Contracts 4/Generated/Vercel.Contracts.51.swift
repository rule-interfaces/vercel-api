public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_2

extension VercelContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            func delete(_ request: VercelContracts4.V1.User.Request.Delete) async throws(Vercel.Failure) -> VercelContracts4.V1.User.Reply.Delete
        }
    }
}

extension VercelContracts4.V1.User: HTTP.Interface {}

extension VercelContracts4.V1.User.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/user"
        HTTP.Body.json(VercelContracts4.V1.User.Request.Delete.self)
    }
}

extension VercelContracts4.V1.User {
    public enum Request {}
}

extension VercelContracts4.V1.User.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var reasons: [Vercel.Reasons]?

        public init(reasons: [Vercel.Reasons]? = nil) {
            self.reasons = reasons
        }
    }
}

extension VercelContracts4.V1.User {
    public enum Reply {}
}

extension VercelContracts4.V1.User.Reply {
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
