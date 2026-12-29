import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RichPreviews: Hashable, Sendable, JSON.Coded {
        @Named("isActive")
        public var isActive: Bool?
        @Named("entityTypes")
        public var entityTypes: [String]?

        public init(isActive: Bool? = nil, entityTypes: [String]? = nil) {
            self.isActive = isActive
            self.entityTypes = entityTypes
        }
    }
}
