public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON

extension CloudflareContracts46 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WaitingRooms: WaitingRooms.Interface, Sendable {
        public protocol Interface {
            func list(
                accountOrZone: String,
                accountOrZoneId: String,
                _ query: CloudflareContracts46.WaitingRooms.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomResponseCollection
        }
    }
}

extension CloudflareContracts46.WaitingRooms: HTTP.Interface {}

extension CloudflareContracts46.WaitingRooms.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/waiting_rooms",
            "client/v4/billing/rate_plans/{}",
            "client/v4/radar/annotations/{}",
            "client/v4/radar/bots/{}",
            "client/v4/radar/cves/{}",
            "client/v4/radar/datasets/{}",
            "client/v4/radar/geolocations/{}",
            "client/v4/radar/origins/{}",
            "client/v4/radar/tlds/{}",
            "client/v4/radar/traffic_anomalies/{}",
            "client/v4/user/invites/{}",
            "client/v4/user/memberships/{}",
            "client/v4/user/organizations/{}",
            "client/v4/user/subscriptions/{}",
            "client/v4/user/tokens/{}",
            "client/v4/zones/{}/waiting_rooms"
        )
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "waiting_rooms"
        HTTP.Query.form(CloudflareContracts46.WaitingRooms.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts46.WaitingRooms {
    public enum Request {}
}

extension CloudflareContracts46.WaitingRooms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}
