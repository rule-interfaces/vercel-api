import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplacePrices: Hashable, Sendable, JSON.Coded {
        @Named("fixedPriceQuantity")
        public var fixedPriceQuantity: Double
        @Named("replacesPriceId")
        public var replacesPriceId: String

        public init(fixedPriceQuantity: Double, replacesPriceId: String) {
            self.fixedPriceQuantity = fixedPriceQuantity
            self.replacesPriceId = replacesPriceId
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        @Named("pendingSubscriptionChangeId")
        public var pendingSubscriptionChangeId: String

        public init(pendingSubscriptionChangeId: String) {
            self.pendingSubscriptionChangeId = pendingSubscriptionChangeId
        }
    }
}
