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

extension VercelContracts6.V3.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func snapshot(
                sessionId: String,
                _ query: VercelContracts6.V3.Sandboxes.Sessions.Request.SnapshotQuery,
                _ request: VercelContracts6.V3.Sandboxes.Sessions.Request.Snapshot
            ) async throws(Vercel.Failure) -> Vercel.CreateSandboxesSessionsBySessionIdSnapshotV2Reply
        }
    }
}

extension VercelContracts6.V3.Sandboxes.Sessions: HTTP.Interface {}

extension VercelContracts6.V3.Sandboxes.Sessions.Snapshot: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/sandboxes/sessions"
        \.sessionId
        "snapshot"
        HTTP.Query.form(VercelContracts6.V3.Sandboxes.Sessions.Request.SnapshotQuery.self)
        HTTP.Body.json(VercelContracts6.V3.Sandboxes.Sessions.Request.Snapshot.self)
    }
}

extension VercelContracts6.V3.Sandboxes.Sessions {
    public enum Request {}
}

extension VercelContracts6.V3.Sandboxes.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SnapshotQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V3.Sandboxes.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Snapshot: Hashable, Sendable, JSON.Coded {
        public var expiration: Int64?

        public init(expiration: Int64? = nil) {
            self.expiration = expiration
        }
    }
}
