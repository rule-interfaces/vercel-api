import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Vercel_Types

extension VercelContracts10.V10.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Promote: Promote.Interface, Sendable {
        public protocol Interface {
            func update(
                idOrName: String,
                deploymentId: String,
                _ query: VercelContracts10.V10.Projects.Promote.Request.UpdateQuery
            ) async throws(Vercel.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
        }
    }
}

extension VercelContracts10.V10.Projects.Promote: HTTP.Interface {}

extension VercelContracts10.V10.Projects.Promote.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v10/projects"
        \.idOrName
        "promote"
        \.deploymentId
        HTTP.Query.form(VercelContracts10.V10.Projects.Promote.Request.UpdateQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Vercel.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: Vercel.Failure.refusal)
    }
}

extension VercelContracts10.V10.Projects.Promote {
    public enum Request {}
}

extension VercelContracts10.V10.Projects.Promote.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}
