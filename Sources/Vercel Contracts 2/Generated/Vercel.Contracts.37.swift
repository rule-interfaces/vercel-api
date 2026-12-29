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

extension VercelContracts2.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Microfrontends: Microfrontends.Interface, Sendable {
        public protocol Interface {
            func update(
                idOrName: String,
                _ query: VercelContracts2.V1.Projects.Microfrontends.Request.UpdateQuery,
                _ request: VercelContracts2.V1.Projects.Microfrontends.Request.Update
            ) async throws(Vercel.Failure) -> Vercel.Projects2
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends: HTTP.Interface {}

extension VercelContracts2.V1.Projects.Microfrontends.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.idOrName
        "microfrontends"
        HTTP.Query.form(VercelContracts2.V1.Projects.Microfrontends.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Projects.Microfrontends.Request.Update.self)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.Microfrontends.Request {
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

extension VercelContracts2.V1.Projects.Microfrontends.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("microfrontendsGroupId")
        public var microfrontendsGroupId: String?
        public var enabled: Bool?
        @Named("isDefaultApp")
        public var isDefaultApp: Bool?
        @Named("defaultRoute")
        public var defaultRoute: String?
        @Named("routeObservabilityToThisProject")
        public var routeObservabilityToThisProject: Bool?
        @Named("doNotRouteWithMicrofrontendsRouting")
        public var doNotRouteWithMicrofrontendsRouting: Bool?
        @Named("doNotInheritDefaultAppManagedRules")
        public var doNotInheritDefaultAppManagedRules: Bool?
        @Named("inheritStandardProtectionAsAll")
        public var inheritStandardProtectionAsAll: Bool?

        public init(
            microfrontendsGroupId: String? = nil,
            enabled: Bool? = nil,
            isDefaultApp: Bool? = nil,
            defaultRoute: String? = nil,
            routeObservabilityToThisProject: Bool? = nil,
            doNotRouteWithMicrofrontendsRouting: Bool? = nil,
            doNotInheritDefaultAppManagedRules: Bool? = nil,
            inheritStandardProtectionAsAll: Bool? = nil
        ) {
            self.microfrontendsGroupId = microfrontendsGroupId
            self.enabled = enabled
            self.isDefaultApp = isDefaultApp
            self.defaultRoute = defaultRoute
            self.routeObservabilityToThisProject = routeObservabilityToThisProject
            self.doNotRouteWithMicrofrontendsRouting = doNotRouteWithMicrofrontendsRouting
            self.doNotInheritDefaultAppManagedRules = doNotInheritDefaultAppManagedRules
            self.inheritStandardProtectionAsAll = inheritStandardProtectionAsAll
        }
    }
}
