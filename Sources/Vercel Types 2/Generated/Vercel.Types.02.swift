import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Perimeter: Hashable, Sendable, JSON.Coded {
        @Named("defaultRoute")
        public var defaultRoute: Vercel.Perimeter.DefaultRoute
        public var metadata: Vercel.PerimeterMetadata
        @Named("authorizedWorkloads")
        public var authorizedWorkloads: [Vercel.Perimeter.AuthorizedWorkloads]?
        public var policy: Vercel.Perimeter.Policy?
        public var routes: [Vercel.Perimeter.Routes]?

        public init(
            defaultRoute: Vercel.Perimeter.DefaultRoute,
            metadata: Vercel.PerimeterMetadata,
            authorizedWorkloads: [Vercel.Perimeter.AuthorizedWorkloads]? = nil,
            policy: Vercel.Perimeter.Policy? = nil,
            routes: [Vercel.Perimeter.Routes]? = nil
        ) {
            self.defaultRoute = defaultRoute
            self.metadata = metadata
            self.authorizedWorkloads = authorizedWorkloads
            self.policy = policy
            self.routes = routes
        }
    }
}

extension Vercel.Perimeter.AuthorizedWorkloads.WorkloadType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build": .build
            case "ci": .ci
            case "daemon": .daemon
            case "function": .function
            case "sandbox": .sandbox
            case "vcr": .vcr
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .build: "build"
        case .ci: "ci"
        case .daemon: "daemon"
        case .function: "function"
        case .sandbox: "sandbox"
        case .vcr: "vcr"
        case .other(let value): value
        }
    }
}

extension Vercel.Perimeter.AuthorizedWorkloads {
    public enum WorkloadType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case build
        case ci
        case daemon
        case function
        case sandbox
        case vcr
        case other(String)
    }
}

extension Vercel.Perimeter.DefaultRoute.SecureCompute.SecureComputeValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Networks: Hashable, Sendable, JSON.Coded {
        @Named("networkId")
        public var networkId: String
        public var region: String

        public init(networkId: String, region: String) {
            self.networkId = networkId
            self.region = region
        }
    }
}

extension Vercel.Perimeter.DefaultRoute.SecureCompute {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureComputeValue: Hashable, Sendable, JSON.Coded {
        public var networks: [Vercel.Perimeter.DefaultRoute.SecureCompute.SecureComputeValue.Networks]

        public init(networks: [Vercel.Perimeter.DefaultRoute.SecureCompute.SecureComputeValue.Networks]) {
            self.networks = networks
        }
    }
}

extension Vercel.Perimeter.DefaultRoute {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["directInternet"]) { return .directInternet(try Vercel.Perimeter.DefaultRoute.DirectInternet.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["secureCompute"]) { return .secureCompute(try Vercel.Perimeter.DefaultRoute.SecureCompute.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .directInternet(let value): try Vercel.Perimeter.DefaultRoute.DirectInternet.coder.json(value)
                case .secureCompute(let value): try Vercel.Perimeter.DefaultRoute.SecureCompute.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Perimeter.DefaultRoute {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectInternet: Hashable, Sendable, JSON.Coded {
        @Named("directInternet")
        public var directInternet: JSON

        public init(directInternet: JSON) {
            self.directInternet = directInternet
        }
    }
}

extension Vercel.Perimeter.DefaultRoute {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureCompute: Hashable, Sendable, JSON.Coded {
        @Named("secureCompute")
        public var secureCompute: Vercel.Perimeter.DefaultRoute.SecureCompute.SecureComputeValue

        public init(secureCompute: Vercel.Perimeter.DefaultRoute.SecureCompute.SecureComputeValue) {
            self.secureCompute = secureCompute
        }
    }
}

extension Vercel.Perimeter.Policy.Internet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InternetValue: Hashable, Sendable, JSON.Coded {
        @Named("allowedCidrs")
        public var allowedCidrs: [String]?
        @Named("allowedDomains")
        public var allowedDomains: [String]?
        @Named("deniedCidrs")
        public var deniedCidrs: [String]?

        public init(allowedCidrs: [String]? = nil, allowedDomains: [String]? = nil, deniedCidrs: [String]? = nil) {
            self.allowedCidrs = allowedCidrs
            self.allowedDomains = allowedDomains
            self.deniedCidrs = deniedCidrs
        }
    }
}

extension Vercel.Perimeter.Policy.User {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserValue: Hashable, Sendable, JSON.Coded {
        @Named("allowedCidrs")
        public var allowedCidrs: [String]?
        @Named("allowedDomains")
        public var allowedDomains: [String: JSON]?
        @Named("deniedCidrs")
        public var deniedCidrs: [String]?
        @Named("deniedDomains")
        public var deniedDomains: [String]?

        public init(allowedCidrs: [String]? = nil, allowedDomains: [String: JSON]? = nil, deniedCidrs: [String]? = nil, deniedDomains: [String]? = nil) {
            self.allowedCidrs = allowedCidrs
            self.allowedDomains = allowedDomains
            self.deniedCidrs = deniedCidrs
            self.deniedDomains = deniedDomains
        }
    }
}

extension Vercel.Perimeter.Policy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["denied"]) { return .denied(try Vercel.Perimeter.Policy.Denied.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["internet"]) { return .internet(try Vercel.Perimeter.Policy.Internet.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["user"]) { return .user(try Vercel.Perimeter.Policy.User.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .denied(let value): try Vercel.Perimeter.Policy.Denied.coder.json(value)
                case .internet(let value): try Vercel.Perimeter.Policy.Internet.coder.json(value)
                case .user(let value): try Vercel.Perimeter.Policy.User.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Perimeter.Policy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Denied: Hashable, Sendable, JSON.Coded {
        public var denied: JSON

        public init(denied: JSON) {
            self.denied = denied
        }
    }
}

extension Vercel.Perimeter.Policy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Internet: Hashable, Sendable, JSON.Coded {
        public var internet: Vercel.Perimeter.Policy.Internet.InternetValue

        public init(internet: Vercel.Perimeter.Policy.Internet.InternetValue) {
            self.internet = internet
        }
    }
}

extension Vercel.Perimeter.Policy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var user: Vercel.Perimeter.Policy.User.UserValue

        public init(user: Vercel.Perimeter.Policy.User.UserValue) {
            self.user = user
        }
    }
}

extension Vercel.Perimeter.Routes.UseDefault {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var cidrs: [String]?
        public var domains: [String]?

        public init(cidrs: [String]? = nil, domains: [String]? = nil) {
            self.cidrs = cidrs
            self.domains = domains
        }
    }
}

extension Vercel.Perimeter.Routes.Route.RouteValue.SecureCompute.SecureComputeValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Networks: Hashable, Sendable, JSON.Coded {
        @Named("networkId")
        public var networkId: String
        public var region: String

        public init(networkId: String, region: String) {
            self.networkId = networkId
            self.region = region
        }
    }
}

extension Vercel.Perimeter.Routes.Route.RouteValue.SecureCompute {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureComputeValue: Hashable, Sendable, JSON.Coded {
        public var networks: [Vercel.Perimeter.Routes.Route.RouteValue.SecureCompute.SecureComputeValue.Networks]

        public init(networks: [Vercel.Perimeter.Routes.Route.RouteValue.SecureCompute.SecureComputeValue.Networks]) {
            self.networks = networks
        }
    }
}

extension Vercel.Perimeter.Routes.Route.RouteValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["directInternet"]) { return .directInternet(try Vercel.Perimeter.Routes.Route.RouteValue.DirectInternet.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["secureCompute"]) { return .secureCompute(try Vercel.Perimeter.Routes.Route.RouteValue.SecureCompute.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .directInternet(let value): try Vercel.Perimeter.Routes.Route.RouteValue.DirectInternet.coder.json(value)
                case .secureCompute(let value): try Vercel.Perimeter.Routes.Route.RouteValue.SecureCompute.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Perimeter.Routes.Route.RouteValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectInternet: Hashable, Sendable, JSON.Coded {
        @Named("directInternet")
        public var directInternet: JSON

        public init(directInternet: JSON) {
            self.directInternet = directInternet
        }
    }
}

extension Vercel.Perimeter.Routes.Route.RouteValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureCompute: Hashable, Sendable, JSON.Coded {
        @Named("secureCompute")
        public var secureCompute: Vercel.Perimeter.Routes.Route.RouteValue.SecureCompute.SecureComputeValue

        public init(secureCompute: Vercel.Perimeter.Routes.Route.RouteValue.SecureCompute.SecureComputeValue) {
            self.secureCompute = secureCompute
        }
    }
}

extension Vercel.Perimeter.Routes.Route {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var cidrs: [String]?
        public var domains: [String]?

        public init(cidrs: [String]? = nil, domains: [String]? = nil) {
            self.cidrs = cidrs
            self.domains = domains
        }
    }
}

extension Vercel.Perimeter.Routes.Route {
    public enum RouteValue: Hashable, Sendable, JSON.Coded {
        indirect case directInternet(Vercel.Perimeter.Routes.Route.RouteValue.DirectInternet)
        indirect case secureCompute(Vercel.Perimeter.Routes.Route.RouteValue.SecureCompute)
        case other(JSON)
    }
}

extension Vercel.Perimeter.Routes {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["match", "useDefault"]) { return .useDefault(try Vercel.Perimeter.Routes.UseDefault.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["match", "route"]) { return .route(try Vercel.Perimeter.Routes.Route.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .useDefault(let value): try Vercel.Perimeter.Routes.UseDefault.coder.json(value)
                case .route(let value): try Vercel.Perimeter.Routes.Route.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Perimeter.Routes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UseDefault: Hashable, Sendable, JSON.Coded {
        public var match: Vercel.Perimeter.Routes.UseDefault.Match
        @Named("useDefault")
        public var useDefault: JSON

        public init(match: Vercel.Perimeter.Routes.UseDefault.Match, useDefault: JSON) {
            self.match = match
            self.useDefault = useDefault
        }
    }
}

extension Vercel.Perimeter.Routes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Route: Hashable, Sendable, JSON.Coded {
        public var match: Vercel.Perimeter.Routes.Route.Match
        public var route: Vercel.Perimeter.Routes.Route.RouteValue

        public init(match: Vercel.Perimeter.Routes.Route.Match, route: Vercel.Perimeter.Routes.Route.RouteValue) {
            self.match = match
            self.route = route
        }
    }
}

extension Vercel.Perimeter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizedWorkloads: Hashable, Sendable, JSON.Coded {
        @Named("ownerId")
        public var ownerId: String
        @Named("workloadType")
        public var workloadType: Vercel.Perimeter.AuthorizedWorkloads.WorkloadType
        @Named("allProjects")
        public var allProjects: Bool?
        @Named("projectId")
        public var projectId: String?

        public init(ownerId: String, workloadType: Vercel.Perimeter.AuthorizedWorkloads.WorkloadType, allProjects: Bool? = nil, projectId: String? = nil) {
            self.ownerId = ownerId
            self.workloadType = workloadType
            self.allProjects = allProjects
            self.projectId = projectId
        }
    }
}

extension Vercel.Perimeter {
    public enum DefaultRoute: Hashable, Sendable, JSON.Coded {
        indirect case directInternet(Vercel.Perimeter.DefaultRoute.DirectInternet)
        indirect case secureCompute(Vercel.Perimeter.DefaultRoute.SecureCompute)
        case other(JSON)
    }
}

extension Vercel.Perimeter {
    public enum Policy: Hashable, Sendable, JSON.Coded {
        indirect case denied(Vercel.Perimeter.Policy.Denied)
        indirect case internet(Vercel.Perimeter.Policy.Internet)
        indirect case user(Vercel.Perimeter.Policy.User)
        case other(JSON)
    }
}

extension Vercel.Perimeter {
    public enum Routes: Hashable, Sendable, JSON.Coded {
        indirect case useDefault(Vercel.Perimeter.Routes.UseDefault)
        indirect case route(Vercel.Perimeter.Routes.Route)
        case other(JSON)
    }
}
