import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake)
    public struct CreateAiGatewayByokCredentialReply: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("createdAt")
        public var createdAt: Double
        @Named("credentialId")
        public var credentialId: String
        @Named("lastFourChars")
        public var lastFourChars: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        @Named("providerSlug")
        public var providerSlug: String
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("zeroDataRetention")
        public var zeroDataRetention: Bool
        @Named("rotatedAt")
        public var rotatedAt: Double?

        public init(
            active: Bool,
            createdAt: Double,
            credentialId: String,
            lastFourChars: String,
            name: String,
            ownerId: String,
            providerSlug: String,
            updatedAt: Double,
            zeroDataRetention: Bool,
            rotatedAt: Double? = nil
        ) {
            self.active = active
            self.createdAt = createdAt
            self.credentialId = credentialId
            self.lastFourChars = lastFourChars
            self.name = name
            self.ownerId = ownerId
            self.providerSlug = providerSlug
            self.updatedAt = updatedAt
            self.zeroDataRetention = zeroDataRetention
            self.rotatedAt = rotatedAt
        }
    }
}
