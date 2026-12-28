public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts19.V1.Security.PageIntegrity.Resources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConnectSrc: ConnectSrc.Interface, Sendable {
        public protocol Interface {
            var patternSuggestions: VercelContracts19.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions { get }
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Resources.ConnectSrc: HTTP.Interface {}
