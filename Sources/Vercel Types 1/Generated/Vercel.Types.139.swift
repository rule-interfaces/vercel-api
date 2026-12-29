public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectReconsent: Hashable, Sendable, JSON.Coded {
        public let scope: Vercel.ConnectReconsent.Scope

        public init() {
            self.scope = .user
        }

        private init(scope: Vercel.ConnectReconsent.Scope) {
            self.scope = scope
        }
    }
}

extension Vercel.ConnectReconsent.Scope {
    public var description: String { rawValue }
}

extension Vercel.ConnectReconsent {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}
