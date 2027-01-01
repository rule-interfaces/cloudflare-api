public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Coder
import Coder_Macros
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

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Relationships: Relationships.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                datasetId: String,
                indicatorId: String,
                _ query: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Reply.Get
            func create(
                accountId: String,
                datasetId: String,
                indicatorId: String,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigPatchGatewayLogReply
            func update(
                accountId: String,
                datasetId: String,
                indicatorId: String,
                relUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigPatchGatewayLogReply
            func delete(
                accountId: String,
                datasetId: String,
                indicatorId: String,
                relUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> Cloudflare.DeleteIndicatorRelationshipDeleteReply
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        "indicators"
        \.indicatorId
        "relationships"
        HTTP.Query.form(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        "indicators"
        \.indicatorId
        "relationships"
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigPatchGatewayLogReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigPatchGatewayLogReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        "indicators"
        \.indicatorId
        "relationships"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigPatchGatewayLogReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigPatchGatewayLogReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        "indicators"
        \.indicatorId
        "relationships"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteIndicatorRelationshipDeleteReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteIndicatorRelationshipDeleteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var search: [CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.GetQuery.Search]?
        public var expand: [String]?
        public var cursor: String?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(
            search: [CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.GetQuery.Search]? = nil,
            expand: [String]? = nil,
            cursor: String? = nil,
            pageSize: Int64? = nil
        ) {
            self.search = search
            self.expand = expand
            self.cursor = cursor
            self.pageSize = pageSize
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("targetId")
        public var targetId: String
        @Named("targetType")
        public var targetType: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.Create.TargetType
        public var type: String
        public var confidence: Int64?
        public var metadata: JSON?

        public init(
            targetId: String,
            targetType: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.Create.TargetType,
            type: String,
            confidence: Int64? = nil,
            metadata: JSON? = nil
        ) {
            self.targetId = targetId
            self.targetType = targetType
            self.type = type
            self.confidence = confidence
            self.metadata = metadata
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request {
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

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships {
    public enum Reply {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Reply.Get.Result?
        public var success: Bool?

        public init(result: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Reply.Get.Result? = nil, success: Bool? = nil) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.GetQuery.Search.Op {
    public var description: String { rawValue }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.GetQuery.Search.Value.List {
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

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.GetQuery.Search.Value {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Double.fields, node) { return .number(value) }
                if let value = Cloudflare.read(Bool.fields, node) { return .flag(value) }
                if let value = Cloudflare.read(Form.Repeated(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.GetQuery.Search.Value.List.fields), node) {
                    return .list(value)
                }
                if let value = Cloudflare.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 4 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .flag(let value): try Bool.fields.serialize(value, into: &node)

                case .list(let value):
                    try Form.Repeated(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.GetQuery.Search.Value.List.fields).serialize(value, into: &node)

                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.GetQuery.Search.Value {
    public indirect enum List: Hashable, Sendable, Form.Coded {
        case text(String)
        case number(Double)
        case other(String)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.GetQuery.Search {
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

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.GetQuery.Search {
    public indirect enum Value: Hashable, Sendable, Form.Coded {
        case text(String)
        case number(Double)
        case flag(Bool)
        case list([CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.GetQuery.Search.Value.List])
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.GetQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct Search: Hashable, Sendable, Form.Coded {
        public var field: String
        public var op: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.GetQuery.Search.Op
        public var value: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.GetQuery.Search.Value?

        public init(
            field: String,
            op: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.GetQuery.Search.Op,
            value: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.GetQuery.Search.Value? = nil
        ) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var counts: JSON?
        public var cursor: String?
        public var entities: [JSON]?
        @Named("hasMore")
        public var hasMore: Bool?
        @Named("hydrationErrors")
        public var hydrationErrors: JSON?
        public var relationships: [Cloudflare.CloudforceOneEventsRelationshipEdge]?

        public init(
            counts: JSON? = nil,
            cursor: String? = nil,
            entities: [JSON]? = nil,
            hasMore: Bool? = nil,
            hydrationErrors: JSON? = nil,
            relationships: [Cloudflare.CloudforceOneEventsRelationshipEdge]? = nil
        ) {
            self.counts = counts
            self.cursor = cursor
            self.entities = entities
            self.hasMore = hasMore
            self.hydrationErrors = hydrationErrors
            self.relationships = relationships
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.Create.TargetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "event": .event
            case "tag": .tag
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .event: "event"
        case .tag: "tag"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.Create {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case event
        case tag
        case other(String)
    }
}
