public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension CloudflareContracts30.Accounts.ZtRiskScoring {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, _ query: CloudflareContracts30.Accounts.ZtRiskScoring.Summary.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RiskScoringRiskSummaryResponse
        }
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Summary: HTTP.Interface {}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "zt_risk_scoring/summary"
        HTTP.Query.form(CloudflareContracts30.Accounts.ZtRiskScoring.Summary.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RiskScoringRiskSummaryResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RiskScoringRiskSummaryResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Summary {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var orderBy: CloudflareContracts30.Accounts.ZtRiskScoring.Summary.Request.GetQuery.OrderBy?
        public var direction: CloudflareContracts30.Accounts.ZtRiskScoring.Summary.Request.GetQuery.Direction?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            orderBy: CloudflareContracts30.Accounts.ZtRiskScoring.Summary.Request.GetQuery.OrderBy? = nil,
            direction: CloudflareContracts30.Accounts.ZtRiskScoring.Summary.Request.GetQuery.Direction? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.orderBy = orderBy
            self.direction = direction
        }
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Summary.Request.GetQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Summary.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Summary.Request.GetQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lastEvent = "last_event"
        case eventCount = "event_count"
        case maxRiskLevel = "max_risk_level"
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Summary.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EventClusters: EventClusters.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts30.Accounts.ZtRiskScoring.EventClusters.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RiskScoringRiskEventClustersResponse
        }
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.EventClusters: HTTP.Interface {}

extension CloudflareContracts30.Accounts.ZtRiskScoring.EventClusters.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/zt_risk_scoring/behaviors/{}", "client/v4/accounts/{}/zt_risk_scoring/integrations/{}")
        "client/v4/accounts"
        \.accountId
        "zt_risk_scoring"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "event_clusters"
        HTTP.Query.form(CloudflareContracts30.Accounts.ZtRiskScoring.EventClusters.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RiskScoringRiskEventClustersResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RiskScoringRiskEventClustersResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.EventClusters {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.EventClusters.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("timestamp.between")
        public var timestampBetween: String?
        public var timeZone: String?
        public var page: Int64?
        public var perPage: Int64?

        public init(timestampBetween: String? = nil, timeZone: String? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.timestampBetween = timestampBetween
            self.timeZone = timeZone
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts30.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ZtRiskScoring: ZtRiskScoring.Interface, Sendable {
        public protocol Interface {
            var behaviors: CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors { get }
            var integrations: CloudflareContracts30.Accounts.ZtRiskScoring.Integrations { get }
            var summary: CloudflareContracts30.Accounts.ZtRiskScoring.Summary { get }
            var eventClusters: CloudflareContracts30.Accounts.ZtRiskScoring.EventClusters { get }
            func get(
                accountId: String,
                userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts30.Accounts.ZtRiskScoring.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RiskScoringRiskEventsResponse
            func reset(accountId: String, userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.RiskScoringEmptyResponse
        }
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring: HTTP.Interface {}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/zt_risk_scoring/behaviors", "client/v4/accounts/{}/zt_risk_scoring/integrations", "client/v4/accounts/{}/zt_risk_scoring/summary")
        "client/v4/accounts"
        \.accountId
        "zt_risk_scoring"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(CloudflareContracts30.Accounts.ZtRiskScoring.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RiskScoringRiskEventsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RiskScoringRiskEventsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Reset: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "zt_risk_scoring"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "reset"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RiskScoringEmptyResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RiskScoringEmptyResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("timestamp.between")
        public var timestampBetween: String?
        public var timeZone: String?
        public var page: Int64?
        public var perPage: Int64?
        public var orderBy: CloudflareContracts30.Accounts.ZtRiskScoring.Request.GetQuery.OrderBy?
        public var direction: CloudflareContracts30.Accounts.ZtRiskScoring.Request.GetQuery.Direction?

        public init(
            timestampBetween: String? = nil,
            timeZone: String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            orderBy: CloudflareContracts30.Accounts.ZtRiskScoring.Request.GetQuery.OrderBy? = nil,
            direction: CloudflareContracts30.Accounts.ZtRiskScoring.Request.GetQuery.Direction? = nil
        ) {
            self.timestampBetween = timestampBetween
            self.timeZone = timeZone
            self.page = page
            self.perPage = perPage
            self.orderBy = orderBy
            self.direction = direction
        }
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Request.GetQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Request.GetQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case timestamp
        case riskLevel = "risk_level"
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
