import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentCheckUpdatedPayload: Hashable, Sendable, JSON.Coded {
        @Named("checkId")
        public var checkId: String
        @Named("checkName")
        public var checkName: String
        @Named("projectId")
        public var projectId: String
        @Named("projectName")
        public var projectName: String
        public var next: Vercel.Next?
        public var previous: Vercel.Next?

        public init(checkId: String, checkName: String, projectId: String, projectName: String, next: Vercel.Next? = nil, previous: Vercel.Next? = nil) {
            self.checkId = checkId
            self.checkName = checkName
            self.projectId = projectId
            self.projectName = projectName
            self.next = next
            self.previous = previous
        }
    }
}
