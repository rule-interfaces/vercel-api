public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match2: Hashable, Sendable, JSON.Coded {
        public var model: String?

        public init(model: String? = nil) {
            self.model = model
        }
    }
}
