public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts6.V1.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invites: Invites.Interface, Sendable {
        public protocol Interface {
            func delete(teamId: String, inviteId: String) async throws(Vercel.Failure) -> VercelContracts6.V1.Teams.Invites.Reply.Delete
        }
    }
}

extension VercelContracts6.V1.Teams.Invites: HTTP.Interface {}

extension VercelContracts6.V1.Teams.Invites.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/teams"
        \.teamId
        "invites"
        \.inviteId
    }
}

extension VercelContracts6.V1.Teams.Invites {
    public enum Reply {}
}

extension VercelContracts6.V1.Teams.Invites.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
