public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts6.V1.Installations.Resources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Experimentation: Experimentation.Interface, Sendable {
        public protocol Interface {
            var items: VercelContracts6.V1.Installations.Resources.Experimentation.Items { get }
            var globalConfig: VercelContracts6.V1.Installations.Resources.Experimentation.GlobalConfig { get }
        }
    }
}

extension VercelContracts6.V1.Installations.Resources.Experimentation: HTTP.Interface {}
