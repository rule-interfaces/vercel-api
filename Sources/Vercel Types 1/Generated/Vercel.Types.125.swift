public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Builds2: Hashable, Sendable, JSON.Coded {
        public var use: String
        public var dest: String?
        public var src: String?

        public init(use: String, dest: String? = nil, src: String? = nil) {
            self.use = use
            self.dest = dest
            self.src = src
        }
    }
}
