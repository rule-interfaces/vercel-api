import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizedWorkloads: Hashable, Sendable, JSON.Coded {
        @Named("ownerId")
        public var ownerId: String
        @Named("workloadType")
        public var workloadType: String
        @Named("projectId")
        public var projectId: String?
        @Named("allProjects")
        public var allProjects: Bool?

        public init(ownerId: String, workloadType: String, projectId: String? = nil, allProjects: Bool? = nil) {
            self.ownerId = ownerId
            self.workloadType = workloadType
            self.projectId = projectId
            self.allProjects = allProjects
        }
    }
}
