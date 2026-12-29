import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Microfrontends3: Hashable, Sendable, JSON.Coded {
        public var applications: Vercel.Microfrontends3.Applications
        @Named("defaultApp")
        public var defaultApp: Vercel.Microfrontends3.DefaultApp
        @Named("inheritStandardProtectionAsAll")
        public var inheritStandardProtectionAsAll: Bool?

        public init(applications: Vercel.Microfrontends3.Applications, defaultApp: Vercel.Microfrontends3.DefaultApp, inheritStandardProtectionAsAll: Bool? = nil) {
            self.applications = applications
            self.defaultApp = defaultApp
            self.inheritStandardProtectionAsAll = inheritStandardProtectionAsAll
        }
    }
}

extension Vercel.Microfrontends3.Applications {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .objectList(try JSON.Array(Vercel.Microfrontends3.Applications.ObjectList.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .objectList2(try JSON.Array(Vercel.Microfrontends3.Applications.ObjectList2.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .objectList3(try JSON.Array(Vercel.Microfrontends3.Applications.ObjectList3.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .objectList(let value): try JSON.Array(Vercel.Microfrontends3.Applications.ObjectList.coder).json(value)
                case .objectList2(let value): try JSON.Array(Vercel.Microfrontends3.Applications.ObjectList2.coder).json(value)
                case .objectList3(let value): try JSON.Array(Vercel.Microfrontends3.Applications.ObjectList3.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Microfrontends3.Applications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList: Hashable, Sendable, JSON.Coded {
        @Named("fallbackHost")
        public var fallbackHost: String
        @Named("projectId")
        public var projectId: String

        public init(fallbackHost: String, projectId: String) {
            self.fallbackHost = fallbackHost
            self.projectId = projectId
        }
    }
}

extension Vercel.Microfrontends3.Applications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList2: Hashable, Sendable, JSON.Coded {
        @Named("branchAlias")
        public var branchAlias: String
        @Named("fallbackHost")
        public var fallbackHost: String
        @Named("projectId")
        public var projectId: String

        public init(branchAlias: String, fallbackHost: String, projectId: String) {
            self.branchAlias = branchAlias
            self.fallbackHost = fallbackHost
            self.projectId = projectId
        }
    }
}

extension Vercel.Microfrontends3.Applications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList3: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("branchAlias")
        public var branchAlias: String?
        @Named("branchDeploymentId")
        public var branchDeploymentId: String?
        @Named("deploymentId")
        public var deploymentId: String?
        @Named("fallbackDeploymentId")
        public var fallbackDeploymentId: String?
        @Named("fallbackHost")
        public var fallbackHost: String?

        public init(projectId: String, branchAlias: String? = nil, branchDeploymentId: String? = nil, deploymentId: String? = nil, fallbackDeploymentId: String? = nil, fallbackHost: String? = nil) {
            self.projectId = projectId
            self.branchAlias = branchAlias
            self.branchDeploymentId = branchDeploymentId
            self.deploymentId = deploymentId
            self.fallbackDeploymentId = fallbackDeploymentId
            self.fallbackHost = fallbackHost
        }
    }
}

extension Vercel.Microfrontends3 {
    public enum Applications: Hashable, Sendable, JSON.Coded {
        indirect case objectList([Vercel.Microfrontends3.Applications.ObjectList])
        indirect case objectList2([Vercel.Microfrontends3.Applications.ObjectList2])
        indirect case objectList3([Vercel.Microfrontends3.Applications.ObjectList3])
        case other(JSON)
    }
}

extension Vercel.Microfrontends3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultApp: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String

        public init(projectId: String) {
            self.projectId = projectId
        }
    }
}
