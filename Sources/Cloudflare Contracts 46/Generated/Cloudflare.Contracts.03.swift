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

extension CloudflareContracts46.SecurityCenter.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PartnerCount: PartnerCount.Interface, Sendable {
        public protocol Interface {
            func get(
                accountOrZone: String,
                accountOrZoneId: String,
                _ query: CloudflareContracts46.SecurityCenter.Insights.PartnerCount.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterPartnerInsightCountResponse
        }
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.PartnerCount: HTTP.Interface {}

extension CloudflareContracts46.SecurityCenter.Insights.PartnerCount.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/security-center/insights/partner-count", "client/v4/zones/{}/security-center/insights/partner-count")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "security-center/insights/partner-count"
        HTTP.Query.form(CloudflareContracts46.SecurityCenter.Insights.PartnerCount.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecurityCenterPartnerInsightCountResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecurityCenterPartnerInsightCountResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.PartnerCount {
    public enum Request {}
}

extension CloudflareContracts46.SecurityCenter.Insights.PartnerCount.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public let source: CloudflareContracts46.SecurityCenter.Insights.PartnerCount.Request.GetQuery.Source

        public init() {
            self.source = .riskrecon
        }

        private init(source: CloudflareContracts46.SecurityCenter.Insights.PartnerCount.Request.GetQuery.Source) {
            self.source = source
        }
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.PartnerCount.Request.GetQuery.Source {
    public var description: String { rawValue }
}

extension CloudflareContracts46.SecurityCenter.Insights.PartnerCount.Request.GetQuery {
    public enum Source: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case riskrecon
    }
}
