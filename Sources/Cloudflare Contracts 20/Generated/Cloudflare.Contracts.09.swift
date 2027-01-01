public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON

extension CloudflareContracts20.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Gateway: Gateway.Interface, Sendable {
        public protocol Interface {
            var appTypes: CloudflareContracts20.Accounts.Gateway.AppTypes { get }
            var apps: CloudflareContracts20.Accounts.Gateway.Apps { get }
            var auditSshSettings: CloudflareContracts20.Accounts.Gateway.AuditSshSettings { get }
            var categories: CloudflareContracts20.Accounts.Gateway.Categories { get }
            var certificates: CloudflareContracts20.Accounts.Gateway.Certificates { get }
            var configuration: CloudflareContracts20.Accounts.Gateway.Configuration { get }
            var dnsDestinationIps: CloudflareContracts20.Accounts.Gateway.DnsDestinationIps { get }
            var egressCidrPairs: CloudflareContracts20.Accounts.Gateway.EgressCidrPairs { get }
            var lists: CloudflareContracts20.Accounts.Gateway.Lists { get }
            var locations: CloudflareContracts20.Accounts.Gateway.Locations { get }
            var logging: CloudflareContracts20.Accounts.Gateway.Logging { get }
            var operations: CloudflareContracts20.Accounts.Gateway.Operations { get }
            var pacfiles: CloudflareContracts20.Accounts.Gateway.Pacfiles { get }
            var profiles: CloudflareContracts20.Accounts.Gateway.Profiles { get }
            var proxyEndpoints: CloudflareContracts20.Accounts.Gateway.ProxyEndpoints { get }
            var rules: CloudflareContracts20.Accounts.Gateway.Rules { get }
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayGatewayAccount
            func create(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayGatewayAccount
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayGatewayAccount.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayGatewayAccount.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "gateway"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayGatewayAccount.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayGatewayAccount.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
