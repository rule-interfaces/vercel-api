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

extension VercelContracts6.V1.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Microfrontends: Microfrontends.Interface, Sendable {
        public protocol Interface {
            func update(
                teamId: String,
                groupId: String,
                _ query: VercelContracts6.V1.Teams.Microfrontends.Request.UpdateQuery,
                _ request: VercelContracts6.V1.Teams.Microfrontends.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts6.V1.Teams.Microfrontends.Reply.Update
            func delete(teamId: String, groupId: String, _ query: VercelContracts6.V1.Teams.Microfrontends.Request.DeleteQuery) async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts6.V1.Teams.Microfrontends: HTTP.Interface {}

extension VercelContracts6.V1.Teams.Microfrontends.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/teams"
        \.teamId
        "microfrontends"
        \.groupId
        HTTP.Query.form(VercelContracts6.V1.Teams.Microfrontends.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts6.V1.Teams.Microfrontends.Request.Update.self)
    }
}

extension VercelContracts6.V1.Teams.Microfrontends.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/teams"
        \.teamId
        "microfrontends"
        \.groupId
        HTTP.Query.form(VercelContracts6.V1.Teams.Microfrontends.Request.DeleteQuery.self)
    }
}

extension VercelContracts6.V1.Teams.Microfrontends {
    public enum Request {}
}

extension VercelContracts6.V1.Teams.Microfrontends.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var slug: String?

        public init(slug: String? = nil) {
            self.slug = slug
        }
    }
}

extension VercelContracts6.V1.Teams.Microfrontends.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("fallbackEnvironment")
        public var fallbackEnvironment: String?
        @Named("enablePolyrepoBranchRouting")
        public var enablePolyrepoBranchRouting: Bool?

        public init(name: String? = nil, fallbackEnvironment: String? = nil, enablePolyrepoBranchRouting: Bool? = nil) {
            self.name = name
            self.fallbackEnvironment = fallbackEnvironment
            self.enablePolyrepoBranchRouting = enablePolyrepoBranchRouting
        }
    }
}

extension VercelContracts6.V1.Teams.Microfrontends.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var slug: String?

        public init(slug: String? = nil) {
            self.slug = slug
        }
    }
}

extension VercelContracts6.V1.Teams.Microfrontends {
    public enum Reply {}
}

extension VercelContracts6.V1.Teams.Microfrontends.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("updatedMicrofrontendsGroup")
        public var updatedMicrofrontendsGroup: VercelContracts6.V1.Teams.Microfrontends.Reply.Update.UpdatedMicrofrontendsGroup

        public init(updatedMicrofrontendsGroup: VercelContracts6.V1.Teams.Microfrontends.Reply.Update.UpdatedMicrofrontendsGroup) {
            self.updatedMicrofrontendsGroup = updatedMicrofrontendsGroup
        }
    }
}

extension VercelContracts6.V1.Teams.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatedMicrofrontendsGroup: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("enablePolyrepoBranchRouting")
        public var enablePolyrepoBranchRouting: Bool?
        @Named("fallbackEnvironment")
        public var fallbackEnvironment: String?
        public var name: String?
        public var slug: String?

        public init(id: String, enablePolyrepoBranchRouting: Bool? = nil, fallbackEnvironment: String? = nil, name: String? = nil, slug: String? = nil) {
            self.id = id
            self.enablePolyrepoBranchRouting = enablePolyrepoBranchRouting
            self.fallbackEnvironment = fallbackEnvironment
            self.name = name
            self.slug = slug
        }
    }
}
