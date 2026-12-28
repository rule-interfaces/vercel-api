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

extension VercelContracts10.V2.Tags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func get(
                teamSlug: String,
                projectSlug: String,
                repositoryName: String,
                _ query: VercelContracts10.V2.Tags.List.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts10.V2.Tags.List.Reply.Get
        }
    }
}

extension VercelContracts10.V2.Tags.List: HTTP.Interface {}

extension VercelContracts10.V2.Tags.List.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2"
        \.teamSlug
        \.projectSlug
        \.repositoryName
        "tags/list"
        HTTP.Query.form(VercelContracts10.V2.Tags.List.Request.GetQuery.self)
    }
}

extension VercelContracts10.V2.Tags.List {
    public enum Request {}
}

extension VercelContracts10.V2.Tags.List.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var n: Int64?
        public var last: String?

        public init(n: Int64? = nil, last: String? = nil) {
            self.n = n
            self.last = last
        }
    }
}

extension VercelContracts10.V2.Tags.List {
    public enum Reply {}
}

extension VercelContracts10.V2.Tags.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var tags: [String]

        public init(name: String, tags: [String]) {
            self.name = name
            self.tags = tags
        }
    }
}
