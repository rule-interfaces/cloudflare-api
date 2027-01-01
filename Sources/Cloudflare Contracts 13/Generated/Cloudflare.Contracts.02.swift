public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CloudflareContracts13.Accounts.Alerting.V3.Policies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Email: Email.Interface, Sendable {
        public protocol Interface {
            var unsubscribe: CloudflareContracts13.Accounts.Alerting.V3.Policies.Email.Unsubscribe { get }
        }
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies.Email: HTTP.Interface {}
