public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON

extension CloudflareContracts8.Accounts.Realtime.Kit.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct All: All.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.RealtimekitWebhookEventsSuccessResponse
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.All: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.All.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "webhooks/all"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RealtimekitWebhookEventsSuccessResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RealtimekitWebhookEventsSuccessResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
