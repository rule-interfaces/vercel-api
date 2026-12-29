import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataCache: Hashable, Sendable, JSON.Coded {
        @Named("userDisabled")
        public var userDisabled: Bool
        @Named("storageSizeBytes")
        public var storageSizeBytes: Double?
        public var unlimited: Bool?

        public init(userDisabled: Bool, storageSizeBytes: Double? = nil, unlimited: Bool? = nil) {
            self.userDisabled = userDisabled
            self.storageSizeBytes = storageSizeBytes
            self.unlimited = unlimited
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultExpirationSettings: Hashable, Sendable, JSON.Coded {
        @Named("deploymentsToKeep")
        public var deploymentsToKeep: Double?
        @Named("expirationDays")
        public var expirationDays: Double?
        @Named("expirationDaysCanceled")
        public var expirationDaysCanceled: Double?
        @Named("expirationDaysErrored")
        public var expirationDaysErrored: Double?
        @Named("expirationDaysProduction")
        public var expirationDaysProduction: Double?

        public init(
            deploymentsToKeep: Double? = nil,
            expirationDays: Double? = nil,
            expirationDaysCanceled: Double? = nil,
            expirationDaysErrored: Double? = nil,
            expirationDaysProduction: Double? = nil
        ) {
            self.deploymentsToKeep = deploymentsToKeep
            self.expirationDays = expirationDays
            self.expirationDaysCanceled = expirationDaysCanceled
            self.expirationDaysErrored = expirationDaysErrored
            self.expirationDaysProduction = expirationDaysProduction
        }
    }
}
