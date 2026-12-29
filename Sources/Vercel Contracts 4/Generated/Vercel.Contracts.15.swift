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

extension VercelContracts4.V1.Organizations.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dsync: Dsync.Interface, Sendable {
        public protocol Interface {
            func replace(
                organizationId: String,
                targetTeamId: String,
                _ query: VercelContracts4.V1.Organizations.Teams.Dsync.Request.ReplaceQuery,
                _ request: VercelContracts4.V1.Organizations.Teams.Dsync.Request.Replace
            ) async throws(Vercel.Failure) -> VercelContracts4.V1.Organizations.Teams.Dsync.Reply.Replace
        }
    }
}

extension VercelContracts4.V1.Organizations.Teams.Dsync: HTTP.Interface {}

extension VercelContracts4.V1.Organizations.Teams.Dsync.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/organizations"
        \.organizationId
        "teams"
        \.targetTeamId
        "dsync"
        HTTP.Query.form(VercelContracts4.V1.Organizations.Teams.Dsync.Request.ReplaceQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Organizations.Teams.Dsync.Request.Replace.self)
    }
}

extension VercelContracts4.V1.Organizations.Teams.Dsync {
    public enum Request {}
}

extension VercelContracts4.V1.Organizations.Teams.Dsync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var slug: String?
        @Named("teamId")
        public var teamId: String?

        public init(slug: String? = nil, teamId: String? = nil) {
            self.slug = slug
            self.teamId = teamId
        }
    }
}

extension VercelContracts4.V1.Organizations.Teams.Dsync.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("dsyncMode")
        public var dsyncMode: VercelContracts4.V1.Organizations.Teams.Dsync.Request.Replace.DsyncMode
        @Named("overrideLockout")
        public var overrideLockout: Bool?
        @Named("replaceLocalDirectory")
        public var replaceLocalDirectory: Bool?

        public init(dsyncMode: VercelContracts4.V1.Organizations.Teams.Dsync.Request.Replace.DsyncMode, overrideLockout: Bool? = nil, replaceLocalDirectory: Bool? = nil) {
            self.dsyncMode = dsyncMode
            self.overrideLockout = overrideLockout
            self.replaceLocalDirectory = replaceLocalDirectory
        }
    }
}

extension VercelContracts4.V1.Organizations.Teams.Dsync {
    public enum Reply {}
}

extension VercelContracts4.V1.Organizations.Teams.Dsync.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("dsyncExitStartedAt")
        public var dsyncExitStartedAt: String
        @Named("dsyncMode")
        public var dsyncMode: VercelContracts4.V1.Organizations.Teams.Dsync.Reply.Replace.DsyncMode
        @Named("organizationId")
        public var organizationId: String
        @Named("teamId")
        public var teamId: String

        public init(dsyncExitStartedAt: String, dsyncMode: VercelContracts4.V1.Organizations.Teams.Dsync.Reply.Replace.DsyncMode, organizationId: String, teamId: String) {
            self.dsyncExitStartedAt = dsyncExitStartedAt
            self.dsyncMode = dsyncMode
            self.organizationId = organizationId
            self.teamId = teamId
        }
    }
}

extension VercelContracts4.V1.Organizations.Teams.Dsync.Request.Replace.DsyncMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "organization": .organization
            case "team": .team
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .organization: "organization"
        case .team: "team"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Organizations.Teams.Dsync.Request.Replace {
    public enum DsyncMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case team
        case other(String)
    }
}

extension VercelContracts4.V1.Organizations.Teams.Dsync.Reply.Replace.DsyncMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "organization": .organization
            case "team": .team
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .organization: "organization"
        case .team: "team"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Organizations.Teams.Dsync.Reply.Replace {
    public enum DsyncMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case team
        case other(String)
    }
}
