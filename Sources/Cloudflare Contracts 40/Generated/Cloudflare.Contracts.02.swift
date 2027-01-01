public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CloudflareContracts40.Zones.Rulesets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Phases: Phases.Interface, Sendable {
        public protocol Interface {
            var entrypoint: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint { get }
        }
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases: HTTP.Interface {}
