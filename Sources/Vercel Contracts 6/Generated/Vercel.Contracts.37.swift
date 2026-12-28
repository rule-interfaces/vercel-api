public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts6.V1.Installations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Account: Account.Interface, Sendable {
        public protocol Interface {
            func get(integrationConfigurationId: String) async throws(Vercel.Failure) -> VercelContracts6.V1.Installations.Account.Reply.Get
        }
    }
}

extension VercelContracts6.V1.Installations.Account: HTTP.Interface {}

extension VercelContracts6.V1.Installations.Account.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/installations"
        \.integrationConfigurationId
        "account"
    }
}

extension VercelContracts6.V1.Installations.Account {
    public enum Reply {}
}

extension VercelContracts6.V1.Installations.Account.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var contacts: [VercelContracts6.V1.Installations.Account.Reply.Get.Contacts]
        public var url: String
        public var contact: VercelContracts6.V1.Installations.Account.Reply.Get.Contact?
        public var name: String?

        public init(
            contacts: [VercelContracts6.V1.Installations.Account.Reply.Get.Contacts],
            url: String,
            contact: VercelContracts6.V1.Installations.Account.Reply.Get.Contact? = nil,
            name: String? = nil
        ) {
            self.contacts = contacts
            self.url = url
            self.contact = contact
            self.name = name
        }
    }
}

extension VercelContracts6.V1.Installations.Account.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contact: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var name: String?

        public init(email: String, name: String? = nil) {
            self.email = email
            self.name = name
        }
    }
}

extension VercelContracts6.V1.Installations.Account.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contacts: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var name: String?

        public init(email: String, name: String? = nil) {
            self.email = email
            self.name = name
        }
    }
}
