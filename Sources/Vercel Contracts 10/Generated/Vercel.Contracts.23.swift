import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts10.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aliases: Aliases.Interface, Sendable {
        public protocol Interface {
            func delete(aliasId: String, _ query: VercelContracts10.V2.Aliases.Request.DeleteQuery) async throws(Vercel.Failure) -> VercelContracts10.V2.Aliases.Reply.Delete
        }
    }
}

extension VercelContracts10.V2.Aliases: HTTP.Interface {}

extension VercelContracts10.V2.Aliases.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/aliases"
        \.aliasId
        HTTP.Query.form(VercelContracts10.V2.Aliases.Request.DeleteQuery.self)
    }
}

extension VercelContracts10.V2.Aliases {
    public enum Request {}
}

extension VercelContracts10.V2.Aliases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.V2.Aliases {
    public enum Reply {}
}

extension VercelContracts10.V2.Aliases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public let status: VercelContracts10.V2.Aliases.Reply.Delete.Status

        public init() {
            self.status = .success
        }

        private init(status: VercelContracts10.V2.Aliases.Reply.Delete.Status) {
            self.status = status
        }
    }
}

extension VercelContracts10.V2.Aliases.Reply.Delete.Status {
    public var description: String { rawValue }
}

extension VercelContracts10.V2.Aliases.Reply.Delete {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success = "SUCCESS"
    }
}
