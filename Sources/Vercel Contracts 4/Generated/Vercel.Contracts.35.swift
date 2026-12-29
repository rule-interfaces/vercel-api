public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts4.V1.Security.PageIntegrity.Resources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConnectSrc: ConnectSrc.Interface, Sendable {
        public protocol Interface {
            var patternSuggestions: VercelContracts4.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions { get }
        }
    }
}

extension VercelContracts4.V1.Security.PageIntegrity.Resources.ConnectSrc: HTTP.Interface {}
