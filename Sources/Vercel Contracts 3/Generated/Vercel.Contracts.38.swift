public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Vercel_Types
public import Vercel_Types_2

extension VercelContracts3.V1.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invites: Invites.Interface, Sendable {
        public protocol Interface {
            func delete(teamId: String, inviteId: String) async throws(Vercel.Failure) -> Vercel.Project3
        }
    }
}

extension VercelContracts3.V1.Teams.Invites: HTTP.Interface {}

extension VercelContracts3.V1.Teams.Invites.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/teams"
        \.teamId
        "invites"
        \.inviteId
    }
}
