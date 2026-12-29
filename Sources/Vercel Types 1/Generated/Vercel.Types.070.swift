import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCertByIdReply: Hashable, Sendable, JSON.Coded {
        @Named("autoRenew")
        public var autoRenew: Bool
        public var cns: [String]
        @Named("createdAt")
        public var createdAt: Double
        @Named("expiresAt")
        public var expiresAt: Double
        public var id: String

        public init(autoRenew: Bool, cns: [String], createdAt: Double, expiresAt: Double, id: String) {
            self.autoRenew = autoRenew
            self.cns = cns
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.id = id
        }
    }
}
