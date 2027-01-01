public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_6
public import Cloudflare_Types_8
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts13.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BasinCatalog: BasinCatalog.Interface, Sendable {
        public protocol Interface {
            var credential: CloudflareContracts13.Accounts.BasinCatalog.Credential { get }
            var maintenanceConfigs: CloudflareContracts13.Accounts.BasinCatalog.MaintenanceConfigs { get }
            var namespaces: CloudflareContracts13.Accounts.BasinCatalog.Namespaces { get }
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.BasinCatalog.Reply.GetAccountId
            func get(accountId: String, bucketName: String) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.BasinCatalog.Reply.GetAccountIdBucketName
            func delete(accountId: String, bucketName: String, _ query: CloudflareContracts13.Accounts.BasinCatalog.Request.DeleteQuery) async throws(Cloudflare.Failure)
            func disable(accountId: String, bucketName: String) async throws(Cloudflare.Failure)
            func enable(
                accountId: String,
                bucketName: String,
                _ request: CloudflareContracts13.Accounts.BasinCatalog.Request.Enable
            ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.BasinCatalog.Reply.Enable
        }
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog: HTTP.Interface {}

extension CloudflareContracts13.Accounts.BasinCatalog.GetAccountId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "basin-catalog"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts13.Accounts.BasinCatalog.Reply.GetAccountId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts13.Accounts.BasinCatalog.Reply.GetAccountId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog.GetAccountIdBucketName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "basin-catalog"
        \.bucketName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts13.Accounts.BasinCatalog.Reply.GetAccountIdBucketName.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts13.Accounts.BasinCatalog.Reply.GetAccountIdBucketName.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "basin-catalog"
        \.bucketName
        "delete"
        HTTP.Query.form(CloudflareContracts13.Accounts.BasinCatalog.Request.DeleteQuery.self)
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog.Disable: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "basin-catalog"
        \.bucketName
        "disable"
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog.Enable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "basin-catalog"
        \.bucketName
        "enable"
        HTTP.Body.json(CloudflareContracts13.Accounts.BasinCatalog.Request.Enable.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts13.Accounts.BasinCatalog.Reply.Enable.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts13.Accounts.BasinCatalog.Reply.Enable.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.BasinCatalog.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enable: Hashable, Sendable, JSON.Coded {
        public var credential: Cloudflare.R2DataCatalogCatalogCredentialRequest?
        public var jurisdiction: CloudflareContracts13.Accounts.BasinCatalog.Request.Enable.Jurisdiction?

        public init(credential: Cloudflare.R2DataCatalogCatalogCredentialRequest? = nil, jurisdiction: CloudflareContracts13.Accounts.BasinCatalog.Request.Enable.Jurisdiction? = nil) {
            self.credential = credential
            self.jurisdiction = jurisdiction
        }
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog {
    public enum Reply {}
}

extension CloudflareContracts13.Accounts.BasinCatalog.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountId: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors2]
        public var messages: [Cloudflare.Errors2]
        public var success: Bool
        public var result: Cloudflare.R2DataCatalogCatalogList?

        public init(errors: [Cloudflare.Errors2], messages: [Cloudflare.Errors2], success: Bool, result: Cloudflare.R2DataCatalogCatalogList? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdBucketName: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors2]
        public var messages: [Cloudflare.Errors2]
        public var success: Bool
        public var result: Cloudflare.R2DataCatalogCatalog?

        public init(errors: [Cloudflare.Errors2], messages: [Cloudflare.Errors2], success: Bool, result: Cloudflare.R2DataCatalogCatalog? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enable: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors2]
        public var messages: [Cloudflare.Errors2]
        public var success: Bool
        public var result: Cloudflare.R2DataCatalogCatalogActivationResponse?

        public init(errors: [Cloudflare.Errors2], messages: [Cloudflare.Errors2], success: Bool, result: Cloudflare.R2DataCatalogCatalogActivationResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog.Request.Enable.Jurisdiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "fedramp": .fedramp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .fedramp: "fedramp"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog.Request.Enable {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case fedramp
        case other(String)
    }
}

extension CloudflareContracts13.Accounts.BillableUsage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Info: Info.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.BillableUsageApiUsageInfoResponse
        }
    }
}

extension CloudflareContracts13.Accounts.BillableUsage.Info: HTTP.Interface {}

extension CloudflareContracts13.Accounts.BillableUsage.Info.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "billable-usage/info"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillableUsageApiUsageInfoResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillableUsageApiUsageInfoResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BillableUsage: BillableUsage.Interface, Sendable {
        public protocol Interface {
            var info: CloudflareContracts13.Accounts.BillableUsage.Info { get }
            func list(accountId: String, _ query: CloudflareContracts13.Accounts.BillableUsage.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.BillableUsageApiUsageResponse
        }
    }
}

extension CloudflareContracts13.Accounts.BillableUsage: HTTP.Interface {}

extension CloudflareContracts13.Accounts.BillableUsage.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "billable-usage"
        HTTP.Query.form(CloudflareContracts13.Accounts.BillableUsage.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillableUsageApiUsageResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillableUsageApiUsageResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.BillableUsage {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.BillableUsage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(from: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, to: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) {
            self.from = from
            self.to = to
        }
    }
}

extension CloudflareContracts13.Accounts.Billable.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BillableMetrics: BillableMetrics.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts13.Accounts.Billable.Usage.BillableMetrics.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.BillableUsageApiV2AccountBillableMetricsResponse
        }
    }
}

extension CloudflareContracts13.Accounts.Billable.Usage.BillableMetrics: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Billable.Usage.BillableMetrics.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "billable/usage/billable-metrics"
        HTTP.Query.form(CloudflareContracts13.Accounts.Billable.Usage.BillableMetrics.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillableUsageApiV2AccountBillableMetricsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillableUsageApiV2AccountBillableMetricsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Billable.Usage.BillableMetrics {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Billable.Usage.BillableMetrics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(from: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, to: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) {
            self.from = from
            self.to = to
        }
    }
}

extension CloudflareContracts13.Accounts.Billable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            var billableMetrics: CloudflareContracts13.Accounts.Billable.Usage.BillableMetrics { get }
            func list(accountId: String, _ query: CloudflareContracts13.Accounts.Billable.Usage.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.BillableUsageApiV2UsageResponse
            func create(accountId: String, _ request: CloudflareContracts13.Accounts.Billable.Usage.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.BillableUsageApiV2UsageResponse
        }
    }
}

extension CloudflareContracts13.Accounts.Billable.Usage: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Billable.Usage.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "billable/usage"
        HTTP.Query.form(CloudflareContracts13.Accounts.Billable.Usage.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillableUsageApiV2UsageResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillableUsageApiV2UsageResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Billable.Usage.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "billable/usage"
        HTTP.Body.json(CloudflareContracts13.Accounts.Billable.Usage.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillableUsageApiV2UsageResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillableUsageApiV2UsageResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Billable.Usage {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Billable.Usage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(from: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, to: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) {
            self.from = from
            self.to = to
        }
    }
}

extension CloudflareContracts13.Accounts.Billable.Usage.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("FilterBy")
        public var filterBy: Cloudflare.BillableUsageApiV2FilterBy?
        @Named("Granularity")
        public var granularity: CloudflareContracts13.Accounts.Billable.Usage.Request.Create.Granularity?
        @Named("GroupBy")
        public var groupBy: [Cloudflare.BillableUsageApiV2GroupBy]?
        @Named("Metric")
        public var metric: CloudflareContracts13.Accounts.Billable.Usage.Request.Create.Metric?
        @Named("TimePeriod")
        public var timePeriod: Cloudflare.BillableUsageApiV2TimePeriod?

        public init(
            filterBy: Cloudflare.BillableUsageApiV2FilterBy? = nil,
            granularity: CloudflareContracts13.Accounts.Billable.Usage.Request.Create.Granularity? = nil,
            groupBy: [Cloudflare.BillableUsageApiV2GroupBy]? = nil,
            metric: CloudflareContracts13.Accounts.Billable.Usage.Request.Create.Metric? = nil,
            timePeriod: Cloudflare.BillableUsageApiV2TimePeriod? = nil
        ) {
            self.filterBy = filterBy
            self.granularity = granularity
            self.groupBy = groupBy
            self.metric = metric
            self.timePeriod = timePeriod
        }
    }
}

extension CloudflareContracts13.Accounts.Billable.Usage.Request.Create.Granularity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAILY": .daily
            case "PERIOD": .period
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "DAILY"
        case .period: "PERIOD"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts13.Accounts.Billable.Usage.Request.Create.Metric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "usage": .usage
            case "cost": .cost
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usage: "usage"
        case .cost: "cost"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts13.Accounts.Billable.Usage.Request.Create {
    public enum Granularity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case period
        case other(String)
    }
}

extension CloudflareContracts13.Accounts.Billable.Usage.Request.Create {
    public enum Metric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usage
        case cost
        case other(String)
    }
}

extension CloudflareContracts13.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billable: Billable.Interface, Sendable {
        public protocol Interface {
            var usage: CloudflareContracts13.Accounts.Billable.Usage { get }
        }
    }
}

extension CloudflareContracts13.Accounts.Billable: HTTP.Interface {}
