public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discounts: Hashable, Sendable, JSON.Coded {
        @Named("billingPlanId")
        public var billingPlanId: String
        public var name: String
        public var amount: String
        @Named("resourceId")
        public var resourceId: String?
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var details: String?

        public init(
            billingPlanId: String,
            name: String,
            amount: String,
            resourceId: String? = nil,
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            details: String? = nil
        ) {
            self.billingPlanId = billingPlanId
            self.name = name
            self.amount = amount
            self.resourceId = resourceId
            self.start = start
            self.end = end
            self.details = details
        }
    }
}
