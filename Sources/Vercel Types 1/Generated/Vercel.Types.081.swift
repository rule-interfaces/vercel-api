public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AliasError: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String

        public init(code: String, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AliasWarning: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var action: String?
        public var link: String?

        public init(code: String, message: String, action: String? = nil, link: String? = nil) {
            self.code = code
            self.message = message
            self.action = action
            self.link = link
        }
    }
}
