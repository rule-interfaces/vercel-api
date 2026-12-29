import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Roles: Hashable, Sendable, JSON.Coded {
        indirect case choice(Vercel.Roles.Choice)
        indirect case object(Vercel.Roles.Object)
        case other(JSON)
    }
}

extension Vercel.Roles.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OWNER": .owner
            case "MEMBER": .member
            case "DEVELOPER": .developer
            case "SECURITY": .security
            case "BILLING": .billing
            case "VIEWER": .viewer
            case "VIEWER_FOR_PLUS": .viewerForPlus
            case "CONTRIBUTOR": .contributor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owner: "OWNER"
        case .member: "MEMBER"
        case .developer: "DEVELOPER"
        case .security: "SECURITY"
        case .billing: "BILLING"
        case .viewer: "VIEWER"
        case .viewerForPlus: "VIEWER_FOR_PLUS"
        case .contributor: "CONTRIBUTOR"
        case .other(let value): value
        }
    }
}

extension Vercel.Roles {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString
                    && [
                        .string("OWNER"),
                        .string("MEMBER"),
                        .string("DEVELOPER"),
                        .string("SECURITY"),
                        .string("BILLING"),
                        .string("VIEWER"),
                        .string("VIEWER_FOR_PLUS"),
                        .string("CONTRIBUTOR"),
                    ].contains(json)
                {
                    return .choice(try Vercel.Roles.Choice.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["accessGroupId"]) { return .object(try Vercel.Roles.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Vercel.Roles.Choice.coder.json(value)
                case .object(let value): try Vercel.Roles.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Roles {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case member
        case developer
        case security
        case billing
        case viewer
        case viewerForPlus
        case contributor
        case other(String)
    }
}

extension Vercel.Roles {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("accessGroupId")
        public var accessGroupId: String

        public init(accessGroupId: String) {
            self.accessGroupId = accessGroupId
        }
    }
}
