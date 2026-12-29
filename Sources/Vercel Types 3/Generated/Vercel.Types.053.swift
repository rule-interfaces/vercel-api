public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticIps: Hashable, Sendable, JSON.Coded {
        public var builds: Bool
        public var enabled: Bool
        public var regions: [String]

        public init(builds: Bool, enabled: Bool, regions: [String]) {
            self.builds = builds
            self.enabled = enabled
            self.regions = regions
        }
    }
}
