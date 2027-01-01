public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CloudflareContracts20.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Iam: Iam.Interface, Sendable {
        public protocol Interface {
            var permissionGroups: CloudflareContracts20.Accounts.Iam.PermissionGroups { get }
            var resourceGroups: CloudflareContracts20.Accounts.Iam.ResourceGroups { get }
            var userGroups: CloudflareContracts20.Accounts.Iam.UserGroups { get }
        }
    }
}

extension CloudflareContracts20.Accounts.Iam: HTTP.Interface {}
