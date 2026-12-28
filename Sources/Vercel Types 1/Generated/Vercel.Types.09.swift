import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DriveSnapshot: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("driveId")
        public var driveId: String
        @Named("driveName")
        public var driveName: String
        public var id: String
        @Named("maxSizeBytes")
        public var maxSizeBytes: Double
        public var name: String
        @Named("projectId")
        public var projectId: String
        public var region: String
        @Named("sizeBytes")
        public var sizeBytes: Double

        public init(createdAt: Double, driveId: String, driveName: String, id: String, maxSizeBytes: Double, name: String, projectId: String, region: String, sizeBytes: Double) {
            self.createdAt = createdAt
            self.driveId = driveId
            self.driveName = driveName
            self.id = id
            self.maxSizeBytes = maxSizeBytes
            self.name = name
            self.projectId = projectId
            self.region = region
            self.sizeBytes = sizeBytes
        }
    }
}
