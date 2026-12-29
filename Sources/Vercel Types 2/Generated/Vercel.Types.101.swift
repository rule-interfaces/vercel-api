import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next9: Hashable, Sendable, JSON.Coded {
        public var project: Vercel.Next9.Project

        public init(project: Vercel.Next9.Project) {
            self.project = project
        }
    }
}

extension Vercel.Next9.Project {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticIps: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        @Named("buildRegion")
        public var buildRegion: String?
        public var builds: Bool?
        public var regions: [String]?

        public init(enabled: Bool, buildRegion: String? = nil, builds: Bool? = nil, regions: [String]? = nil) {
            self.enabled = enabled
            self.buildRegion = buildRegion
            self.builds = builds
            self.regions = regions
        }
    }
}

extension Vercel.Next9 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        @Named("staticIps")
        public var staticIps: Vercel.Next9.Project.StaticIps
        public var id: String?

        public init(staticIps: Vercel.Next9.Project.StaticIps, id: String? = nil) {
            self.staticIps = staticIps
            self.id = id
        }
    }
}
