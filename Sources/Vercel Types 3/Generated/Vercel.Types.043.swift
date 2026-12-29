import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SigningKeys: Hashable, Sendable, JSON.Coded {
        public var algorithm: String
        @Named("createdAt")
        public var createdAt: String
        @Named("issuerId")
        public var issuerId: String
        @Named("keyId")
        public var keyId: String
        @Named("publicKeyFingerprint")
        public var publicKeyFingerprint: String
        public var status: Vercel.SigningKeys.Status
        @Named("updatedAt")
        public var updatedAt: String
        @Named("activateAt")
        public var activateAt: String?
        @Named("activatedAt")
        public var activatedAt: String?
        @Named("certificatePem")
        public var certificatePem: String?
        @Named("importKeyId")
        public var importKeyId: String?
        @Named("publicKey")
        public var publicKey: Vercel.SigningKeys.PublicKey?
        @Named("publicKeyPem")
        public var publicKeyPem: String?
        @Named("revokeAt")
        public var revokeAt: String?

        public init(
            algorithm: String,
            createdAt: String,
            issuerId: String,
            keyId: String,
            publicKeyFingerprint: String,
            status: Vercel.SigningKeys.Status,
            updatedAt: String,
            activateAt: String? = nil,
            activatedAt: String? = nil,
            certificatePem: String? = nil,
            importKeyId: String? = nil,
            publicKey: Vercel.SigningKeys.PublicKey? = nil,
            publicKeyPem: String? = nil,
            revokeAt: String? = nil
        ) {
            self.algorithm = algorithm
            self.createdAt = createdAt
            self.issuerId = issuerId
            self.keyId = keyId
            self.publicKeyFingerprint = publicKeyFingerprint
            self.status = status
            self.updatedAt = updatedAt
            self.activateAt = activateAt
            self.activatedAt = activatedAt
            self.certificatePem = certificatePem
            self.importKeyId = importKeyId
            self.publicKey = publicKey
            self.publicKeyPem = publicKeyPem
            self.revokeAt = revokeAt
        }
    }
}

extension Vercel.SigningKeys.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "revoking": .revoking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .revoking: "revoking"
        case .other(let value): value
        }
    }
}

extension Vercel.SigningKeys {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicKey: Hashable, Sendable, JSON.Coded {
        public var alg: String?
        public var keyOps: [String]?
        public var kid: String?
        public var kty: String?
        public var use: String?
        public var x5c: [String]?
        @Named("x5t#S256")
        public var x5tS256: String?

        public init(alg: String? = nil, keyOps: [String]? = nil, kid: String? = nil, kty: String? = nil, use: String? = nil, x5c: [String]? = nil, x5tS256: String? = nil) {
            self.alg = alg
            self.keyOps = keyOps
            self.kid = kid
            self.kty = kty
            self.use = use
            self.x5c = x5c
            self.x5tS256 = x5tS256
        }
    }
}

extension Vercel.SigningKeys {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case revoking
        case other(String)
    }
}
