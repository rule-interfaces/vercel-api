public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeadInfo3: Hashable, Sendable, JSON.Coded {
        public var project: Vercel.Project2
        public var ref: String
        public var sha: String

        public init(project: Vercel.Project2, ref: String, sha: String) {
            self.project = project
            self.ref = ref
            self.sha = sha
        }
    }
}
