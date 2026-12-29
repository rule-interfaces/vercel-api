import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var entrypoint: String?
        public var path: String?
        @Named("readyState")
        public var readyState: String?
        @Named("serviceName")
        public var serviceName: String?
        public var step: String?

        public init(name: String, type: String, entrypoint: String? = nil, path: String? = nil, readyState: String? = nil, serviceName: String? = nil, step: String? = nil) {
            self.name = name
            self.type = type
            self.entrypoint = entrypoint
            self.path = path
            self.readyState = readyState
            self.serviceName = serviceName
            self.step = step
        }
    }
}
