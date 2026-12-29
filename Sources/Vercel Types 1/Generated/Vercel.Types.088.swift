public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Crons: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var schedule: String

        public init(path: String, schedule: String) {
            self.path = path
            self.schedule = schedule
        }
    }
}
