public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project5: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var framework: String?

        public init(id: String, name: String, framework: String? = nil) {
            self.id = id
            self.name = name
            self.framework = framework
        }
    }
}
