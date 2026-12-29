import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactInformation: Hashable, Sendable, JSON.Coded {
        @Named("firstName")
        public var firstName: String
        @Named("lastName")
        public var lastName: String
        public var email: String
        public var phone: String
        public var address1: String
        public var city: String
        public var state: String
        public var zip: String
        public var country: String
        public var address2: String?
        @Named("companyName")
        public var companyName: String?
        public var fax: String?
        public var additional: [String: [String: String]]?

        public init(
            firstName: String,
            lastName: String,
            email: String,
            phone: String,
            address1: String,
            city: String,
            state: String,
            zip: String,
            country: String,
            address2: String? = nil,
            companyName: String? = nil,
            fax: String? = nil,
            additional: [String: [String: String]]? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.phone = phone
            self.address1 = address1
            self.city = city
            self.state = state
            self.zip = zip
            self.country = country
            self.address2 = address2
            self.companyName = companyName
            self.fax = fax
            self.additional = additional
        }
    }
}
