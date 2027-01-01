public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CloudflareContracts29.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VulnScanner: VulnScanner.Interface, Sendable {
        public protocol Interface {
            var credentialSets: CloudflareContracts29.Accounts.VulnScanner.CredentialSets { get }
            var scans: CloudflareContracts29.Accounts.VulnScanner.Scans { get }
            var targetEnvironments: CloudflareContracts29.Accounts.VulnScanner.TargetEnvironments { get }
        }
    }
}

extension CloudflareContracts29.Accounts.VulnScanner: HTTP.Interface {}
