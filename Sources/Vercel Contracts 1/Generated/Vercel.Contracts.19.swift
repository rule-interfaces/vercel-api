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
public import Vercel_Types_3

extension VercelContracts1.V1.BulkRedirects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Restore: Restore.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts1.V1.BulkRedirects.Restore.Request.CreateQuery,
                _ request: VercelContracts1.V1.BulkRedirects.Restore.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.BulkRedirects.Restore.Reply.Create
        }
    }
}

extension VercelContracts1.V1.BulkRedirects.Restore: HTTP.Interface {}

extension VercelContracts1.V1.BulkRedirects.Restore.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/bulk-redirects/restore"
        HTTP.Query.form(VercelContracts1.V1.BulkRedirects.Restore.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts1.V1.BulkRedirects.Restore.Request.Create.self)
    }
}

extension VercelContracts1.V1.BulkRedirects.Restore {
    public enum Request {}
}

extension VercelContracts1.V1.BulkRedirects.Restore.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.BulkRedirects.Restore.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var redirects: [String]
        public var name: String?

        public init(redirects: [String], name: String? = nil) {
            self.redirects = redirects
            self.name = name
        }
    }
}

extension VercelContracts1.V1.BulkRedirects.Restore {
    public enum Reply {}
}

extension VercelContracts1.V1.BulkRedirects.Restore.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("failedToRestore")
        public var failedToRestore: [String]
        public var restored: [String]
        public var version: Vercel.Version

        public init(failedToRestore: [String], restored: [String], version: Vercel.Version) {
            self.failedToRestore = failedToRestore
            self.restored = restored
            self.version = version
        }
    }
}
