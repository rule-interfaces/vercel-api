import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("clientId")
        public var clientId: String?

        public init(id: String, clientId: String? = nil) {
            self.id = id
            self.clientId = clientId
        }
    }
}
