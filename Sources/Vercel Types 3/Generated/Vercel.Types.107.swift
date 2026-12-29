public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct To2: Hashable, Sendable, JSON.Coded {
        public var slugs: [String]?
        public var preset: String?

        public init(slugs: [String]? = nil, preset: String? = nil) {
            self.slugs = slugs
            self.preset = preset
        }
    }
}
