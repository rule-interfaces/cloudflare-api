public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_8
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
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Indicators: Indicators.Interface, Sendable {
        public protocol Interface {
            var bulk: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Bulk { get }
            var create: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Create { get }
            var tags: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Tags { get }
            var relationships: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships { get }
            func list(
                accountId: String,
                datasetId: String,
                _ query: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Reply.List
            func delete(
                accountId: String,
                datasetId: String,
                _ query: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Request.DeleteAccountIdDatasetIdQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Reply.DeleteAccountIdDatasetIdQuery
            func get(accountId: String, datasetId: String, indicatorId: String) async throws(Cloudflare.Failure) -> Cloudflare.PostIndicatorCreateReply
            func update(
                accountId: String,
                datasetId: String,
                indicatorId: String,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostIndicatorCreateReply
            func delete(accountId: String, datasetId: String, indicatorId: String) async throws(Cloudflare.Failure) -> Cloudflare.DeleteGroupDeleteReply
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        "indicators"
        HTTP.Query.form(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Request.ListQuery.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.DeleteAccountIdDatasetIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        "indicators"
        HTTP.Query.form(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Request.DeleteAccountIdDatasetIdQuery.self).minimum(1, "indicatorIds") { $0.indicatorIds.count }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/cloudforce-one/events/dataset/{}/indicators/tags")
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        "indicators"
        \.indicatorId
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        "indicators"
        \.indicatorId
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Request.Update.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.DeleteAccountIdDatasetIdIndicatorId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        "indicators"
        \.indicatorId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteGroupDeleteReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteGroupDeleteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?
        public var name: String?
        @Named("indicatorType")
        public var indicatorType: String?
        @Named("relatedEvent")
        public var relatedEvent: [String]?

        public init(page: Int64? = nil, pageSize: Int64? = nil, name: String? = nil, indicatorType: String? = nil, relatedEvent: [String]? = nil) {
            self.page = page
            self.pageSize = pageSize
            self.name = name
            self.indicatorType = indicatorType
            self.relatedEvent = relatedEvent
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteAccountIdDatasetIdQuery: Hashable, Sendable, Form.Coded {
        @Named("indicatorIds")
        public var indicatorIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(indicatorIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.indicatorIds = indicatorIds
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("indicatorType")
        public var indicatorType: String?
        @Named("relatedEvents")
        public var relatedEvents: [Cloudflare.RelatedEvents2]?
        public var tags: [Cloudflare.Tags2]?
        public var tlp: String?
        public var value: String?

        public init(indicatorType: String? = nil, relatedEvents: [Cloudflare.RelatedEvents2]? = nil, tags: [Cloudflare.Tags2]? = nil, tlp: String? = nil, value: String? = nil) {
            self.indicatorType = indicatorType
            self.relatedEvents = relatedEvents
            self.tags = tags
            self.tlp = tlp
            self.value = value
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators {
    public enum Reply {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var indicators: [Cloudflare.Indicators2]
        public var pagination: Cloudflare.Pagination

        public init(indicators: [Cloudflare.Indicators2], pagination: Cloudflare.Pagination) {
            self.indicators = indicators
            self.pagination = pagination
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccountIdDatasetIdQuery: Hashable, Sendable, JSON.Coded {
        @Named("deletedCount")
        public var deletedCount: Int64
        @Named("missingUUIDs")
        public var missingUuids: [String]?

        public init(deletedCount: Int64, missingUuids: [String]? = nil) {
            self.deletedCount = deletedCount
            self.missingUuids = missingUuids
        }
    }
}
