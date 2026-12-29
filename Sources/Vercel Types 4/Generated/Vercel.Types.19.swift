import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake)
    public struct OrganizationDirectorySyncGroup: Hashable, Sendable, JSON.Coded {
        @Named("directoryGroupId")
        public var directoryGroupId: String
        @Named("directoryId")
        public var directoryId: String
        public var name: String
        @Named("organizationId")
        public var organizationId: String
        public var assignments: Vercel.Previous?
        @Named("createdAt")
        public var createdAt: String?
        @Named("updatedAt")
        public var updatedAt: String?

        public init(directoryGroupId: String, directoryId: String, name: String, organizationId: String, assignments: Vercel.Previous? = nil, createdAt: String? = nil, updatedAt: String? = nil) {
            self.directoryGroupId = directoryGroupId
            self.directoryId = directoryId
            self.name = name
            self.organizationId = organizationId
            self.assignments = assignments
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
