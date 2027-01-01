public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts4.Accounts.CloudforceOne.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/search"
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var entityTypes: [CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Request.Create.EntityTypes]?
        public var includeAnalyticsDatasets: Bool?
        public var limit: Int64?

        public init(query: String, entityTypes: [CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Request.Create.EntityTypes]? = nil, includeAnalyticsDatasets: Bool? = nil, limit: Int64? = nil) {
            self.query = query
            self.entityTypes = entityTypes
            self.includeAnalyticsDatasets = includeAnalyticsDatasets
            self.limit = limit
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Messages2]
        public var messages: [Cloudflare.Messages2]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Success

        public init(errors: [Cloudflare.Messages2], messages: [Cloudflare.Messages2], result: CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Messages2],
            messages: [Cloudflare.Messages2],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Request.Create.EntityTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "article": .article
            case "actor": .actor
            case "tag": .tag
            case "event": .event
            case "indicator": .indicator
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .article: "article"
        case .actor: "actor"
        case .tag: "tag"
        case .event: "event"
        case .indicator: "indicator"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Request.Create {
    public enum EntityTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case article
        case actor
        case tag
        case event
        case indicator
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Article.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Article {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case article
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Actor.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Actor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case actor
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Tag.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Tag {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tag
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Event.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Event {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Indicator.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Indicator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var value: String
        public var categoryName: String?

        public init(uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, value: String, categoryName: String? = nil) {
            self.uuid = uuid
            self.value = value
            self.categoryName = categoryName
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Indicator {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case indicator
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("indicator") {
                    return .indicator(try CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Indicator.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("event") {
                    return .event(try CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Event.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("article") {
                    return .article(try CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Article.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("actor") {
                    return .actor(try CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Actor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tag") { return .tag(try CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Tag.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .article(let value): try CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Article.coder.json(value)
                case .actor(let value): try CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Actor.coder.json(value)
                case .tag(let value): try CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Tag.coder.json(value)
                case .event(let value): try CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Event.coder.json(value)
                case .indicator(let value): try CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Indicator.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items {
    @Coded(keys: .snake)
    public struct Article: Hashable, Sendable, JSON.Coded {
        public var articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Article.TypeValue
        public var publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var title: String?

        public init(
            articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            title: String? = nil
        ) {
            self.articleId = articleId
            self.feedId = feedId
            self.publishedAt = publishedAt
            self.title = title
            self.type = .article
        }

        private init(
            articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Article.TypeValue,
            publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            title: String?
        ) {
            self.articleId = articleId
            self.feedId = feedId
            self.type = type
            self.publishedAt = publishedAt
            self.title = title
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var actorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public let type: CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Actor.TypeValue
        public var description: String?
        public var retrievalScore: Double?

        public init(actorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, description: String? = nil, retrievalScore: Double? = nil) {
            self.actorId = actorId
            self.name = name
            self.description = description
            self.retrievalScore = retrievalScore
            self.type = .actor
        }

        private init(
            actorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            type: CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Actor.TypeValue,
            description: String?,
            retrievalScore: Double?
        ) {
            self.actorId = actorId
            self.name = name
            self.type = type
            self.description = description
            self.retrievalScore = retrievalScore
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items {
    @Coded(keys: .snake)
    public struct Tag: Hashable, Sendable, JSON.Coded {
        public var tagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Tag.TypeValue
        public var value: String
        public var description: String?

        public init(tagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, value: String, description: String? = nil) {
            self.tagId = tagId
            self.value = value
            self.description = description
            self.type = .tag
        }

        private init(
            tagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Tag.TypeValue,
            value: String,
            description: String?
        ) {
            self.tagId = tagId
            self.type = type
            self.value = value
            self.description = description
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Event: Hashable, Sendable, JSON.Coded {
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var title: String
        public let type: CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Event.TypeValue

        public init(datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, title: String) {
            self.datasetId = datasetId
            self.eventId = eventId
            self.title = title
            self.type = .event
        }

        private init(
            datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            title: String,
            type: CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Event.TypeValue
        ) {
            self.datasetId = datasetId
            self.eventId = eventId
            self.title = title
            self.type = type
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Indicator: Hashable, Sendable, JSON.Coded {
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var indicatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var indicatorType: String
        public var tags: [CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Indicator.Tags]
        public let type: CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Indicator.TypeValue
        public var value: String

        public init(
            datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            indicatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            indicatorType: String,
            tags: [CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Indicator.Tags],
            value: String
        ) {
            self.datasetId = datasetId
            self.indicatorId = indicatorId
            self.indicatorType = indicatorType
            self.tags = tags
            self.value = value
            self.type = .indicator
        }

        private init(
            datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            indicatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            indicatorType: String,
            tags: [CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Indicator.Tags],
            type: CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Indicator.TypeValue,
            value: String
        ) {
            self.datasetId = datasetId
            self.indicatorId = indicatorId
            self.indicatorType = indicatorType
            self.tags = tags
            self.type = type
            self.value = value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Sources.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "article": .article
            case "actor": .actor
            case "tag": .tag
            case "event": .event
            case "indicator": .indicator
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .article: "article"
        case .actor: "actor"
        case .tag: "tag"
        case .event: "event"
        case .indicator: "indicator"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Sources.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "complete": .complete
            case "degraded": .degraded
            case "unavailable": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "complete"
        case .degraded: "degraded"
        case .unavailable: "unavailable"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Sources {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case article
        case actor
        case tag
        case event
        case indicator
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Sources {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case degraded
        case unavailable
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result {
    public enum Items: Hashable, Sendable, JSON.Coded {
        indirect case article(CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Article)
        indirect case actor(CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Actor)
        indirect case tag(CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Tag)
        indirect case event(CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Event)
        indirect case indicator(CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items.Indicator)
        case other(JSON)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sources: Hashable, Sendable, JSON.Coded {
        public var source: CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Sources.Source
        public var status: CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Sources.Status

        public init(
            source: CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Sources.Source,
            status: CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Sources.Status
        ) {
            self.source = source
            self.status = status
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var items: [CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items]
        public var partial: Bool
        public var sources: [CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Sources]

        public init(
            count: Int64,
            items: [CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Items],
            partial: Bool,
            sources: [CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create.Result.Sources]
        ) {
            self.count = count
            self.items = items
            self.partial = partial
            self.sources = sources
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aggregate: Aggregate.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Reply.Get
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/articles/relevance/aggregate"
        HTTP.Query.form(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var publishedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var publishedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var read: Bool?

        public init(publishedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, publishedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, read: Bool? = nil) {
            self.publishedAfter = publishedAfter
            self.publishedBefore = publishedBefore
            self.read = read
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Reply.Get.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Reply.Get.Success

        public init(errors: [Cloudflare.Errors5], result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Reply.Get.Result) {
            self.errors = errors
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Reply.Get.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Reply.Get.Success
        ) {
            self.errors = errors
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Combined: Hashable, Sendable, JSON.Coded {
        public var articles: Cloudflare.Articles
        public var staleArticles: Int64

        public init(articles: Cloudflare.Articles, staleArticles: Int64) {
            self.articles = articles
            self.staleArticles = staleArticles
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Priorities: Hashable, Sendable, JSON.Coded {
        public var articles: Cloudflare.Articles
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(articles: Cloudflare.Articles, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.articles = articles
            self.id = id
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Reply.Get.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var combined: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Reply.Get.Result.Combined
        public var priorities: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Reply.Get.Result.Priorities]

        public init(
            combined: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Reply.Get.Result.Combined,
            priorities: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Reply.Get.Result.Priorities]
        ) {
            self.combined = combined
            self.priorities = priorities
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
