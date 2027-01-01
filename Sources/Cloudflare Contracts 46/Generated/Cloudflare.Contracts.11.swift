public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CloudflareContracts46 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            var usage: CloudflareContracts46.Stream.Usage { get }
        }
    }
}

extension CloudflareContracts46.Stream: HTTP.Interface {}
