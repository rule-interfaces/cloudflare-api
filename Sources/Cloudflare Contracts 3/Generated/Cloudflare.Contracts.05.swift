public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_11
public import Cloudflare_Types_2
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

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Indicators: Indicators.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                tagUuid: String,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetDatasetTagIndicatorsListReply
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/cloudforce-one/events/tags/categories/{}")
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/tags"
        \.tagUuid
        "indicators"
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators.Request.ListQuery.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("datasetIds")
        public var datasetIds: [String]?
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("indicatorType")
        public var indicatorType: String?
        @Named("relatedEvent")
        public var relatedEvent: [String]?
        public var search: [CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators.Request.ListQuery.Search]?

        public init(
            datasetIds: [String]? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            indicatorType: String? = nil,
            relatedEvent: [String]? = nil,
            search: [CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators.Request.ListQuery.Search]? = nil
        ) {
            self.datasetIds = datasetIds
            self.page = page
            self.pageSize = pageSize
            self.indicatorType = indicatorType
            self.relatedEvent = relatedEvent
            self.search = search
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators.Request.ListQuery.Search.Field {
    public var description: String { rawValue }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators.Request.ListQuery.Search.Op {
    public var description: String { rawValue }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators.Request.ListQuery.Search.Value {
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

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators.Request.ListQuery.Search {
    public enum Field: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case value
        case indicatorType
        case uuid
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators.Request.ListQuery.Search {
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

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators.Request.ListQuery.Search {
    public indirect enum Value: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct Search: Hashable, Sendable, Form.Coded {
        public var field: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators.Request.ListQuery.Search.Field
        public var op: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators.Request.ListQuery.Search.Op
        public var value: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators.Request.ListQuery.Search.Value

        public init(
            field: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators.Request.ListQuery.Search.Field,
            op: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators.Request.ListQuery.Search.Op,
            value: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators.Request.ListQuery.Search.Value
        ) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Relationships: Relationships.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                tagUuid: String,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Reply.Get
            func create(
                accountId: String,
                tagUuid: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigPatchGatewayLogReply
            func update(
                accountId: String,
                tagUuid: String,
                relUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.UpdateQuery,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigPatchGatewayLogReply
            func delete(
                accountId: String,
                tagUuid: String,
                relUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.DeleteQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.DeleteIndicatorRelationshipDeleteReply
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/cloudforce-one/events/tags/categories/{}")
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/tags"
        \.tagUuid
        "relationships"
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/tags"
        \.tagUuid
        "relationships"
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigPatchGatewayLogReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigPatchGatewayLogReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/tags"
        \.tagUuid
        "relationships"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.UpdateQuery.self)
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigPatchGatewayLogReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigPatchGatewayLogReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/tags"
        \.tagUuid
        "relationships"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.DeleteQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteIndicatorRelationshipDeleteReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteIndicatorRelationshipDeleteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var datasets: [String]?
        public var search: [CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.GetQuery.Search]?
        public var expand: [String]?
        public var cursor: String?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(
            datasets: [String]? = nil,
            search: [CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.GetQuery.Search]? = nil,
            expand: [String]? = nil,
            cursor: String? = nil,
            pageSize: Int64? = nil
        ) {
            self.datasets = datasets
            self.search = search
            self.expand = expand
            self.cursor = cursor
            self.pageSize = pageSize
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("datasetId")
        public var datasetId: String
        @Named("targetId")
        public var targetId: String
        @Named("targetType")
        public var targetType: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.Create.TargetType
        public var type: String
        public var confidence: Int64?
        public var metadata: JSON?

        public init(
            datasetId: String,
            targetId: String,
            targetType: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.Create.TargetType,
            type: String,
            confidence: Int64? = nil,
            metadata: JSON? = nil
        ) {
            self.datasetId = datasetId
            self.targetId = targetId
            self.targetType = targetType
            self.type = type
            self.confidence = confidence
            self.metadata = metadata
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("datasetId")
        public var datasetId: String

        public init(datasetId: String) {
            self.datasetId = datasetId
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var confidence: Int64?
        public var metadata: JSON?
        public var type: String?

        public init(confidence: Int64? = nil, metadata: JSON? = nil, type: String? = nil) {
            self.confidence = confidence
            self.metadata = metadata
            self.type = type
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("datasetId")
        public var datasetId: String

        public init(datasetId: String) {
            self.datasetId = datasetId
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Reply.Get.Result?
        public var success: Bool?

        public init(result: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Reply.Get.Result? = nil, success: Bool? = nil) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.GetQuery.Search.Op {
    public var description: String { rawValue }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.GetQuery.Search.Value.List {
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

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.GetQuery.Search.Value {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Double.fields, node) { return .number(value) }
                if let value = Cloudflare.read(Bool.fields, node) { return .flag(value) }
                if let value = Cloudflare.read(Form.Repeated(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.GetQuery.Search.Value.List.fields), node) {
                    return .list(value)
                }
                if let value = Cloudflare.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 4 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .flag(let value): try Bool.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.GetQuery.Search.Value.List.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.GetQuery.Search.Value {
    public indirect enum List: Hashable, Sendable, Form.Coded {
        case text(String)
        case number(Double)
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.GetQuery.Search {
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
        case exists
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.GetQuery.Search {
    public indirect enum Value: Hashable, Sendable, Form.Coded {
        case text(String)
        case number(Double)
        case flag(Bool)
        case list([CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.GetQuery.Search.Value.List])
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.GetQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct Search: Hashable, Sendable, Form.Coded {
        public var field: String
        public var op: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.GetQuery.Search.Op
        public var value: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.GetQuery.Search.Value?

        public init(
            field: String,
            op: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.GetQuery.Search.Op,
            value: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.GetQuery.Search.Value? = nil
        ) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var counts: JSON?
        public var cursor: String?
        public var entities: [JSON]?
        @Named("failedShardCount")
        public var failedShardCount: Double?
        @Named("hasMore")
        public var hasMore: Bool?
        @Named("hydrationErrors")
        public var hydrationErrors: JSON?
        @Named("partialResults")
        public var partialResults: Bool?
        public var relationships: [Cloudflare.CloudforceOneEventsRelationshipEdge]?

        public init(
            counts: JSON? = nil,
            cursor: String? = nil,
            entities: [JSON]? = nil,
            failedShardCount: Double? = nil,
            hasMore: Bool? = nil,
            hydrationErrors: JSON? = nil,
            partialResults: Bool? = nil,
            relationships: [Cloudflare.CloudforceOneEventsRelationshipEdge]? = nil
        ) {
            self.counts = counts
            self.cursor = cursor
            self.entities = entities
            self.failedShardCount = failedShardCount
            self.hasMore = hasMore
            self.hydrationErrors = hydrationErrors
            self.partialResults = partialResults
            self.relationships = relationships
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.Create.TargetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "event": .event
            case "indicator": .indicator
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .event: "event"
        case .indicator: "indicator"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.Create {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case event
        case indicator
        case other(String)
    }
}
