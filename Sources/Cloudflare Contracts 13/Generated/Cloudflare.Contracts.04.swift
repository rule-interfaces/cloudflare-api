public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_6
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts13.Accounts.Alerting.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Silences: Silences.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AaaSilencesComponentsSchemasResponseCollection
            func create(accountId: String, _ request: [Cloudflare.AaaSilenceCreateRequest]) async throws(Cloudflare.Failure) -> Cloudflare.AaaApiResponseCommon2
            func replace(accountId: String, _ request: [Cloudflare.AaaSilenceUpdateRequest]) async throws(Cloudflare.Failure) -> Cloudflare.AaaSilencesComponentsSchemasResponseCollection
            func get(accountId: String, silenceId: String) async throws(Cloudflare.Failure) -> Cloudflare.AaaSilenceComponentsSchemasResponseCollection
            func delete(accountId: String, silenceId: String) async throws(Cloudflare.Failure) -> Cloudflare.AaaApiResponseCommon2
        }
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Silences: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Alerting.V3.Silences.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "alerting/v3/silences"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaSilencesComponentsSchemasResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaSilencesComponentsSchemasResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Silences.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "alerting/v3/silences"
        HTTP.Body.json([Cloudflare.AaaSilenceCreateRequest].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaApiResponseCommon2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaApiResponseCommon2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Silences.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "alerting/v3/silences"
        HTTP.Body.json([Cloudflare.AaaSilenceUpdateRequest].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaSilencesComponentsSchemasResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaSilencesComponentsSchemasResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Silences.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "alerting/v3/silences"
        \.silenceId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaSilenceComponentsSchemasResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaSilenceComponentsSchemasResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Silences.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "alerting/v3/silences"
        \.silenceId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaApiResponseCommon2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaApiResponseCommon2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V3: V3.Interface, Sendable {
        public protocol Interface {
            var availableAlerts: CloudflareContracts13.Accounts.Alerting.V3.AvailableAlerts { get }
            var destinations: CloudflareContracts13.Accounts.Alerting.V3.Destinations { get }
            var history: CloudflareContracts13.Accounts.Alerting.V3.History { get }
            var policies: CloudflareContracts13.Accounts.Alerting.V3.Policies { get }
            var silences: CloudflareContracts13.Accounts.Alerting.V3.Silences { get }
        }
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3: HTTP.Interface {}

extension CloudflareContracts13.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alerting: Alerting.Interface, Sendable {
        public protocol Interface {
            var v3: CloudflareContracts13.Accounts.Alerting.V3 { get }
        }
    }
}

extension CloudflareContracts13.Accounts.Alerting: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.ContentFindings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TopN: TopN.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.ContentFindings.TopN.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.ArtTopNResponse
        }
    }
}

extension CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.ContentFindings.TopN: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.ContentFindings.TopN.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "analytics/query/data-security/content-findings/top-n"
        HTTP.Body.json(CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.ContentFindings.TopN.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ArtTopNResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ArtTopNResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.ContentFindings.TopN {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.ContentFindings.TopN.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var filters: [Cloudflare.ArtFilter]
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var n: Int64
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(filters: [Cloudflare.ArtFilter], from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, n: Int64, to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.filters = filters
            self.from = from
            self.n = n
            self.to = to
        }
    }
}

extension CloudflareContracts13.Accounts.Analytics.Query.DataSecurity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ContentFindings: ContentFindings.Interface, Sendable {
        public protocol Interface {
            var topN: CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.ContentFindings.TopN { get }
        }
    }
}

extension CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.ContentFindings: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings.Summary.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.ArtSummaryResponse
        }
    }
}

extension CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings.Summary: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings.Summary.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "analytics/query/data-security/findings/summary"
        HTTP.Body.json(CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings.Summary.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ArtSummaryResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ArtSummaryResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings.Summary {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings.Summary.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var filters: [Cloudflare.ArtFilter]
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(filters: [Cloudflare.ArtFilter], from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.filters = filters
            self.from = from
            self.to = to
        }
    }
}

extension CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings.Timeseries.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.ArtDataSecurityFindingsTimeseriesResponse
        }
    }
}

extension CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings.Timeseries: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings.Timeseries.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "analytics/query/data-security/findings/timeseries"
        HTTP.Body.json(CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings.Timeseries.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ArtDataSecurityFindingsTimeseriesResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ArtDataSecurityFindingsTimeseriesResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings.Timeseries {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings.Timeseries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var filters: [Cloudflare.ArtFilter]
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(filters: [Cloudflare.ArtFilter], from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.filters = filters
            self.from = from
            self.to = to
        }
    }
}

extension CloudflareContracts13.Accounts.Analytics.Query.DataSecurity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Findings: Findings.Interface, Sendable {
        public protocol Interface {
            var summary: CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings.Summary { get }
            var timeseries: CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings.Timeseries { get }
        }
    }
}

extension CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Analytics.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DataSecurity: DataSecurity.Interface, Sendable {
        public protocol Interface {
            var contentFindings: CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.ContentFindings { get }
            var findings: CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings { get }
        }
    }
}

extension CloudflareContracts13.Accounts.Analytics.Query.DataSecurity: HTTP.Interface {}
