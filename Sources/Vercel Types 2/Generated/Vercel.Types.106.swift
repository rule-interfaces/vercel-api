import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rule: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var model: String?
        @Named("rewriteModel")
        public var rewriteModel: String?

        public init(id: String, type: String, model: String? = nil, rewriteModel: String? = nil) {
            self.id = id
            self.type = type
            self.model = model
            self.rewriteModel = rewriteModel
        }
    }
}
