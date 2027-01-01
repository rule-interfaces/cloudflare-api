public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts46.SecurityCenter.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dismiss: Dismiss.Interface, Sendable {
        public protocol Interface {
            func replace(
                accountOrZone: String,
                accountOrZoneId: String,
                issueId: String,
                _ request: CloudflareContracts46.SecurityCenter.Insights.Dismiss.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterApiResponseSingle
        }
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.Dismiss: HTTP.Interface {}

extension CloudflareContracts46.SecurityCenter.Insights.Dismiss.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/accounts/{}/security-center/insights/{}/dismiss", "client/v4/zones/{}/security-center/insights/{}/dismiss")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "security-center/insights"
        \.issueId
        "dismiss"
        HTTP.Body.json(CloudflareContracts46.SecurityCenter.Insights.Dismiss.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecurityCenterApiResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecurityCenterApiResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.Dismiss {
    public enum Request {}
}

extension CloudflareContracts46.SecurityCenter.Insights.Dismiss.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var dismiss: Bool?

        public init(dismiss: Bool? = nil) {
            self.dismiss = dismiss
        }
    }
}
