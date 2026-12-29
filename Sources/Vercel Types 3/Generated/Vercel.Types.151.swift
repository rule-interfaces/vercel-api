import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemovedUsers: Hashable, Sendable, JSON.Coded {
        public var confirmed: Bool
        public var role: Vercel.RemovedUsers.Role
        @Named("confirmedAt")
        public var confirmedAt: Double?
        @Named("joinedFrom")
        public var joinedFrom: Vercel.JoinedFrom?

        public init(confirmed: Bool, role: Vercel.RemovedUsers.Role, confirmedAt: Double? = nil, joinedFrom: Vercel.JoinedFrom? = nil) {
            self.confirmed = confirmed
            self.role = role
            self.confirmedAt = confirmedAt
            self.joinedFrom = joinedFrom
        }
    }
}

extension Vercel.RemovedUsers.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BILLING": .billing
            case "CONTRIBUTOR": .contributor
            case "DEVELOPER": .developer
            case "MEMBER": .member
            case "OWNER": .owner
            case "SECURITY": .security
            case "VIEWER": .viewer
            case "VIEWER_FOR_PLUS": .viewerForPlus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .billing: "BILLING"
        case .contributor: "CONTRIBUTOR"
        case .developer: "DEVELOPER"
        case .member: "MEMBER"
        case .owner: "OWNER"
        case .security: "SECURITY"
        case .viewer: "VIEWER"
        case .viewerForPlus: "VIEWER_FOR_PLUS"
        case .other(let value): value
        }
    }
}

extension Vercel.RemovedUsers {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billing
        case contributor
        case developer
        case member
        case owner
        case security
        case viewer
        case viewerForPlus
        case other(String)
    }
}
