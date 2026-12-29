import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next21: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        @Named("includeDrafts")
        public var includeDrafts: Bool
        public var scope: Vercel.Next21.Scope
        @Named("selectedRepos")
        public var selectedRepos: [String]?

        public init(enabled: Bool, includeDrafts: Bool, scope: Vercel.Next21.Scope, selectedRepos: [String]? = nil) {
            self.enabled = enabled
            self.includeDrafts = includeDrafts
            self.scope = scope
            self.selectedRepos = selectedRepos
        }
    }
}

extension Vercel.Next21.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "private": .`private`
            case "public": .`public`
            case "selected_repos": .selectedRepos
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .`private`: "private"
        case .`public`: "public"
        case .selectedRepos: "selected_repos"
        case .other(let value): value
        }
    }
}

extension Vercel.Next21 {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case `private`
        case `public`
        case selectedRepos
        case other(String)
    }
}
