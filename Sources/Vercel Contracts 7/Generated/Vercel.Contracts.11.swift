import Coder_Macros
public import Form
public import Form_Macros

extension VercelContracts7.V1.Microfrontends.Groups.Projects {
    public enum Request {}
}

extension VercelContracts7.V1.Microfrontends.Groups.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}
