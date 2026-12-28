import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts7.V1.Kms.Issuers.Sign {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func create(issuerId: String, _ request: VercelContracts7.V1.Kms.Issuers.Sign.Token.Request.Create) async throws(Vercel.Failure) -> VercelContracts7.V1.Kms.Issuers.Sign.Token.Reply.Create
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Sign.Token: HTTP.Interface {}

extension VercelContracts7.V1.Kms.Issuers.Sign.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/kms/issuers"
        \.issuerId
        "sign/token"
        HTTP.Body.json(VercelContracts7.V1.Kms.Issuers.Sign.Token.Request.Create.self)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Sign.Token {
    public enum Request {}
}

extension VercelContracts7.V1.Kms.Issuers.Sign.Token.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var claims: JSON?
        public var headers: JSON?
        public var ttl: Double?

        public init(claims: JSON? = nil, headers: JSON? = nil, ttl: Double? = nil) {
            self.claims = claims
            self.headers = headers
            self.ttl = ttl
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Sign.Token {
    public enum Reply {}
}

extension VercelContracts7.V1.Kms.Issuers.Sign.Token.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var algorithm: String
        public var fingerprint: String
        @Named("keyId")
        public var keyId: String
        public var token: String

        public init(algorithm: String, fingerprint: String, keyId: String, token: String) {
            self.algorithm = algorithm
            self.fingerprint = fingerprint
            self.keyId = keyId
            self.token = token
        }
    }
}
