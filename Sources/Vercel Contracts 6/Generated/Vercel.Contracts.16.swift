import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts6.V1.Teams.Members.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Join: Join.Interface, Sendable {
        public protocol Interface {
            func create(
                teamId: String,
                _ request: VercelContracts6.V1.Teams.Members.Teams.Join.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts6.V1.Teams.Members.Teams.Join.Reply.Create
        }
    }
}

extension VercelContracts6.V1.Teams.Members.Teams.Join: HTTP.Interface {}

extension VercelContracts6.V1.Teams.Members.Teams.Join.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/teams"
        \.teamId
        "members/teams/join"
        HTTP.Body.json(VercelContracts6.V1.Teams.Members.Teams.Join.Request.Create.self)
    }
}

extension VercelContracts6.V1.Teams.Members.Teams.Join {
    public enum Request {}
}

extension VercelContracts6.V1.Teams.Members.Teams.Join.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("inviteCode")
        public var inviteCode: String?

        public init(inviteCode: String? = nil) {
            self.inviteCode = inviteCode
        }
    }
}

extension VercelContracts6.V1.Teams.Members.Teams.Join {
    public enum Reply {}
}

extension VercelContracts6.V1.Teams.Members.Teams.Join.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var from: String
        public var name: String
        public var slug: String
        @Named("teamId")
        public var teamId: String

        public init(from: String, name: String, slug: String, teamId: String) {
            self.from = from
            self.name = name
            self.slug = slug
            self.teamId = teamId
        }
    }
}
