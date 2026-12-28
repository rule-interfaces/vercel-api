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
public import Vercel_Types_2

extension VercelContracts11.V3.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func snapshot(
                sessionId: String,
                _ query: VercelContracts11.V3.Sandboxes.Sessions.Request.SnapshotQuery,
                _ request: VercelContracts11.V3.Sandboxes.Sessions.Request.Snapshot
            ) async throws(Vercel.Failure) -> VercelContracts11.V3.Sandboxes.Sessions.Reply.Snapshot
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Sessions: HTTP.Interface {}

extension VercelContracts11.V3.Sandboxes.Sessions.Snapshot: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/sandboxes/sessions"
        \.sessionId
        "snapshot"
        HTTP.Query.form(VercelContracts11.V3.Sandboxes.Sessions.Request.SnapshotQuery.self)
        HTTP.Body.json(VercelContracts11.V3.Sandboxes.Sessions.Request.Snapshot.self)
    }
}

extension VercelContracts11.V3.Sandboxes.Sessions {
    public enum Request {}
}

extension VercelContracts11.V3.Sandboxes.Sessions.Request {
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

extension VercelContracts11.V3.Sandboxes.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Snapshot: Hashable, Sendable, JSON.Coded {
        public var expiration: Int64?

        public init(expiration: Int64? = nil) {
            self.expiration = expiration
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Sessions {
    public enum Reply {}
}

extension VercelContracts11.V3.Sandboxes.Sessions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Snapshot: Hashable, Sendable, JSON.Coded {
        public var session: Vercel.Session
        public var snapshot: Vercel.Snapshot

        @inline(never)
        public init(session: Vercel.Session, snapshot: Vercel.Snapshot) {
            self.session = session
            self.snapshot = snapshot
        }
    }
}
