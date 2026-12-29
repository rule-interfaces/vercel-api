import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NsnbSideEffect: Hashable, Sendable, JSON.Coded {
        public var action: Vercel.NsnbSideEffect.Action
        @Named("gitUserLogin")
        public var gitUserLogin: String

        public init(action: Vercel.NsnbSideEffect.Action, gitUserLogin: String) {
            self.action = action
            self.gitUserLogin = gitUserLogin
        }
    }
}

extension Vercel.NsnbSideEffect.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto-approved-member": .autoApprovedMember
            case "auto-approved-pending-invite": .autoApprovedPendingInvite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .autoApprovedMember: "auto-approved-member"
        case .autoApprovedPendingInvite: "auto-approved-pending-invite"
        case .other(let value): value
        }
    }
}

extension Vercel.NsnbSideEffect {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoApprovedMember
        case autoApprovedPendingInvite
        case other(String)
    }
}
