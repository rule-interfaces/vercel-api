import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts1.V1.Projects.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(
                idOrName: String,
                _ query: VercelContracts1.V1.Projects.FeatureFlags.Settings.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Get
            func update(
                idOrName: String,
                _ query: VercelContracts1.V1.Projects.FeatureFlags.Settings.Request.UpdateQuery,
                _ request: VercelContracts1.V1.Projects.FeatureFlags.Settings.Request.Update
            ) async throws(Vercel.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Update>
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings: HTTP.Interface {}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "feature-flags/settings"
        HTTP.Query.form(VercelContracts1.V1.Projects.FeatureFlags.Settings.Request.GetQuery.self)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.idOrName
        "feature-flags/settings"
        HTTP.Query.form(VercelContracts1.V1.Projects.FeatureFlags.Settings.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Projects.FeatureFlags.Settings.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Update.Codec>>, Vercel.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Update.coder)), or: Vercel.Failure.refusal)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings {
    public enum Request {}
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var entities: [VercelContracts1.V1.Projects.FeatureFlags.Settings.Request.Update.Entities]?
        public var environments: [String]?

        public init(entities: [VercelContracts1.V1.Projects.FeatureFlags.Settings.Request.Update.Entities]? = nil, environments: [String]? = nil) {
            self.entities = entities
            self.environments = environments
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings {
    public enum Reply {}
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var entities: [VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Get.Entities]
        public var environments: [String]
        public var metadata: VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Get.Metadata
        @Named("projectId")
        public var projectId: String
        @Named("typeName")
        public let typeName: VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Get.TypeName
        @Named("createdAt")
        public var createdAt: Double?
        @Named("ownerId")
        public var ownerId: String?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            enabled: Bool,
            entities: [VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Get.Entities],
            environments: [String],
            metadata: VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Get.Metadata,
            projectId: String,
            createdAt: Double? = nil,
            ownerId: String? = nil,
            updatedAt: Double? = nil
        ) {
            self.enabled = enabled
            self.entities = entities
            self.environments = environments
            self.metadata = metadata
            self.projectId = projectId
            self.createdAt = createdAt
            self.ownerId = ownerId
            self.updatedAt = updatedAt
            self.typeName = .settings
        }

        private init(
            enabled: Bool,
            entities: [VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Get.Entities],
            environments: [String],
            metadata: VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Get.Metadata,
            projectId: String,
            typeName: VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Get.TypeName,
            createdAt: Double?,
            ownerId: String?,
            updatedAt: Double?
        ) {
            self.enabled = enabled
            self.entities = entities
            self.environments = environments
            self.metadata = metadata
            self.projectId = projectId
            self.typeName = typeName
            self.createdAt = createdAt
            self.ownerId = ownerId
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var entities: [VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Update.Entities]
        public var environments: [String]
        public var metadata: VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Update.Metadata
        @Named("projectId")
        public var projectId: String
        @Named("typeName")
        public let typeName: VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Update.TypeName
        @Named("createdAt")
        public var createdAt: Double?
        @Named("ownerId")
        public var ownerId: String?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            enabled: Bool,
            entities: [VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Update.Entities],
            environments: [String],
            metadata: VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Update.Metadata,
            projectId: String,
            createdAt: Double? = nil,
            ownerId: String? = nil,
            updatedAt: Double? = nil
        ) {
            self.enabled = enabled
            self.entities = entities
            self.environments = environments
            self.metadata = metadata
            self.projectId = projectId
            self.createdAt = createdAt
            self.ownerId = ownerId
            self.updatedAt = updatedAt
            self.typeName = .settings
        }

        private init(
            enabled: Bool,
            entities: [VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Update.Entities],
            environments: [String],
            metadata: VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Update.Metadata,
            projectId: String,
            typeName: VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Update.TypeName,
            createdAt: Double?,
            ownerId: String?,
            updatedAt: Double?
        ) {
            self.enabled = enabled
            self.entities = entities
            self.environments = environments
            self.metadata = metadata
            self.projectId = projectId
            self.typeName = typeName
            self.createdAt = createdAt
            self.ownerId = ownerId
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Get.Entities.Attributes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Labels: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String

        public init(label: String, value: String) {
            self.label = label
            self.value = value
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Get.Entities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attributes: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: String
        public var labels: [VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Get.Entities.Attributes.Labels]?

        public init(key: String, type: String, labels: [VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Get.Entities.Attributes.Labels]? = nil) {
            self.key = key
            self.type = type
            self.labels = labels
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Get.TypeName {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entities: Hashable, Sendable, JSON.Coded {
        public var attributes: [VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Get.Entities.Attributes]
        public var kind: String
        public var label: String

        public init(attributes: [VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Get.Entities.Attributes], kind: String, label: String) {
            self.attributes = attributes
            self.kind = kind
            self.label = label
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        @Named("activeFlagCount")
        public var activeFlagCount: Double
        @Named("archivedFlagCount")
        public var archivedFlagCount: Double
        @Named("packSizeInBytes")
        public var packSizeInBytes: Double
        @Named("segmentCount")
        public var segmentCount: Double
        @Named("configUpdatedAt")
        public var configUpdatedAt: Double?
        @Named("packRevision")
        public var packRevision: Double?

        public init(activeFlagCount: Double, archivedFlagCount: Double, packSizeInBytes: Double, segmentCount: Double, configUpdatedAt: Double? = nil, packRevision: Double? = nil) {
            self.activeFlagCount = activeFlagCount
            self.archivedFlagCount = archivedFlagCount
            self.packSizeInBytes = packSizeInBytes
            self.segmentCount = segmentCount
            self.configUpdatedAt = configUpdatedAt
            self.packRevision = packRevision
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Get {
    public enum TypeName: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case settings
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings.Request.Update.Entities.Attributes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Labels: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String

        public init(label: String, value: String) {
            self.label = label
            self.value = value
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings.Request.Update.Entities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attributes: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: String
        public var labels: [VercelContracts1.V1.Projects.FeatureFlags.Settings.Request.Update.Entities.Attributes.Labels]?

        public init(key: String, type: String, labels: [VercelContracts1.V1.Projects.FeatureFlags.Settings.Request.Update.Entities.Attributes.Labels]? = nil) {
            self.key = key
            self.type = type
            self.labels = labels
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entities: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var label: String
        public var attributes: [VercelContracts1.V1.Projects.FeatureFlags.Settings.Request.Update.Entities.Attributes]

        public init(kind: String, label: String, attributes: [VercelContracts1.V1.Projects.FeatureFlags.Settings.Request.Update.Entities.Attributes]) {
            self.kind = kind
            self.label = label
            self.attributes = attributes
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Update.Entities.Attributes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Labels: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String

        public init(label: String, value: String) {
            self.label = label
            self.value = value
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Update.Entities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attributes: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: String
        public var labels: [VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Update.Entities.Attributes.Labels]?

        public init(key: String, type: String, labels: [VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Update.Entities.Attributes.Labels]? = nil) {
            self.key = key
            self.type = type
            self.labels = labels
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Update.TypeName {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entities: Hashable, Sendable, JSON.Coded {
        public var attributes: [VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Update.Entities.Attributes]
        public var kind: String
        public var label: String

        public init(attributes: [VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Update.Entities.Attributes], kind: String, label: String) {
            self.attributes = attributes
            self.kind = kind
            self.label = label
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        @Named("activeFlagCount")
        public var activeFlagCount: Double
        @Named("archivedFlagCount")
        public var archivedFlagCount: Double
        @Named("packSizeInBytes")
        public var packSizeInBytes: Double
        @Named("segmentCount")
        public var segmentCount: Double
        @Named("configUpdatedAt")
        public var configUpdatedAt: Double?
        @Named("packRevision")
        public var packRevision: Double?

        public init(activeFlagCount: Double, archivedFlagCount: Double, packSizeInBytes: Double, segmentCount: Double, configUpdatedAt: Double? = nil, packRevision: Double? = nil) {
            self.activeFlagCount = activeFlagCount
            self.archivedFlagCount = archivedFlagCount
            self.packSizeInBytes = packSizeInBytes
            self.segmentCount = segmentCount
            self.configUpdatedAt = configUpdatedAt
            self.packRevision = packRevision
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Update {
    public enum TypeName: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case settings
    }
}
