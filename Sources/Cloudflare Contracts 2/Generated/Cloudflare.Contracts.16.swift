public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_3
public import Cloudflare_Types_7
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts2.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Graph: Graph.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts2.Accounts.CloudforceOne.Events.Graph.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Graph.Reply.Get
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Graph: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Graph.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/graph"
        HTTP.Query.form(CloudflareContracts2.Accounts.CloudforceOne.Events.Graph.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts2.Accounts.CloudforceOne.Events.Graph.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts2.Accounts.CloudforceOne.Events.Graph.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Graph {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Graph.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var seeds: [String]?
        public var direction: String?
        public var hydration: String?
        public var limit: Int64?
        public var maxNodes: Int64?
        @Named("relationshipTypes")
        public var relationshipTypes: [String]?
        @Named("datasetIds")
        public var datasetIds: [String]?
        public var cursor: String?
        public var expand: [String]?

        public init(
            seeds: [String]? = nil,
            direction: String? = nil,
            hydration: String? = nil,
            limit: Int64? = nil,
            maxNodes: Int64? = nil,
            relationshipTypes: [String]? = nil,
            datasetIds: [String]? = nil,
            cursor: String? = nil,
            expand: [String]? = nil
        ) {
            self.seeds = seeds
            self.direction = direction
            self.hydration = hydration
            self.limit = limit
            self.maxNodes = maxNodes
            self.relationshipTypes = relationshipTypes
            self.datasetIds = datasetIds
            self.cursor = cursor
            self.expand = expand
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Graph {
    public enum Reply {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Graph.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [JSON]
        public var result: CloudflareContracts2.Accounts.CloudforceOne.Events.Graph.Reply.Get.Result
        public var success: Bool
        public var resultInfo: CloudflareContracts2.Accounts.CloudforceOne.Events.Graph.Reply.Get.ResultInfo?

        public init(
            errors: [JSON],
            messages: [JSON],
            result: CloudflareContracts2.Accounts.CloudforceOne.Events.Graph.Reply.Get.Result,
            success: Bool,
            resultInfo: CloudflareContracts2.Accounts.CloudforceOne.Events.Graph.Reply.Get.ResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Graph.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Edges: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("relationshipType")
        public var relationshipType: String
        public var source: String
        @Named("sourceId")
        public var sourceId: String
        @Named("sourceType")
        public var sourceType: String
        public var target: String
        @Named("targetId")
        public var targetId: String
        @Named("targetType")
        public var targetType: String

        public init(id: String, relationshipType: String, source: String, sourceId: String, sourceType: String, target: String, targetId: String, targetType: String) {
            self.id = id
            self.relationshipType = relationshipType
            self.source = source
            self.sourceId = sourceId
            self.sourceType = sourceType
            self.target = target
            self.targetId = targetId
            self.targetType = targetType
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Graph.Reply.Get {
    @Coded(keys: .snake)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var edges: [CloudflareContracts2.Accounts.CloudforceOne.Events.Graph.Reply.Get.Result.Edges]
        public var nodes: [JSON]
        public var node: JSON?

        public init(edges: [CloudflareContracts2.Accounts.CloudforceOne.Events.Graph.Reply.Get.Result.Edges], nodes: [JSON], node: JSON? = nil) {
            self.edges = edges
            self.nodes = nodes
            self.node = node
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Graph.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var edgeCount: Double
        public var queryTimeMs: Double
        public var totalCount: Int64
        public var cursor: String?
        public var depthReached: Double?
        public var hasMore: Bool?
        public var seeds: [String]?
        public var truncated: Bool?

        public init(
            count: Int64,
            edgeCount: Double,
            queryTimeMs: Double,
            totalCount: Int64,
            cursor: String? = nil,
            depthReached: Double? = nil,
            hasMore: Bool? = nil,
            seeds: [String]? = nil,
            truncated: Bool? = nil
        ) {
            self.count = count
            self.edgeCount = edgeCount
            self.queryTimeMs = queryTimeMs
            self.totalCount = totalCount
            self.cursor = cursor
            self.depthReached = depthReached
            self.hasMore = hasMore
            self.seeds = seeds
            self.truncated = truncated
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Graphql: Graphql.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.PostEventGraphQLReply
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Graphql: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Graphql.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/graphql"
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IndicatorTypes: IndicatorTypes.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, _ query: CloudflareContracts2.Accounts.CloudforceOne.Events.IndicatorTypes.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.GetAttackerListReply
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.IndicatorTypes: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.IndicatorTypes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/indicator-types"
        HTTP.Query.form(CloudflareContracts2.Accounts.CloudforceOne.Events.IndicatorTypes.Request.GetQuery.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.IndicatorTypes {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.IndicatorTypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("datasetIds")
        public var datasetIds: [String]?

        public init(datasetIds: [String]? = nil) {
            self.datasetIds = datasetIds
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LegacyIndicatorTypes: LegacyIndicatorTypes.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.GetAttackerListReply
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.LegacyIndicatorTypes: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.LegacyIndicatorTypes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/indicatorTypes"
    }
}
