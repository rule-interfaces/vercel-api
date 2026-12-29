import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segment: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var data: Vercel.Data
        public var hint: String
        public var id: String
        public var label: String
        @Named("projectId")
        public var projectId: String
        public var slug: String
        @Named("typeName")
        public let typeName: Vercel.Segment.TypeName
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("createdBy")
        public var createdBy: String?
        public var description: String?
        @Named("usedByFlags")
        public var usedByFlags: [String]?
        @Named("usedBySegments")
        public var usedBySegments: [String]?
        public var metadata: Vercel.Metadata?

        public init(
            createdAt: Double,
            data: Vercel.Data,
            hint: String,
            id: String,
            label: String,
            projectId: String,
            slug: String,
            updatedAt: Double,
            createdBy: String? = nil,
            description: String? = nil,
            usedByFlags: [String]? = nil,
            usedBySegments: [String]? = nil,
            metadata: Vercel.Metadata? = nil
        ) {
            self.createdAt = createdAt
            self.data = data
            self.hint = hint
            self.id = id
            self.label = label
            self.projectId = projectId
            self.slug = slug
            self.updatedAt = updatedAt
            self.createdBy = createdBy
            self.description = description
            self.usedByFlags = usedByFlags
            self.usedBySegments = usedBySegments
            self.metadata = metadata
            self.typeName = .segment
        }

        private init(
            createdAt: Double,
            data: Vercel.Data,
            hint: String,
            id: String,
            label: String,
            projectId: String,
            slug: String,
            typeName: Vercel.Segment.TypeName,
            updatedAt: Double,
            createdBy: String?,
            description: String?,
            usedByFlags: [String]?,
            usedBySegments: [String]?,
            metadata: Vercel.Metadata?
        ) {
            self.createdAt = createdAt
            self.data = data
            self.hint = hint
            self.id = id
            self.label = label
            self.projectId = projectId
            self.slug = slug
            self.typeName = typeName
            self.updatedAt = updatedAt
            self.createdBy = createdBy
            self.description = description
            self.usedByFlags = usedByFlags
            self.usedBySegments = usedBySegments
            self.metadata = metadata
        }
    }
}

extension Vercel.Segment.TypeName {
    public var description: String { rawValue }
}

extension Vercel.Segment {
    public enum TypeName: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case segment
    }
}
