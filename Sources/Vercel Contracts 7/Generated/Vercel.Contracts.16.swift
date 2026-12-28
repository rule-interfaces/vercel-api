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

extension VercelContracts7.V1.Microfrontends {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Group: Group.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts7.V1.Microfrontends.Group.Request.CreateQuery,
                _ request: VercelContracts7.V1.Microfrontends.Group.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts7.V1.Microfrontends.Group.Reply.Create
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Group: HTTP.Interface {}

extension VercelContracts7.V1.Microfrontends.Group.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/microfrontends/group"
        HTTP.Query.form(VercelContracts7.V1.Microfrontends.Group.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts7.V1.Microfrontends.Group.Request.Create.self)
    }
}

extension VercelContracts7.V1.Microfrontends.Group {
    public enum Request {}
}

extension VercelContracts7.V1.Microfrontends.Group.Request {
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

extension VercelContracts7.V1.Microfrontends.Group.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("groupName")
        public var groupName: String
        @Named("defaultApp")
        public var defaultApp: VercelContracts7.V1.Microfrontends.Group.Request.Create.DefaultApp
        @Named("otherApplications")
        public var otherApplications: [VercelContracts7.V1.Microfrontends.Group.Request.Create.OtherApplications]

        public init(
            groupName: String,
            defaultApp: VercelContracts7.V1.Microfrontends.Group.Request.Create.DefaultApp,
            otherApplications: [VercelContracts7.V1.Microfrontends.Group.Request.Create.OtherApplications]
        ) {
            self.groupName = groupName
            self.defaultApp = defaultApp
            self.otherApplications = otherApplications
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Group {
    public enum Reply {}
}

extension VercelContracts7.V1.Microfrontends.Group.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("newMicrofrontendsGroup")
        public var newMicrofrontendsGroup: VercelContracts7.V1.Microfrontends.Group.Reply.Create.NewMicrofrontendsGroup

        public init(newMicrofrontendsGroup: VercelContracts7.V1.Microfrontends.Group.Reply.Create.NewMicrofrontendsGroup) {
            self.newMicrofrontendsGroup = newMicrofrontendsGroup
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Group.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultApp: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("defaultRoute")
        public var defaultRoute: String?

        public init(projectId: String, defaultRoute: String? = nil) {
            self.projectId = projectId
            self.defaultRoute = defaultRoute
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Group.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtherApplications: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("defaultRoute")
        public var defaultRoute: String?

        public init(projectId: String, defaultRoute: String? = nil) {
            self.projectId = projectId
            self.defaultRoute = defaultRoute
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Group.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NewMicrofrontendsGroup: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("enablePolyrepoBranchRouting")
        public var enablePolyrepoBranchRouting: Bool
        @Named("fallbackEnvironment")
        public var fallbackEnvironment: String
        public var id: String
        public var name: String
        public var slug: String
        @Named("updatedAt")
        public var updatedAt: Double

        public init(createdAt: Double, enablePolyrepoBranchRouting: Bool, fallbackEnvironment: String, id: String, name: String, slug: String, updatedAt: Double) {
            self.createdAt = createdAt
            self.enablePolyrepoBranchRouting = enablePolyrepoBranchRouting
            self.fallbackEnvironment = fallbackEnvironment
            self.id = id
            self.name = name
            self.slug = slug
            self.updatedAt = updatedAt
        }
    }
}
