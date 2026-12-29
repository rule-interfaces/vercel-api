import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Routes: Hashable, Sendable, JSON.Coded {
        public var match: Vercel.Routes.Match
        @Named("useDefault")
        public var useDefault: JSON?
        public var route: Vercel.DefaultRoute2?

        public init(match: Vercel.Routes.Match, useDefault: JSON? = nil, route: Vercel.DefaultRoute2? = nil) {
            self.match = match
            self.useDefault = useDefault
            self.route = route
        }
    }
}

extension Vercel.Routes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var domains: [String]?
        public var cidrs: [String]?

        public init(domains: [String]? = nil, cidrs: [String]? = nil) {
            self.domains = domains
            self.cidrs = cidrs
        }
    }
}
