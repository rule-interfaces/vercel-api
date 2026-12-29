import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts3.V1.Installations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Member: Member.Interface, Sendable {
        public protocol Interface {
            func get(integrationConfigurationId: String, memberId: String) async throws(Vercel.Failure) -> VercelContracts3.V1.Installations.Member.Reply.Get
        }
    }
}

extension VercelContracts3.V1.Installations.Member: HTTP.Interface {}

extension VercelContracts3.V1.Installations.Member.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/installations"
        \.integrationConfigurationId
        "member"
        \.memberId
    }
}

extension VercelContracts3.V1.Installations.Member {
    public enum Reply {}
}

extension VercelContracts3.V1.Installations.Member.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var role: VercelContracts3.V1.Installations.Member.Reply.Get.Role
        @Named("globalUserId")
        public var globalUserId: String?
        @Named("userEmail")
        public var userEmail: String?

        public init(id: String, role: VercelContracts3.V1.Installations.Member.Reply.Get.Role, globalUserId: String? = nil, userEmail: String? = nil) {
            self.id = id
            self.role = role
            self.globalUserId = globalUserId
            self.userEmail = userEmail
        }
    }
}

extension VercelContracts3.V1.Installations.Member.Reply.Get.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADMIN": .admin
            case "USER": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "ADMIN"
        case .user: "USER"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Installations.Member.Reply.Get {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case user
        case other(String)
    }
}
