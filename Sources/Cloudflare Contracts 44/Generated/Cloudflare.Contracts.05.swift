public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON

extension CloudflareContracts44.User.LoadBalancers.Pools {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Health: Health.Interface, Sendable {
        public protocol Interface {
            func get(poolId: String) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingHealthDetails
        }
    }
}

extension CloudflareContracts44.User.LoadBalancers.Pools.Health: HTTP.Interface {}

extension CloudflareContracts44.User.LoadBalancers.Pools.Health.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user/load_balancers/pools"
        \.poolId
        "health"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingHealthDetails.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingHealthDetails.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.LoadBalancers.Pools {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct References: References.Interface, Sendable {
        public protocol Interface {
            func list(poolId: String) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingPoolsReferencesResponse
        }
    }
}

extension CloudflareContracts44.User.LoadBalancers.Pools.References: HTTP.Interface {}

extension CloudflareContracts44.User.LoadBalancers.Pools.References.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user/load_balancers/pools"
        \.poolId
        "references"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingPoolsReferencesResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingPoolsReferencesResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
