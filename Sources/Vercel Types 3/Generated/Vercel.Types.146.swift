import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VirtualModelConfig: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("displayName")
        public var displayName: String?
        @Named("modelSlug")
        public var modelSlug: String?

        public init(id: String, displayName: String? = nil, modelSlug: String? = nil) {
            self.id = id
            self.displayName = displayName
            self.modelSlug = modelSlug
        }
    }
}
