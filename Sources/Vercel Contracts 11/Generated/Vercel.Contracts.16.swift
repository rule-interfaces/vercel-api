public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_1

extension VercelContracts11.V5.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func get(tokenId: String) async throws(Vercel.Failure) -> VercelContracts11.V5.User.Tokens.Reply.Get
        }
    }
}

extension VercelContracts11.V5.User.Tokens: HTTP.Interface {}

extension VercelContracts11.V5.User.Tokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v5/user/tokens"
        \.tokenId
    }
}

extension VercelContracts11.V5.User.Tokens {
    public enum Reply {}
}

extension VercelContracts11.V5.User.Tokens.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var token: Vercel.AuthToken

        public init(token: Vercel.AuthToken) {
            self.token = token
        }
    }
}
