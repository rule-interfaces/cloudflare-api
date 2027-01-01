public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_9
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension CloudflareContracts46 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecurityCenter: SecurityCenter.Interface, Sendable {
        public protocol Interface {
            var insights: CloudflareContracts46.SecurityCenter.Insights { get }
        }
    }
}

extension CloudflareContracts46.SecurityCenter: HTTP.Interface {}

extension CloudflareContracts46.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func list(
                accountOrZone: String,
                accountOrZoneId: String,
                _ query: CloudflareContracts46.Stream.Usage.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.UsageAnalyticsStreamUsageResponse
        }
    }
}

extension CloudflareContracts46.Stream.Usage: HTTP.Interface {}

extension CloudflareContracts46.Stream.Usage.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/stream/usage", "client/v4/accounts/{}/stream/{}", "client/v4/zones/{}/stream/usage")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "stream/usage"
        HTTP.Query.form(CloudflareContracts46.Stream.Usage.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.UsageAnalyticsStreamUsageResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.UsageAnalyticsStreamUsageResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts46.Stream.Usage {
    public enum Request {}
}

extension CloudflareContracts46.Stream.Usage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var metrics: String?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var timeDelta: CloudflareContracts46.Stream.Usage.Request.ListQuery.TimeDelta?
        public var limit: Int64?
        public var filters: String?

        public init(
            metrics: String? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeDelta: CloudflareContracts46.Stream.Usage.Request.ListQuery.TimeDelta? = nil,
            limit: Int64? = nil,
            filters: String? = nil
        ) {
            self.metrics = metrics
            self.since = since
            self.until = until
            self.timeDelta = timeDelta
            self.limit = limit
            self.filters = filters
        }
    }
}

extension CloudflareContracts46.Stream.Usage.Request.ListQuery.TimeDelta {
    public var description: String { rawValue }
}

extension CloudflareContracts46.Stream.Usage.Request.ListQuery {
    public enum TimeDelta: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hour
        case day
        case week
        case month
        case quarter
        case year
    }
}
