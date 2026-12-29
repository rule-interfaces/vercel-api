import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlashCommands: Hashable, Sendable, JSON.Coded {
        public var command: String
        public var description: String
        @Named("usageHint")
        public var usageHint: String?
        @Named("shouldEscape")
        public var shouldEscape: Bool?

        public init(command: String, description: String, usageHint: String? = nil, shouldEscape: Bool? = nil) {
            self.command = command
            self.description = description
            self.usageHint = usageHint
            self.shouldEscape = shouldEscape
        }
    }
}
