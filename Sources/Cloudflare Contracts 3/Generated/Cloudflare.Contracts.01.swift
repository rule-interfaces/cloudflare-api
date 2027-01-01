public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aggregate: Aggregate.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Reply.Get
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/indicators/aggregate"
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Request.GetQuery.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggregateBy")
        public var aggregateBy: String
        public var measure: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Request.GetQuery.Measure?
        @Named("tagUuid")
        public var tagUuid: String?
        @Named("datasetIds")
        public var datasetIds: [String]?
        @Named("createdAfter")
        public var createdAfter: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Request.GetQuery.CreatedAfter?
        @Named("createdBefore")
        public var createdBefore: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Request.GetQuery.CreatedBefore?
        @Named("eventDateAfter")
        public var eventDateAfter: String?
        @Named("eventDateBefore")
        public var eventDateBefore: String?
        public var limit: Int64?

        public init(
            aggregateBy: String,
            measure: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Request.GetQuery.Measure? = nil,
            tagUuid: String? = nil,
            datasetIds: [String]? = nil,
            createdAfter: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Request.GetQuery.CreatedAfter? = nil,
            createdBefore: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Request.GetQuery.CreatedBefore? = nil,
            eventDateAfter: String? = nil,
            eventDateBefore: String? = nil,
            limit: Int64? = nil
        ) {
            self.aggregateBy = aggregateBy
            self.measure = measure
            self.tagUuid = tagUuid
            self.datasetIds = datasetIds
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.eventDateAfter = eventDateAfter
            self.eventDateBefore = eventDateBefore
            self.limit = limit
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("aggregateBy")
        public var aggregateBy: String
        public var aggregations: [CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Reply.Get.Aggregations]
        @Named("failedDatasets")
        public var failedDatasets: Double
        public var total: Double

        public init(aggregateBy: String, aggregations: [CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Reply.Get.Aggregations], failedDatasets: Double, total: Double) {
            self.aggregateBy = aggregateBy
            self.aggregations = aggregations
            self.failedDatasets = failedDatasets
            self.total = total
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Request.GetQuery.Measure {
    public var description: String { rawValue }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Request.GetQuery.CreatedAfter {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.fields, node) { return .dateTime(value) }
                if let value = Cloudflare.read(String.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .dateTime(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Request.GetQuery.CreatedBefore {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.fields, node) { return .dateTime(value) }
                if let value = Cloudflare.read(String.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .dateTime(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Request.GetQuery {
    public enum Measure: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case indicators
        case relationships
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Request.GetQuery {
    public indirect enum CreatedAfter: Hashable, Sendable, Form.Coded {
        case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        case text(String)
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Request.GetQuery {
    public indirect enum CreatedBefore: Hashable, Sendable, Form.Coded {
        case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        case text(String)
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Aggregations: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        @Rest
        public var additional: [String: JSON]

        public init(count: Int64, additional: [String: JSON] = [:]) {
            self.count = count
            self.additional = additional
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Indicators: Indicators.Interface, Sendable {
        public protocol Interface {
            var aggregate: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate { get }
            func get(
                accountId: String,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/indicators"
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("datasetIds")
        public var datasetIds: [String]?
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?
        public var search: [CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.Search]?
        public var name: String?
        @Named("indicatorType")
        public var indicatorType: String?
        @Named("relatedEvents")
        public var relatedEvents: [String]?
        public var tags: [String]?
        @Named("tagSearch")
        public var tagSearch: [CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.TagSearch]?
        @Named("createdAfter")
        public var createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdBefore")
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("relatedEventsLimit")
        public var relatedEventsLimit: Int64?
        @Named("includeTags")
        public var includeTags: Bool?
        @Named("includeTotalCount")
        public var includeTotalCount: Bool?
        public var format: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.Format?
        public var cache: String?
        public var cursor: String?

        public init(
            datasetIds: [String]? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            search: [CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.Search]? = nil,
            name: String? = nil,
            indicatorType: String? = nil,
            relatedEvents: [String]? = nil,
            tags: [String]? = nil,
            tagSearch: [CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.TagSearch]? = nil,
            createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            relatedEventsLimit: Int64? = nil,
            includeTags: Bool? = nil,
            includeTotalCount: Bool? = nil,
            format: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.Format? = nil,
            cache: String? = nil,
            cursor: String? = nil
        ) {
            self.datasetIds = datasetIds
            self.page = page
            self.pageSize = pageSize
            self.search = search
            self.name = name
            self.indicatorType = indicatorType
            self.relatedEvents = relatedEvents
            self.tags = tags
            self.tagSearch = tagSearch
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.relatedEventsLimit = relatedEventsLimit
            self.includeTags = includeTags
            self.includeTotalCount = includeTotalCount
            self.format = format
            self.cache = cache
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var properties: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties
        public var type: String

        @inline(never)
        public init(properties: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties, type: String) {
            self.properties = properties
            self.type = type
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.Search.Field {
    public var description: String { rawValue }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.Search.Op {
    public var description: String { rawValue }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.Search.Value {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Cloudflare.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.Search {
    public enum Field: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case value
        case indicatorType
        case uuid
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.Search {
    public enum Op: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case equals
        case not
        case gt
        case gte
        case lt
        case lte
        case like
        case contains
        case startsWith
        case endsWith
        case `in`
        case find
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.Search {
    public indirect enum Value: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.TagSearch.Field {
    public var description: String { rawValue }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.TagSearch.Op {
    public var description: String { rawValue }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.TagSearch.Value.List {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Double.fields, node) { return .number(value) }
                if let value = Cloudflare.read(String.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.TagSearch.Value {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Double.fields, node) { return .number(value) }
                if let value = Cloudflare.read(Form.Repeated(CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.TagSearch.Value.List.fields), node) { return .list(value) }
                if let value = Cloudflare.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.TagSearch.Value.List.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.TagSearch.Value {
    public indirect enum List: Hashable, Sendable, Form.Coded {
        case text(String)
        case number(Double)
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.TagSearch {
    public enum Field: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case value
        case categoryId
        case actorCategory
        case aliasGroupNames
        case attributionConfidence
        case attributionOrganization
        case motive
        case opsecLevel
        case originCountryIso = "originCountryISO"
        case sophisticationLevel
        case priority
        case analyticPriority
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.TagSearch {
    public enum Op: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case equals
        case not
        case gt
        case gte
        case lt
        case lte
        case like
        case contains
        case startsWith
        case endsWith
        case `in`
        case find
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.TagSearch {
    public indirect enum Value: Hashable, Sendable, Form.Coded {
        case text(String)
        case number(Double)
        case list([CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.TagSearch.Value.List])
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct Search: Hashable, Sendable, Form.Coded {
        public var field: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.Search.Field
        public var op: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.Search.Op
        public var value: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.Search.Value

        public init(
            field: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.Search.Field,
            op: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.Search.Op,
            value: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.Search.Value
        ) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct TagSearch: Hashable, Sendable, Form.Coded {
        public var field: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.TagSearch.Field
        public var op: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.TagSearch.Op
        public var value: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.TagSearch.Value?

        public init(
            field: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.TagSearch.Field,
            op: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.TagSearch.Op,
            value: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.TagSearch.Value? = nil
        ) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json
        case stix2
        case taxii
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties.Completeness.Properties.FailedShards.Items {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        @Named("datasetId")
        public var datasetId: Cloudflare.Items
        @Named("shardId")
        public var shardId: Cloudflare.Items

        public init(datasetId: Cloudflare.Items, shardId: Cloudflare.Items) {
            self.datasetId = datasetId
            self.shardId = shardId
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties.Completeness.Properties.FailedShards {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var properties: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties.Completeness.Properties.FailedShards.Items.Properties
        public var type: String

        public init(properties: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties.Completeness.Properties.FailedShards.Items.Properties, type: String) {
            self.properties = properties
            self.type = type
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties.Completeness.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FailedShards: Hashable, Sendable, JSON.Coded {
        public var items: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties.Completeness.Properties.FailedShards.Items
        public var type: String

        public init(items: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties.Completeness.Properties.FailedShards.Items, type: String) {
            self.items = items
            self.type = type
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties.Completeness {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var complete: Cloudflare.Items
        @Named("failedDatasets")
        public var failedDatasets: Cloudflare.GetAttackerListReply
        @Named("failedShards")
        public var failedShards: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties.Completeness.Properties.FailedShards
        public var warnings: Cloudflare.GetAttackerListReply

        public init(
            complete: Cloudflare.Items,
            failedDatasets: Cloudflare.GetAttackerListReply,
            failedShards: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties.Completeness.Properties.FailedShards,
            warnings: Cloudflare.GetAttackerListReply
        ) {
            self.complete = complete
            self.failedDatasets = failedDatasets
            self.failedShards = failedShards
            self.warnings = warnings
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties.Pagination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var count: Cloudflare.Items
        public var cursor: Cloudflare.Cursor
        public var hasMore: Cloudflare.Properties2
        public var page: Cloudflare.Items
        public var perPage: Cloudflare.Items
        public var totalCount: Cloudflare.Cursor
        public var totalCountIsExact: Cloudflare.Properties2

        public init(
            count: Cloudflare.Items,
            cursor: Cloudflare.Cursor,
            hasMore: Cloudflare.Properties2,
            page: Cloudflare.Items,
            perPage: Cloudflare.Items,
            totalCount: Cloudflare.Cursor,
            totalCountIsExact: Cloudflare.Properties2
        ) {
            self.count = count
            self.cursor = cursor
            self.hasMore = hasMore
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
            self.totalCountIsExact = totalCountIsExact
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Completeness: Hashable, Sendable, JSON.Coded {
        public var properties: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties.Completeness.Properties
        public var type: String

        public init(properties: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties.Completeness.Properties, type: String) {
            self.properties = properties
            self.type = type
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Indicators: Hashable, Sendable, JSON.Coded {
        public var items: Cloudflare.Indicators2
        public var type: String

        public init(items: Cloudflare.Indicators2, type: String) {
            self.items = items
            self.type = type
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var properties: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties.Pagination.Properties
        public var type: String

        public init(properties: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties.Pagination.Properties, type: String) {
            self.properties = properties
            self.type = type
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var completeness: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties.Completeness
        public var indicators: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties.Indicators
        public var pagination: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties.Pagination

        @inline(never)
        public init(
            completeness: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties.Completeness,
            indicators: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties.Indicators,
            pagination: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get.Properties.Pagination
        ) {
            self.completeness = completeness
            self.indicators = indicators
            self.pagination = pagination
        }
    }
}
