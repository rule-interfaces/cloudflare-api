public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Indicators: Indicators.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Reply.Get
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/indicators"
        HTTP.Query.form(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var value: String?
        public var search: String?
        public var perPage: Int64?
        public var sort: String?
        public var includeTotal: Bool?
        public var cursor: String?

        public init(
            feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            value: String? = nil,
            search: String? = nil,
            perPage: Int64? = nil,
            sort: String? = nil,
            includeTotal: Bool? = nil,
            cursor: String? = nil
        ) {
            self.feedId = feedId
            self.articleId = articleId
            self.value = value
            self.search = search
            self.perPage = perPage
            self.sort = sort
            self.includeTotal = includeTotal
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Reply.Get.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Reply.Get.Success

        public init(errors: [Cloudflare.Errors5], result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Reply.Get.Result) {
            self.errors = errors
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Reply.Get.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Reply.Get.Success
        ) {
            self.errors = errors
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Reply.Get.Result.Indicators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Event: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var publishedAt: String

        public init(id: String, publishedAt: String) {
            self.id = id
            self.publishedAt = publishedAt
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Reply.Get.Result {
    @Coded(keys: .snake)
    public struct Indicators: Hashable, Sendable, JSON.Coded {
        public var articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var type: String
        public var value: String
        public var articleTitle: String?
        public var datasetId: String?
        public var event: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Reply.Get.Result.Indicators.Event?
        public var feedDisplayName: String?
        public var observedAt: String?

        public init(
            articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: String,
            value: String,
            articleTitle: String? = nil,
            datasetId: String? = nil,
            event: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Reply.Get.Result.Indicators.Event? = nil,
            feedDisplayName: String? = nil,
            observedAt: String? = nil
        ) {
            self.articleId = articleId
            self.feedId = feedId
            self.id = id
            self.type = type
            self.value = value
            self.articleTitle = articleTitle
            self.datasetId = datasetId
            self.event = event
            self.feedDisplayName = feedDisplayName
            self.observedAt = observedAt
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Reply.Get.Result {
    @Coded(keys: .snake)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var hasMore: Bool
        public var page: Int64
        public var perPage: Int64
        public var totalCountIsExact: Bool
        public var cursor: String?
        public var totalCount: Int64?

        public init(count: Int64, hasMore: Bool, page: Int64, perPage: Int64, totalCountIsExact: Bool, cursor: String? = nil, totalCount: Int64? = nil) {
            self.count = count
            self.hasMore = hasMore
            self.page = page
            self.perPage = perPage
            self.totalCountIsExact = totalCountIsExact
            self.cursor = cursor
            self.totalCount = totalCount
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Reply.Get.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var indicators: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Reply.Get.Result.Indicators]
        public var pagination: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Reply.Get.Result.Pagination

        public init(
            indicators: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Reply.Get.Result.Indicators],
            pagination: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Reply.Get.Result.Pagination
        ) {
            self.indicators = indicators
            self.pagination = pagination
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search.Reply.Get
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/search"
        HTTP.Query.form(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search.Request.GetQuery.self).minimum(1, "feed_id") { $0.feedId?.count }
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var query: String
        public var maxResults: Cloudflare.Change<String>?
        public var feedId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(query: String, maxResults: Cloudflare.Change<String>? = nil, feedId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil) {
            self.query = query
            self.maxResults = maxResults
            self.feedId = feedId
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search.Reply.Get.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search.Reply.Get.Success

        public init(errors: [Cloudflare.Errors5], result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search.Reply.Get.Result) {
            self.errors = errors
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search.Reply.Get.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search.Reply.Get.Success
        ) {
            self.errors = errors
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search.Reply.Get.Result {
    @Coded(keys: .snake)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var score: Double
        public var text: String
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            score: Double,
            text: String,
            datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.articleId = articleId
            self.feedId = feedId
            self.score = score
            self.text = text
            self.datasetId = datasetId
            self.eventId = eventId
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search.Reply.Get.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var results: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search.Reply.Get.Result.Results]

        public init(count: Int64, results: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search.Reply.Get.Result.Results]) {
            self.count = count
            self.results = results
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
