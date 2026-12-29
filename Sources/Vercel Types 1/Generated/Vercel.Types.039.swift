public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Billing: Hashable, Sendable, JSON.Coded {
        @Named("billingPlanId")
        public var billingPlanId: String
        public var name: String
        public var price: String
        public var quantity: Double
        public var units: String
        public var total: String
        @Named("resourceId")
        public var resourceId: String?
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var details: String?

        public init(
            billingPlanId: String,
            name: String,
            price: String,
            quantity: Double,
            units: String,
            total: String,
            resourceId: String? = nil,
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            details: String? = nil
        ) {
            self.billingPlanId = billingPlanId
            self.name = name
            self.price = price
            self.quantity = quantity
            self.units = units
            self.total = total
            self.resourceId = resourceId
            self.start = start
            self.end = end
            self.details = details
        }
    }
}
