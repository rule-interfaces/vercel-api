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
    public struct Message: Message.Interface, Sendable {
        public protocol Interface {
            func create(
                issuerId: String,
                _ request: VercelContracts7.V1.Kms.Issuers.Sign.Message.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts7.V1.Kms.Issuers.Sign.Message.Reply.Create
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Sign.Message: HTTP.Interface {}

extension VercelContracts7.V1.Kms.Issuers.Sign.Message.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/kms/issuers"
        \.issuerId
        "sign/message"
        HTTP.Body.json(VercelContracts7.V1.Kms.Issuers.Sign.Message.Request.Create.self)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Sign.Message {
    public enum Request {}
}

extension VercelContracts7.V1.Kms.Issuers.Sign.Message.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Sign.Message {
    public enum Reply {}
}

extension VercelContracts7.V1.Kms.Issuers.Sign.Message.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var algorithm: String
        public var fingerprint: String
        @Named("keyId")
        public var keyId: String
        public var signature: String

        public init(algorithm: String, fingerprint: String, keyId: String, signature: String) {
            self.algorithm = algorithm
            self.fingerprint = fingerprint
            self.keyId = keyId
            self.signature = signature
        }
    }
}
