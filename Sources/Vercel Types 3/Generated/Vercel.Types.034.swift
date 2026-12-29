public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NewEnvVar: Hashable, Sendable, JSON.Coded {
        @Named("applyToAllCustomEnvironments")
        public var applyToAllCustomEnvironments: Bool?
        public var comment: String?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("createdBy")
        public var createdBy: String?
        @Named("customEnvironmentIds")
        public var customEnvironmentIds: [String]?
        public var decrypted: Bool?
        @Named("deletedAt")
        public var deletedAt: Double?
        @Named("deletedBy")
        public var deletedBy: String?
        public var id: String?
        public var key: String?
        @Named("lastEditedByDisplayName")
        public var lastEditedByDisplayName: String?
        @Named("lastEditedByPrincipal")
        public var lastEditedByPrincipal: Vercel.LastEditedByPrincipal?
        @Named("ownerId")
        public var ownerId: String?
        @Named("projectId")
        public var projectId: [String]?
        public var target: [Vercel.NewEnvVar.Target]?
        public var type: Vercel.NewEnvVar.TypeValue?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var value: String?

        public init(
            applyToAllCustomEnvironments: Bool? = nil,
            comment: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            decrypted: Bool? = nil,
            deletedAt: Double? = nil,
            deletedBy: String? = nil,
            id: String? = nil,
            key: String? = nil,
            lastEditedByDisplayName: String? = nil,
            lastEditedByPrincipal: Vercel.LastEditedByPrincipal? = nil,
            ownerId: String? = nil,
            projectId: [String]? = nil,
            target: [Vercel.NewEnvVar.Target]? = nil,
            type: Vercel.NewEnvVar.TypeValue? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            value: String? = nil
        ) {
            self.applyToAllCustomEnvironments = applyToAllCustomEnvironments
            self.comment = comment
            self.created = created
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.customEnvironmentIds = customEnvironmentIds
            self.decrypted = decrypted
            self.deletedAt = deletedAt
            self.deletedBy = deletedBy
            self.id = id
            self.key = key
            self.lastEditedByDisplayName = lastEditedByDisplayName
            self.lastEditedByPrincipal = lastEditedByPrincipal
            self.ownerId = ownerId
            self.projectId = projectId
            self.target = target
            self.type = type
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.value = value
        }
    }
}

extension Vercel.NewEnvVar.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "development": .development
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .development: "development"
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension Vercel.NewEnvVar.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "encrypted": .encrypted
            case "plain": .plain
            case "sensitive": .sensitive
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .encrypted: "encrypted"
        case .plain: "plain"
        case .sensitive: "sensitive"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension Vercel.NewEnvVar {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension Vercel.NewEnvVar {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case sensitive
        case system
        case other(String)
    }
}
