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

extension VercelContracts1.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SharedConnectLinks: SharedConnectLinks.Interface, Sendable {
        public protocol Interface {
            func update(
                idOrName: String,
                _ query: VercelContracts1.V1.Projects.SharedConnectLinks.Request.UpdateQuery,
                _ request: VercelContracts1.V1.Projects.SharedConnectLinks.Request.Update
            ) async throws(Vercel.Failure) -> [VercelContracts1.V1.Projects.SharedConnectLinks.Reply.Update]
        }
    }
}

extension VercelContracts1.V1.Projects.SharedConnectLinks: HTTP.Interface {}

extension VercelContracts1.V1.Projects.SharedConnectLinks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.idOrName
        "shared-connect-links"
        HTTP.Query.form(VercelContracts1.V1.Projects.SharedConnectLinks.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Projects.SharedConnectLinks.Request.Update.self)
    }
}

extension VercelContracts1.V1.Projects.SharedConnectLinks {
    public enum Request {}
}

extension VercelContracts1.V1.Projects.SharedConnectLinks.Request {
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

extension VercelContracts1.V1.Projects.SharedConnectLinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var builds: Bool?
        public var regions: [String]?

        public init(builds: Bool? = nil, regions: [String]? = nil) {
            self.builds = builds
            self.regions = regions
        }
    }
}

extension VercelContracts1.V1.Projects.SharedConnectLinks {
    public enum Reply {}
}

extension VercelContracts1.V1.Projects.SharedConnectLinks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("buildsEnabled")
        public var buildsEnabled: Bool
        @Named("connectConfigurationId")
        public var connectConfigurationId: String
        @Named("createdAt")
        public var createdAt: Double
        @Named("envId")
        public var envId: VercelContracts1.V1.Projects.SharedConnectLinks.Reply.Update.EnvId
        public var passive: Bool
        @Named("updatedAt")
        public var updatedAt: Double
        public var aws: VercelContracts1.V1.Projects.SharedConnectLinks.Reply.Update.Aws?
        public var dc: String?

        public init(
            buildsEnabled: Bool,
            connectConfigurationId: String,
            createdAt: Double,
            envId: VercelContracts1.V1.Projects.SharedConnectLinks.Reply.Update.EnvId,
            passive: Bool,
            updatedAt: Double,
            aws: VercelContracts1.V1.Projects.SharedConnectLinks.Reply.Update.Aws? = nil,
            dc: String? = nil
        ) {
            self.buildsEnabled = buildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.createdAt = createdAt
            self.envId = envId
            self.passive = passive
            self.updatedAt = updatedAt
            self.aws = aws
            self.dc = dc
        }
    }
}

extension VercelContracts1.V1.Projects.SharedConnectLinks.Reply.Update.EnvId.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.SharedConnectLinks.Reply.Update.EnvId {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts1.V1.Projects.SharedConnectLinks.Reply.Update.EnvId.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try VercelContracts1.V1.Projects.SharedConnectLinks.Reply.Update.EnvId.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.SharedConnectLinks.Reply.Update.EnvId {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.SharedConnectLinks.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Aws: Hashable, Sendable, JSON.Coded {
        @Named("subnetIds")
        public var subnetIds: [String]
        @Named("securityGroupId")
        public var securityGroupId: String?

        public init(subnetIds: [String], securityGroupId: String? = nil) {
            self.subnetIds = subnetIds
            self.securityGroupId = securityGroupId
        }
    }
}

extension VercelContracts1.V1.Projects.SharedConnectLinks.Reply.Update {
    public enum EnvId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(VercelContracts1.V1.Projects.SharedConnectLinks.Reply.Update.EnvId.Choice)
        case other(JSON)
    }
}
