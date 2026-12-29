import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeatBlock: Hashable, Sendable, JSON.Coded {
        @Named("blockCode")
        public var blockCode: Vercel.SeatBlock.BlockCode
        @Named("gitProvider")
        public var gitProvider: Vercel.SeatBlock.GitProvider?
        @Named("gitUserId")
        public var gitUserId: Vercel.SeatBlock.GitUserId?
        @Named("isVerified")
        public var isVerified: Bool?
        @Named("userId")
        public var userId: String?

        public init(
            blockCode: Vercel.SeatBlock.BlockCode,
            gitProvider: Vercel.SeatBlock.GitProvider? = nil,
            gitUserId: Vercel.SeatBlock.GitUserId? = nil,
            isVerified: Bool? = nil,
            userId: String? = nil
        ) {
            self.blockCode = blockCode
            self.gitProvider = gitProvider
            self.gitUserId = gitUserId
            self.isVerified = isVerified
            self.userId = userId
        }
    }
}

extension Vercel.SeatBlock.BlockCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMMIT_AUTHOR_REQUIRED": .commitAuthorRequired
            case "TEAM_ACCESS_REQUIRED": .teamAccessRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .commitAuthorRequired: "COMMIT_AUTHOR_REQUIRED"
        case .teamAccessRequired: "TEAM_ACCESS_REQUIRED"
        case .other(let value): value
        }
    }
}

extension Vercel.SeatBlock.GitProvider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bitbucket": .bitbucket
            case "github": .github
            case "gitlab": .gitlab
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bitbucket: "bitbucket"
        case .github: "github"
        case .gitlab: "gitlab"
        case .other(let value): value
        }
    }
}

extension Vercel.SeatBlock.GitUserId {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.SeatBlock {
    public enum BlockCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commitAuthorRequired
        case teamAccessRequired
        case other(String)
    }
}

extension Vercel.SeatBlock {
    public enum GitProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case gitlab
        case other(String)
    }
}

extension Vercel.SeatBlock {
    public enum GitUserId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}
