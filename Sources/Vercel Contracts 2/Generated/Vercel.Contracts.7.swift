import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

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
