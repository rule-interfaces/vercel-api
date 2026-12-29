import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NewProjects: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("projectName")
        public var projectName: String?

        public init(projectId: String, projectName: String? = nil) {
            self.projectId = projectId
            self.projectName = projectName
        }
    }
}
