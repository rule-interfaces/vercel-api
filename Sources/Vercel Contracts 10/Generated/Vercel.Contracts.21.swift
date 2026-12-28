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

extension VercelContracts10.V2.VercelCi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Branches: Branches.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts10.V2.VercelCi.Branches.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts10.V2.VercelCi.Branches.Reply.List
        }
    }
}

extension VercelContracts10.V2.VercelCi.Branches: HTTP.Interface {}

extension VercelContracts10.V2.VercelCi.Branches.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/vercel-ci/branches"
        HTTP.Query.form(VercelContracts10.V2.VercelCi.Branches.Request.ListQuery.self)
    }
}

extension VercelContracts10.V2.VercelCi.Branches {
    public enum Request {}
}

extension VercelContracts10.V2.VercelCi.Branches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var query: String?
        public var limit: Double?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(query: String? = nil, limit: Double? = nil, teamId: String? = nil, slug: String? = nil) {
            self.query = query
            self.limit = limit
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.V2.VercelCi.Branches {
    public enum Reply {}
}

extension VercelContracts10.V2.VercelCi.Branches.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var branches: [VercelContracts10.V2.VercelCi.Branches.Reply.List.Branches]

        public init(branches: [VercelContracts10.V2.VercelCi.Branches.Reply.List.Branches]) {
            self.branches = branches
        }
    }
}

extension VercelContracts10.V2.VercelCi.Branches.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Branches: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var count: Double

        public init(name: String, count: Double) {
            self.name = name
            self.count = count
        }
    }
}
