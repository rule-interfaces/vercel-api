import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next8: Hashable, Sendable, JSON.Coded {
        public var expiration: String?
        @Named("expirationCanceled")
        public var expirationCanceled: String?
        @Named("expirationErrored")
        public var expirationErrored: String?
        @Named("expirationProduction")
        public var expirationProduction: String?

        public init(expiration: String? = nil, expirationCanceled: String? = nil, expirationErrored: String? = nil, expirationProduction: String? = nil) {
            self.expiration = expiration
            self.expirationCanceled = expirationCanceled
            self.expirationErrored = expirationErrored
            self.expirationProduction = expirationProduction
        }
    }
}
