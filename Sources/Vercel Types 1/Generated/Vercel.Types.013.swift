import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data2: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var entities: [Vercel.Data2.Entities]
        public var environments: [String]
        public var metadata: Vercel.Data2.Metadata
        @Named("projectId")
        public var projectId: String
        @Named("typeName")
        public let typeName: Vercel.Data2.TypeName
        @Named("createdAt")
        public var createdAt: Double?
        @Named("ownerId")
        public var ownerId: String?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            enabled: Bool,
            entities: [Vercel.Data2.Entities],
            environments: [String],
            metadata: Vercel.Data2.Metadata,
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
            entities: [Vercel.Data2.Entities],
            environments: [String],
            metadata: Vercel.Data2.Metadata,
            projectId: String,
            typeName: Vercel.Data2.TypeName,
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

extension Vercel.Data2.Entities.Attributes {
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

extension Vercel.Data2.Entities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attributes: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: String
        public var labels: [Vercel.Data2.Entities.Attributes.Labels]?

        public init(key: String, type: String, labels: [Vercel.Data2.Entities.Attributes.Labels]? = nil) {
            self.key = key
            self.type = type
            self.labels = labels
        }
    }
}

extension Vercel.Data2.TypeName {
    public var description: String { rawValue }
}

extension Vercel.Data2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entities: Hashable, Sendable, JSON.Coded {
        public var attributes: [Vercel.Data2.Entities.Attributes]
        public var kind: String
        public var label: String

        public init(attributes: [Vercel.Data2.Entities.Attributes], kind: String, label: String) {
            self.attributes = attributes
            self.kind = kind
            self.label = label
        }
    }
}

extension Vercel.Data2 {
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

extension Vercel.Data2 {
    public enum TypeName: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case settings
    }
}
