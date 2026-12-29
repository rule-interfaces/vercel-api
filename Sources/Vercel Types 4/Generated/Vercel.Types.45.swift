public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimDomainOwnershipReply: Hashable, Sendable, JSON.Coded {
        public var domain: Vercel.Domain

        public init(domain: Vercel.Domain) {
            self.domain = domain
        }
    }
}
