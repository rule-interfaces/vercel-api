public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts9.V2.Sandboxes.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fs: Fs.Interface, Sendable {
        public protocol Interface {
            var read: VercelContracts9.V2.Sandboxes.Sessions.Fs.Read { get }
            var mkdir: VercelContracts9.V2.Sandboxes.Sessions.Fs.Mkdir { get }
            var write: VercelContracts9.V2.Sandboxes.Sessions.Fs.Write { get }
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Fs: HTTP.Interface {}
