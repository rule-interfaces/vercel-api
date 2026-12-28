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

extension VercelContracts2.V1.Projects.Routes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(idOrName: String, _ query: VercelContracts2.V1.Projects.Routes.Versions.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Routes.Versions.Reply.List
            func create(
                idOrName: String,
                _ query: VercelContracts2.V1.Projects.Routes.Versions.Request.CreateQuery,
                _ request: VercelContracts2.V1.Projects.Routes.Versions.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Routes.Versions.Reply.Create
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Versions: HTTP.Interface {}

extension VercelContracts2.V1.Projects.Routes.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "routes/versions"
        HTTP.Query.form(VercelContracts2.V1.Projects.Routes.Versions.Request.ListQuery.self)
    }
}

extension VercelContracts2.V1.Projects.Routes.Versions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.idOrName
        "routes/versions"
        HTTP.Query.form(VercelContracts2.V1.Projects.Routes.Versions.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Projects.Routes.Versions.Request.Create.self)
    }
}

extension VercelContracts2.V1.Projects.Routes.Versions {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.Routes.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Versions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var action: VercelContracts2.V1.Projects.Routes.Versions.Request.Create.Action

        public init(id: String, action: VercelContracts2.V1.Projects.Routes.Versions.Request.Create.Action) {
            self.id = id
            self.action = action
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Versions {
    public enum Reply {}
}

extension VercelContracts2.V1.Projects.Routes.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var versions: [VercelContracts2.V1.Projects.Routes.Versions.Reply.List.Versions]

        public init(versions: [VercelContracts2.V1.Projects.Routes.Versions.Reply.List.Versions]) {
            self.versions = versions
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var version: VercelContracts2.V1.Projects.Routes.Versions.Reply.Create.Version

        public init(version: VercelContracts2.V1.Projects.Routes.Versions.Reply.Create.Version) {
            self.version = version
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Versions.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Versions: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String
        public var id: String
        @Named("lastModified")
        public var lastModified: Double
        @Named("s3Key")
        public var s3Key: String
        public var alias: String?
        @Named("isLive")
        public var isLive: Bool?
        @Named("isStaging")
        public var isStaging: Bool?
        @Named("ruleCount")
        public var ruleCount: Double?

        public init(createdBy: String, id: String, lastModified: Double, s3Key: String, alias: String? = nil, isLive: Bool? = nil, isStaging: Bool? = nil, ruleCount: Double? = nil) {
            self.createdBy = createdBy
            self.id = id
            self.lastModified = lastModified
            self.s3Key = s3Key
            self.alias = alias
            self.isLive = isLive
            self.isStaging = isStaging
            self.ruleCount = ruleCount
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Versions.Request.Create.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "promote": .promote
            case "restore": .restore
            case "discard": .discard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .promote: "promote"
        case .restore: "restore"
        case .discard: "discard"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Versions.Request.Create {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promote
        case restore
        case discard
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Versions.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String
        public var id: String
        @Named("lastModified")
        public var lastModified: Double
        @Named("s3Key")
        public var s3Key: String
        public var alias: String?
        @Named("isLive")
        public var isLive: Bool?
        @Named("isStaging")
        public var isStaging: Bool?
        @Named("ruleCount")
        public var ruleCount: Double?

        public init(createdBy: String, id: String, lastModified: Double, s3Key: String, alias: String? = nil, isLive: Bool? = nil, isStaging: Bool? = nil, ruleCount: Double? = nil) {
            self.createdBy = createdBy
            self.id = id
            self.lastModified = lastModified
            self.s3Key = s3Key
            self.alias = alias
            self.isLive = isLive
            self.isStaging = isStaging
            self.ruleCount = ruleCount
        }
    }
}
