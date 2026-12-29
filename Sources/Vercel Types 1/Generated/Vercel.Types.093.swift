import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator2: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var id: String
        public var username: String
        @Named("customerId")
        public var customerId: String?
        @Named("isDomainReseller")
        public var isDomainReseller: Bool?

        public init(email: String, id: String, username: String, customerId: String? = nil, isDomainReseller: Bool? = nil) {
            self.email = email
            self.id = id
            self.username = username
            self.customerId = customerId
            self.isDomainReseller = isDomainReseller
        }
    }
}
