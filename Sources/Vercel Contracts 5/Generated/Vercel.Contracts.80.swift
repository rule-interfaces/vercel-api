public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_1
public import Vercel_Types_3

extension VercelContracts5.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Vercel.Failure) -> VercelContracts5.V2.User.Reply.Get
        }
    }
}

extension VercelContracts5.V2.User: HTTP.Interface {}

extension VercelContracts5.V2.User.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/user"
    }
}

extension VercelContracts5.V2.User {
    public enum Reply {}
}

extension VercelContracts5.V2.User.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var user: VercelContracts5.V2.User.Reply.Get.User

        public init(user: VercelContracts5.V2.User.Reply.Get.User) {
            self.user = user
        }
    }
}

extension VercelContracts5.V2.User.Reply.Get.User {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["limited"] == .bool(true) { return .authUserLimited(try Vercel.AuthUserLimited.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["createdAt", "email", "hasTrialAvailable", "id", "resourceConfig", "stagingPrefix", "username"]) {
                    return .authUser(try Vercel.AuthUser.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .authUser(let value): try Vercel.AuthUser.coder.json(value)
                case .authUserLimited(let value): try Vercel.AuthUserLimited.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V2.User.Reply.Get {
    public enum User: Hashable, Sendable, JSON.Coded {
        indirect case authUser(Vercel.AuthUser)
        indirect case authUserLimited(Vercel.AuthUserLimited)
        case other(JSON)
    }
}
