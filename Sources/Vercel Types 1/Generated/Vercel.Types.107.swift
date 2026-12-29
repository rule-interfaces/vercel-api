import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppHome: Hashable, Sendable, JSON.Coded {
        @Named("homeTabEnabled")
        public var homeTabEnabled: Bool?
        @Named("messagesTabEnabled")
        public var messagesTabEnabled: Bool?
        @Named("messagesTabReadOnlyEnabled")
        public var messagesTabReadOnlyEnabled: Bool?

        public init(homeTabEnabled: Bool? = nil, messagesTabEnabled: Bool? = nil, messagesTabReadOnlyEnabled: Bool? = nil) {
            self.homeTabEnabled = homeTabEnabled
            self.messagesTabEnabled = messagesTabEnabled
            self.messagesTabReadOnlyEnabled = messagesTabReadOnlyEnabled
        }
    }
}
