import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("CreatedAt")
        public var createdAt: String
        @Named("Domain")
        public var domain: String
        @Named("Id")
        public var id: String
        @Named("Ip")
        public var ip: String
        @Named("OwnerId")
        public var ownerId: String
        @Named("UpdatedAt")
        public var updatedAt: String
        @Named("UpdatedAtHour")
        public var updatedAtHour: String
        @Named("Action")
        public var action: Vercel.Result.Action?
        @Named("ActorId")
        public var actorId: String?
        @Named("DeletedAt")
        public var deletedAt: String?
        @Named("ExpiresAt")
        public var expiresAt: Double?
        @Named("IsProjectRule")
        public var isProjectRule: Bool?
        @Named("Note")
        public var note: String?
        @Named("ProjectId")
        public var projectId: String?

        public init(
            createdAt: String,
            domain: String,
            id: String,
            ip: String,
            ownerId: String,
            updatedAt: String,
            updatedAtHour: String,
            action: Vercel.Result.Action? = nil,
            actorId: String? = nil,
            deletedAt: String? = nil,
            expiresAt: Double? = nil,
            isProjectRule: Bool? = nil,
            note: String? = nil,
            projectId: String? = nil
        ) {
            self.createdAt = createdAt
            self.domain = domain
            self.id = id
            self.ip = ip
            self.ownerId = ownerId
            self.updatedAt = updatedAt
            self.updatedAtHour = updatedAtHour
            self.action = action
            self.actorId = actorId
            self.deletedAt = deletedAt
            self.expiresAt = expiresAt
            self.isProjectRule = isProjectRule
            self.note = note
            self.projectId = projectId
        }
    }
}

extension Vercel.Result.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension Vercel.Result {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case bypass
        case other(String)
    }
}
