public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_8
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

extension CloudflareContracts12.Accounts.AiSearch.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Instances: Instances.Interface, Sendable {
        public protocol Interface {
            var chat: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Chat { get }
            var items: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items { get }
            var jobs: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs { get }
            var stats: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Stats { get }
            func list(
                accountId: String,
                namespace: String,
                _ query: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchListInstancesReply
            func create(
                accountId: String,
                namespace: String,
                _ request: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateInstanceReply
            func get(accountId: String, namespace: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateInstanceReply
            func replace(
                accountId: String,
                namespace: String,
                id: String,
                _ request: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateInstanceReply
            func update(
                accountId: String,
                namespace: String,
                id: String,
                _ request: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchMoveInstanceReply
            func delete(accountId: String, namespace: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateInstanceReply
            func purgeCache(accountId: String, namespace: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigDeleteGatewayLogsReply
            func search(
                accountId: String,
                namespace: String,
                id: String,
                _ request: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Search
            ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchInstanceSearchReply
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances: HTTP.Interface {}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        HTTP.Query.form(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchListInstancesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchListInstancesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        HTTP.Body.json(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchCreateInstanceReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchCreateInstanceReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchCreateInstanceReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchCreateInstanceReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        \.id
        HTTP.Body.json(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchCreateInstanceReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchCreateInstanceReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        \.id
        HTTP.Body.json(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchMoveInstanceReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchMoveInstanceReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchCreateInstanceReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchCreateInstanceReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.PurgeCache: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        \.id
        "purge_cache"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigDeleteGatewayLogsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigDeleteGatewayLogsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Search: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        \.id
        "search"
        HTTP.Body.json(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Search.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchInstanceSearchReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchInstanceSearchReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances {
    public enum Request {}
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Absent(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.ListQuery.OrderBy.createdAt)
        public let orderBy: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.ListQuery.OrderBy
        public var page: Int64?
        public var perPage: Int64?
        public var search: String?
        public var hostname: String?
        public var orderByDirection: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.ListQuery.OrderByDirection?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            search: String? = nil,
            hostname: String? = nil,
            orderByDirection: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.ListQuery.OrderByDirection? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.search = search
            self.hostname = hostname
            self.orderByDirection = orderByDirection
            self.orderBy = .createdAt
        }

        private init(
            orderBy: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.ListQuery.OrderBy,
            page: Int64?,
            perPage: Int64?,
            search: String?,
            hostname: String?,
            orderByDirection: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.ListQuery.OrderByDirection?
        ) {
            self.orderBy = orderBy
            self.page = page
            self.perPage = perPage
            self.search = search
            self.hostname = hostname
            self.orderByDirection = orderByDirection
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var aiGatewayId: String?
        public var aiSearchModel: String?
        public var cache: Bool?
        public var cacheThreshold: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create.CacheThreshold?
        public var cacheTtl: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create.CacheTtl?
        public var chunk: Bool?
        public var chunkOverlap: Int64?
        public var chunkSize: Int64?
        public var customMetadata: [Cloudflare.CustomMetadata]?
        public var embeddingModel: String?
        public var fusionMethod: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create.FusionMethod?
        public var hybridSearchEnabled: Bool?
        public var indexMethod: Cloudflare.IndexMethod?
        public var indexingOptions: Cloudflare.IndexingOptions?
        public var maxNumResults: Int64?
        public var metadata: Cloudflare.Metadata3?
        public var publicEndpointParams: Cloudflare.PublicEndpointParams?
        public var reranking: Bool?
        public var rerankingModel: String?
        public var retrievalOptions: Cloudflare.RetrievalOptions?
        public var rewriteModel: String?
        public var rewriteQuery: Bool?
        public var scoreThreshold: Double?
        public var searchForAgents: Cloudflare.SearchForAgents?
        public var source: String?
        public var sourceParams: Cloudflare.SourceParams?
        public var syncInterval: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create.SyncInterval?
        public var tokenId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var type: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create.TypeValue?

        @inline(never)
        public init(
            id: String,
            aiGatewayId: String? = nil,
            aiSearchModel: String? = nil,
            cache: Bool? = nil,
            cacheThreshold: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create.CacheThreshold? = nil,
            cacheTtl: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create.CacheTtl? = nil,
            chunk: Bool? = nil,
            chunkOverlap: Int64? = nil,
            chunkSize: Int64? = nil,
            customMetadata: [Cloudflare.CustomMetadata]? = nil,
            embeddingModel: String? = nil,
            fusionMethod: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create.FusionMethod? = nil,
            hybridSearchEnabled: Bool? = nil,
            indexMethod: Cloudflare.IndexMethod? = nil,
            indexingOptions: Cloudflare.IndexingOptions? = nil,
            maxNumResults: Int64? = nil,
            metadata: Cloudflare.Metadata3? = nil,
            publicEndpointParams: Cloudflare.PublicEndpointParams? = nil,
            reranking: Bool? = nil,
            rerankingModel: String? = nil,
            retrievalOptions: Cloudflare.RetrievalOptions? = nil,
            rewriteModel: String? = nil,
            rewriteQuery: Bool? = nil,
            scoreThreshold: Double? = nil,
            searchForAgents: Cloudflare.SearchForAgents? = nil,
            source: String? = nil,
            sourceParams: Cloudflare.SourceParams? = nil,
            syncInterval: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create.SyncInterval? = nil,
            tokenId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            type: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create.TypeValue? = nil
        ) {
            self.id = id
            self.aiGatewayId = aiGatewayId
            self.aiSearchModel = aiSearchModel
            self.cache = cache
            self.cacheThreshold = cacheThreshold
            self.cacheTtl = cacheTtl
            self.chunk = chunk
            self.chunkOverlap = chunkOverlap
            self.chunkSize = chunkSize
            self.customMetadata = customMetadata
            self.embeddingModel = embeddingModel
            self.fusionMethod = fusionMethod
            self.hybridSearchEnabled = hybridSearchEnabled
            self.indexMethod = indexMethod
            self.indexingOptions = indexingOptions
            self.maxNumResults = maxNumResults
            self.metadata = metadata
            self.publicEndpointParams = publicEndpointParams
            self.reranking = reranking
            self.rerankingModel = rerankingModel
            self.retrievalOptions = retrievalOptions
            self.rewriteModel = rewriteModel
            self.rewriteQuery = rewriteQuery
            self.scoreThreshold = scoreThreshold
            self.searchForAgents = searchForAgents
            self.source = source
            self.sourceParams = sourceParams
            self.syncInterval = syncInterval
            self.tokenId = tokenId
            self.type = type
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var aiGatewayId: String?
        public var aiSearchModel: String?
        public var cache: Bool?
        public var cacheThreshold: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Replace.CacheThreshold?
        public var cacheTtl: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Replace.CacheTtl?
        public var chunk: Bool?
        public var chunkOverlap: Int64?
        public var chunkSize: Int64?
        public var customMetadata: [Cloudflare.CustomMetadata]?
        public var embeddingModel: String?
        public var fusionMethod: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Replace.FusionMethod?
        public var indexMethod: Cloudflare.IndexMethod?
        public var indexingOptions: Cloudflare.IndexingOptions?
        public var maxNumResults: Int64?
        public var metadata: Cloudflare.Metadata3?
        public var paused: Bool?
        public var publicEndpointParams: Cloudflare.PublicEndpointParams?
        public var reranking: Bool?
        public var rerankingModel: String?
        public var retrievalOptions: Cloudflare.RetrievalOptions?
        public var rewriteModel: String?
        public var rewriteQuery: Bool?
        public var scoreThreshold: Double?
        public var searchForAgents: Cloudflare.SearchForAgents?
        public var source: String?
        public var sourceParams: Cloudflare.SourceParams2?
        public var summarization: Bool?
        public var summarizationModel: String?
        public var syncInterval: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Replace.SyncInterval?
        public var systemPromptAiSearch: String?
        public var systemPromptIndexSummarization: String?
        public var systemPromptRewriteQuery: String?
        public var tokenId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        @inline(never)
        public init(
            aiGatewayId: String? = nil,
            aiSearchModel: String? = nil,
            cache: Bool? = nil,
            cacheThreshold: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Replace.CacheThreshold? = nil,
            cacheTtl: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Replace.CacheTtl? = nil,
            chunk: Bool? = nil,
            chunkOverlap: Int64? = nil,
            chunkSize: Int64? = nil,
            customMetadata: [Cloudflare.CustomMetadata]? = nil,
            embeddingModel: String? = nil,
            fusionMethod: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Replace.FusionMethod? = nil,
            indexMethod: Cloudflare.IndexMethod? = nil,
            indexingOptions: Cloudflare.IndexingOptions? = nil,
            maxNumResults: Int64? = nil,
            metadata: Cloudflare.Metadata3? = nil,
            paused: Bool? = nil,
            publicEndpointParams: Cloudflare.PublicEndpointParams? = nil,
            reranking: Bool? = nil,
            rerankingModel: String? = nil,
            retrievalOptions: Cloudflare.RetrievalOptions? = nil,
            rewriteModel: String? = nil,
            rewriteQuery: Bool? = nil,
            scoreThreshold: Double? = nil,
            searchForAgents: Cloudflare.SearchForAgents? = nil,
            source: String? = nil,
            sourceParams: Cloudflare.SourceParams2? = nil,
            summarization: Bool? = nil,
            summarizationModel: String? = nil,
            syncInterval: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Replace.SyncInterval? = nil,
            systemPromptAiSearch: String? = nil,
            systemPromptIndexSummarization: String? = nil,
            systemPromptRewriteQuery: String? = nil,
            tokenId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.aiGatewayId = aiGatewayId
            self.aiSearchModel = aiSearchModel
            self.cache = cache
            self.cacheThreshold = cacheThreshold
            self.cacheTtl = cacheTtl
            self.chunk = chunk
            self.chunkOverlap = chunkOverlap
            self.chunkSize = chunkSize
            self.customMetadata = customMetadata
            self.embeddingModel = embeddingModel
            self.fusionMethod = fusionMethod
            self.indexMethod = indexMethod
            self.indexingOptions = indexingOptions
            self.maxNumResults = maxNumResults
            self.metadata = metadata
            self.paused = paused
            self.publicEndpointParams = publicEndpointParams
            self.reranking = reranking
            self.rerankingModel = rerankingModel
            self.retrievalOptions = retrievalOptions
            self.rewriteModel = rewriteModel
            self.rewriteQuery = rewriteQuery
            self.scoreThreshold = scoreThreshold
            self.searchForAgents = searchForAgents
            self.source = source
            self.sourceParams = sourceParams
            self.summarization = summarization
            self.summarizationModel = summarizationModel
            self.syncInterval = syncInterval
            self.systemPromptAiSearch = systemPromptAiSearch
            self.systemPromptIndexSummarization = systemPromptIndexSummarization
            self.systemPromptRewriteQuery = systemPromptRewriteQuery
            self.tokenId = tokenId
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var newNamespace: String

        public init(newNamespace: String) {
            self.newNamespace = newNamespace
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var aiSearchOptions: Cloudflare.AiSearchOptions?
        public var messages: [Cloudflare.Messages]?
        public var query: String?

        public init(aiSearchOptions: Cloudflare.AiSearchOptions? = nil, messages: [Cloudflare.Messages]? = nil, query: String? = nil) {
            self.aiSearchOptions = aiSearchOptions
            self.messages = messages
            self.query = query
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.ListQuery.OrderByDirection {
    public var description: String { rawValue }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.ListQuery {
    public enum OrderByDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create.CacheThreshold {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "super_strict_match": .superStrictMatch
            case "close_enough": .closeEnough
            case "flexible_friend": .flexibleFriend
            case "anything_goes": .anythingGoes
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .superStrictMatch: "super_strict_match"
        case .closeEnough: "close_enough"
        case .flexibleFriend: "flexible_friend"
        case .anythingGoes: "anything_goes"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create.CacheTtl {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer2(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer3(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer4(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer5(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer6(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer7(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer8(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer9(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .integer10(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .integer2(let value): try Int64.coder.json(value)
                case .integer3(let value): try Int64.coder.json(value)
                case .integer4(let value): try Int64.coder.json(value)
                case .integer5(let value): try Int64.coder.json(value)
                case .integer6(let value): try Int64.coder.json(value)
                case .integer7(let value): try Int64.coder.json(value)
                case .integer8(let value): try Int64.coder.json(value)
                case .integer9(let value): try Int64.coder.json(value)
                case .integer10(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create.FusionMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "max": .max
            case "rrf": .rrf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .max: "max"
        case .rrf: "rrf"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create.SyncInterval {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer2(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer3(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer4(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer5(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer6(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer7(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .integer8(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .integer2(let value): try Int64.coder.json(value)
                case .integer3(let value): try Int64.coder.json(value)
                case .integer4(let value): try Int64.coder.json(value)
                case .integer5(let value): try Int64.coder.json(value)
                case .integer6(let value): try Int64.coder.json(value)
                case .integer7(let value): try Int64.coder.json(value)
                case .integer8(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "r2": .r2
            case "web-crawler": .webCrawler
            case "d1": .d1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .r2: "r2"
        case .webCrawler: "web-crawler"
        case .d1: "d1"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create {
    public enum CacheThreshold: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case superStrictMatch
        case closeEnough
        case flexibleFriend
        case anythingGoes
        case other(String)
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create {
    public enum CacheTtl: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case integer2(Int64)
        indirect case integer3(Int64)
        indirect case integer4(Int64)
        indirect case integer5(Int64)
        indirect case integer6(Int64)
        indirect case integer7(Int64)
        indirect case integer8(Int64)
        indirect case integer9(Int64)
        indirect case integer10(Int64)
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create {
    public enum FusionMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case max
        case rrf
        case other(String)
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create {
    public enum SyncInterval: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case integer2(Int64)
        indirect case integer3(Int64)
        indirect case integer4(Int64)
        indirect case integer5(Int64)
        indirect case integer6(Int64)
        indirect case integer7(Int64)
        indirect case integer8(Int64)
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case r2
        case webCrawler
        case d1
        case other(String)
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Replace.CacheThreshold {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "super_strict_match": .superStrictMatch
            case "close_enough": .closeEnough
            case "flexible_friend": .flexibleFriend
            case "anything_goes": .anythingGoes
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .superStrictMatch: "super_strict_match"
        case .closeEnough: "close_enough"
        case .flexibleFriend: "flexible_friend"
        case .anythingGoes: "anything_goes"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Replace.CacheTtl {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer2(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer3(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer4(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer5(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer6(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer7(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer8(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer9(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .integer10(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .integer2(let value): try Int64.coder.json(value)
                case .integer3(let value): try Int64.coder.json(value)
                case .integer4(let value): try Int64.coder.json(value)
                case .integer5(let value): try Int64.coder.json(value)
                case .integer6(let value): try Int64.coder.json(value)
                case .integer7(let value): try Int64.coder.json(value)
                case .integer8(let value): try Int64.coder.json(value)
                case .integer9(let value): try Int64.coder.json(value)
                case .integer10(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Replace.FusionMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "max": .max
            case "rrf": .rrf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .max: "max"
        case .rrf: "rrf"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Replace.SyncInterval {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer2(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer3(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer4(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer5(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer6(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer7(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .integer8(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .integer2(let value): try Int64.coder.json(value)
                case .integer3(let value): try Int64.coder.json(value)
                case .integer4(let value): try Int64.coder.json(value)
                case .integer5(let value): try Int64.coder.json(value)
                case .integer6(let value): try Int64.coder.json(value)
                case .integer7(let value): try Int64.coder.json(value)
                case .integer8(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Replace {
    public enum CacheThreshold: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case superStrictMatch
        case closeEnough
        case flexibleFriend
        case anythingGoes
        case other(String)
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Replace {
    public enum CacheTtl: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case integer2(Int64)
        indirect case integer3(Int64)
        indirect case integer4(Int64)
        indirect case integer5(Int64)
        indirect case integer6(Int64)
        indirect case integer7(Int64)
        indirect case integer8(Int64)
        indirect case integer9(Int64)
        indirect case integer10(Int64)
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Replace {
    public enum FusionMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case max
        case rrf
        case other(String)
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Replace {
    public enum SyncInterval: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case integer2(Int64)
        indirect case integer3(Int64)
        indirect case integer4(Int64)
        indirect case integer5(Int64)
        indirect case integer6(Int64)
        indirect case integer7(Int64)
        indirect case integer8(Int64)
        case other(JSON)
    }
}
