import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts6.V1.Teams.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(
                teamId: String,
                _ query: VercelContracts6.V1.Teams.FeatureFlags.Settings.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get
        }
    }
}

extension VercelContracts6.V1.Teams.FeatureFlags.Settings: HTTP.Interface {}

extension VercelContracts6.V1.Teams.FeatureFlags.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/teams"
        \.teamId
        "feature-flags/settings"
        HTTP.Query.form(VercelContracts6.V1.Teams.FeatureFlags.Settings.Request.GetQuery.self)
    }
}

extension VercelContracts6.V1.Teams.FeatureFlags.Settings {
    public enum Request {}
}

extension VercelContracts6.V1.Teams.FeatureFlags.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?
        public var slug: String?

        public init(limit: Int64? = nil, cursor: String? = nil, slug: String? = nil) {
            self.limit = limit
            self.cursor = cursor
            self.slug = slug
        }
    }
}

extension VercelContracts6.V1.Teams.FeatureFlags.Settings {
    public enum Reply {}
}

extension VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case data(VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.DataValue.Entities.Attributes {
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

extension VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.DataValue.Entities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attributes: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: String
        public var labels: [VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.DataValue.Entities.Attributes.Labels]?

        public init(key: String, type: String, labels: [VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.DataValue.Entities.Attributes.Labels]? = nil) {
            self.key = key
            self.type = type
            self.labels = labels
        }
    }
}

extension VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.DataValue.TypeName {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.DataValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entities: Hashable, Sendable, JSON.Coded {
        public var attributes: [VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.DataValue.Entities.Attributes]
        public var kind: String
        public var label: String

        public init(attributes: [VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.DataValue.Entities.Attributes], kind: String, label: String) {
            self.attributes = attributes
            self.kind = kind
            self.label = label
        }
    }
}

extension VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.DataValue {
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

extension VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.DataValue {
    public enum TypeName: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case settings
    }
}

extension VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataValue: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var entities: [VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.DataValue.Entities]
        public var environments: [String]
        public var metadata: VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.DataValue.Metadata
        @Named("projectId")
        public var projectId: String
        @Named("typeName")
        public let typeName: VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.DataValue.TypeName
        @Named("createdAt")
        public var createdAt: Double?
        @Named("ownerId")
        public var ownerId: String?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            enabled: Bool,
            entities: [VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.DataValue.Entities],
            environments: [String],
            metadata: VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.DataValue.Metadata,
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
            entities: [VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.DataValue.Entities],
            environments: [String],
            metadata: VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.DataValue.Metadata,
            projectId: String,
            typeName: VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.DataValue.TypeName,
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

extension VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data {
    @Coded(keys: .snake)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var next: String?

        public init(next: String? = nil) {
            self.next = next
        }
    }
}

extension VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["data", "pagination"]) { return .data(try VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .data(let value): try VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var data: [VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.DataValue]
        public var pagination: VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.Pagination

        public init(data: [VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.DataValue], pagination: VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.Pagination) {
            self.data = data
            self.pagination = pagination
        }
    }
}
