public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiSearchCreateInstanceReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.AiSearchCreateInstanceReply.Result
        public var success: Bool

        @inline(never)
        public init(result: Cloudflare.AiSearchCreateInstanceReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.AiSearchCreateInstanceReply.Result.CacheThreshold {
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

extension Cloudflare.AiSearchCreateInstanceReply.Result.CacheTtl {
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

extension Cloudflare.AiSearchCreateInstanceReply.Result.FusionMethod {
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

extension Cloudflare.AiSearchCreateInstanceReply.Result.SourceParams.WebCrawler.DiscoverOptions.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "sitemaps": .sitemaps
            case "links": .links
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .sitemaps: "sitemaps"
        case .links: "links"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AiSearchCreateInstanceReply.Result.SourceParams.WebCrawler.DiscoverOptions {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case sitemaps
        case links
        case other(String)
    }
}

extension Cloudflare.AiSearchCreateInstanceReply.Result.SourceParams.WebCrawler.ParseType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sitemap": .sitemap
            case "discover": .discover
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sitemap: "sitemap"
        case .discover: "discover"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AiSearchCreateInstanceReply.Result.SourceParams.WebCrawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscoverOptions: Hashable, Sendable, JSON.Coded {
        public var depth: Double?
        public var includeExternalLinks: Bool?
        public var includeSubdomains: Bool?
        public var limit: Int64?
        public var maxAge: Double?
        public var source: Cloudflare.AiSearchCreateInstanceReply.Result.SourceParams.WebCrawler.DiscoverOptions.Source?

        public init(
            depth: Double? = nil,
            includeExternalLinks: Bool? = nil,
            includeSubdomains: Bool? = nil,
            limit: Int64? = nil,
            maxAge: Double? = nil,
            source: Cloudflare.AiSearchCreateInstanceReply.Result.SourceParams.WebCrawler.DiscoverOptions.Source? = nil
        ) {
            self.depth = depth
            self.includeExternalLinks = includeExternalLinks
            self.includeSubdomains = includeSubdomains
            self.limit = limit
            self.maxAge = maxAge
            self.source = source
        }
    }
}

extension Cloudflare.AiSearchCreateInstanceReply.Result.SourceParams.WebCrawler {
    public enum ParseType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sitemap
        case discover
        case other(String)
    }
}

extension Cloudflare.AiSearchCreateInstanceReply.Result.SourceParams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebCrawler: Hashable, Sendable, JSON.Coded {
        public var discoverOptions: Cloudflare.AiSearchCreateInstanceReply.Result.SourceParams.WebCrawler.DiscoverOptions?
        public var parseOptions: Cloudflare.ParseOptions?
        public var parseType: Cloudflare.AiSearchCreateInstanceReply.Result.SourceParams.WebCrawler.ParseType?

        public init(
            discoverOptions: Cloudflare.AiSearchCreateInstanceReply.Result.SourceParams.WebCrawler.DiscoverOptions? = nil,
            parseOptions: Cloudflare.ParseOptions? = nil,
            parseType: Cloudflare.AiSearchCreateInstanceReply.Result.SourceParams.WebCrawler.ParseType? = nil
        ) {
            self.discoverOptions = discoverOptions
            self.parseOptions = parseOptions
            self.parseType = parseType
        }
    }
}

extension Cloudflare.AiSearchCreateInstanceReply.Result.SyncInterval {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .number(try Double.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .number2(try Double.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .number3(try Double.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .number4(try Double.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .number5(try Double.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .number6(try Double.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .number7(try Double.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number8(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .number2(let value): try Double.coder.json(value)
                case .number3(let value): try Double.coder.json(value)
                case .number4(let value): try Double.coder.json(value)
                case .number5(let value): try Double.coder.json(value)
                case .number6(let value): try Double.coder.json(value)
                case .number7(let value): try Double.coder.json(value)
                case .number8(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AiSearchCreateInstanceReply.Result.TypeValue {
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

extension Cloudflare.AiSearchCreateInstanceReply.Result {
    public enum CacheThreshold: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case superStrictMatch
        case closeEnough
        case flexibleFriend
        case anythingGoes
        case other(String)
    }
}

extension Cloudflare.AiSearchCreateInstanceReply.Result {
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

extension Cloudflare.AiSearchCreateInstanceReply.Result {
    public enum FusionMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case max
        case rrf
        case other(String)
    }
}

extension Cloudflare.AiSearchCreateInstanceReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchForAgents: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var zoneId: String
        public var zoneName: String
        @Rest
        public var additional: [String: JSON]

        public init(hostname: String, zoneId: String, zoneName: String, additional: [String: JSON] = [:]) {
            self.hostname = hostname
            self.zoneId = zoneId
            self.zoneName = zoneName
            self.additional = additional
        }
    }
}

extension Cloudflare.AiSearchCreateInstanceReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceParams: Hashable, Sendable, JSON.Coded {
        public var d1: Cloudflare.D1?
        public var excludeItems: [String]?
        public var includeItems: [String]?
        public var prefix: String?
        public var r2Jurisdiction: String?
        public var webCrawler: Cloudflare.AiSearchCreateInstanceReply.Result.SourceParams.WebCrawler?

        public init(
            d1: Cloudflare.D1? = nil,
            excludeItems: [String]? = nil,
            includeItems: [String]? = nil,
            prefix: String? = nil,
            r2Jurisdiction: String? = nil,
            webCrawler: Cloudflare.AiSearchCreateInstanceReply.Result.SourceParams.WebCrawler? = nil
        ) {
            self.d1 = d1
            self.excludeItems = excludeItems
            self.includeItems = includeItems
            self.prefix = prefix
            self.r2Jurisdiction = r2Jurisdiction
            self.webCrawler = webCrawler
        }
    }
}

extension Cloudflare.AiSearchCreateInstanceReply.Result {
    public enum SyncInterval: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case number2(Double)
        indirect case number3(Double)
        indirect case number4(Double)
        indirect case number5(Double)
        indirect case number6(Double)
        indirect case number7(Double)
        indirect case number8(Double)
        case other(JSON)
    }
}

extension Cloudflare.AiSearchCreateInstanceReply.Result {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case r2
        case webCrawler
        case d1
        case other(String)
    }
}

extension Cloudflare.AiSearchCreateInstanceReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var aiGatewayId: String?
        public var aiSearchModel: String?
        public var cache: Bool?
        public var cacheThreshold: Cloudflare.AiSearchCreateInstanceReply.Result.CacheThreshold?
        public var cacheTtl: Cloudflare.AiSearchCreateInstanceReply.Result.CacheTtl?
        public var chunkOverlap: Int64?
        public var chunkSize: Int64?
        public var createdBy: String?
        public var customMetadata: [Cloudflare.CustomMetadata]?
        public var embeddingModel: String?
        public var enable: Bool?
        public var engineVersion: Double?
        public var fusionMethod: Cloudflare.AiSearchCreateInstanceReply.Result.FusionMethod?
        public var hybridSearchEnabled: Bool?
        public var indexMethod: Cloudflare.IndexMethod?
        public var indexingOptions: Cloudflare.IndexingOptions?
        public var lastActivity: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var maxNumResults: Int64?
        public var metadata: Cloudflare.Metadata3?
        public var modifiedBy: String?
        public var namespace: String?
        public var paused: Bool?
        public var publicEndpointId: String?
        public var publicEndpointParams: Cloudflare.PublicEndpointParams?
        public var reranking: Bool?
        public var rerankingModel: String?
        public var retrievalOptions: Cloudflare.RetrievalOptions?
        public var rewriteModel: String?
        public var rewriteQuery: Bool?
        public var scoreThreshold: Double?
        public var searchForAgents: Cloudflare.AiSearchCreateInstanceReply.Result.SearchForAgents?
        public var source: String?
        public var sourceParams: Cloudflare.AiSearchCreateInstanceReply.Result.SourceParams?
        public var status: String?
        public var syncInterval: Cloudflare.AiSearchCreateInstanceReply.Result.SyncInterval?
        public var tokenId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var type: Cloudflare.AiSearchCreateInstanceReply.Result.TypeValue?

        @inline(never)
        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            aiGatewayId: String? = nil,
            aiSearchModel: String? = nil,
            cache: Bool? = nil,
            cacheThreshold: Cloudflare.AiSearchCreateInstanceReply.Result.CacheThreshold? = nil,
            cacheTtl: Cloudflare.AiSearchCreateInstanceReply.Result.CacheTtl? = nil,
            chunkOverlap: Int64? = nil,
            chunkSize: Int64? = nil,
            createdBy: String? = nil,
            customMetadata: [Cloudflare.CustomMetadata]? = nil,
            embeddingModel: String? = nil,
            enable: Bool? = nil,
            engineVersion: Double? = nil,
            fusionMethod: Cloudflare.AiSearchCreateInstanceReply.Result.FusionMethod? = nil,
            hybridSearchEnabled: Bool? = nil,
            indexMethod: Cloudflare.IndexMethod? = nil,
            indexingOptions: Cloudflare.IndexingOptions? = nil,
            lastActivity: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            maxNumResults: Int64? = nil,
            metadata: Cloudflare.Metadata3? = nil,
            modifiedBy: String? = nil,
            namespace: String? = nil,
            paused: Bool? = nil,
            publicEndpointId: String? = nil,
            publicEndpointParams: Cloudflare.PublicEndpointParams? = nil,
            reranking: Bool? = nil,
            rerankingModel: String? = nil,
            retrievalOptions: Cloudflare.RetrievalOptions? = nil,
            rewriteModel: String? = nil,
            rewriteQuery: Bool? = nil,
            scoreThreshold: Double? = nil,
            searchForAgents: Cloudflare.AiSearchCreateInstanceReply.Result.SearchForAgents? = nil,
            source: String? = nil,
            sourceParams: Cloudflare.AiSearchCreateInstanceReply.Result.SourceParams? = nil,
            status: String? = nil,
            syncInterval: Cloudflare.AiSearchCreateInstanceReply.Result.SyncInterval? = nil,
            tokenId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            type: Cloudflare.AiSearchCreateInstanceReply.Result.TypeValue? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.modifiedAt = modifiedAt
            self.aiGatewayId = aiGatewayId
            self.aiSearchModel = aiSearchModel
            self.cache = cache
            self.cacheThreshold = cacheThreshold
            self.cacheTtl = cacheTtl
            self.chunkOverlap = chunkOverlap
            self.chunkSize = chunkSize
            self.createdBy = createdBy
            self.customMetadata = customMetadata
            self.embeddingModel = embeddingModel
            self.enable = enable
            self.engineVersion = engineVersion
            self.fusionMethod = fusionMethod
            self.hybridSearchEnabled = hybridSearchEnabled
            self.indexMethod = indexMethod
            self.indexingOptions = indexingOptions
            self.lastActivity = lastActivity
            self.maxNumResults = maxNumResults
            self.metadata = metadata
            self.modifiedBy = modifiedBy
            self.namespace = namespace
            self.paused = paused
            self.publicEndpointId = publicEndpointId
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
            self.status = status
            self.syncInterval = syncInterval
            self.tokenId = tokenId
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiSearchInstanceSearchReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.AiSearchInstanceSearchReply.Result
        public var success: Bool

        public init(result: Cloudflare.AiSearchInstanceSearchReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.AiSearchInstanceSearchReply.Result.QueryKind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "image": .image
            case "multimodal": .multimodal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .image: "image"
        case .multimodal: "multimodal"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AiSearchInstanceSearchReply.Result {
    public enum QueryKind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case multimodal
        case other(String)
    }
}

extension Cloudflare.AiSearchInstanceSearchReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var chunks: [Cloudflare.Chunks]
        public var queryKind: Cloudflare.AiSearchInstanceSearchReply.Result.QueryKind
        public var searchQuery: String?

        public init(chunks: [Cloudflare.Chunks], queryKind: Cloudflare.AiSearchInstanceSearchReply.Result.QueryKind, searchQuery: String? = nil) {
            self.chunks = chunks
            self.queryKind = queryKind
            self.searchQuery = searchQuery
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiSearchCreateNamespaceReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result21
        public let success: Cloudflare.AiSearchCreateNamespaceReply.Success

        public init(result: Cloudflare.Result21) {
            self.result = result
            self.success = .`true`
        }

        private init(result: Cloudflare.Result21, success: Cloudflare.AiSearchCreateNamespaceReply.Success) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.AiSearchCreateNamespaceReply.Success {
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

extension Cloudflare.AiSearchCreateNamespaceReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiModelCatalogCatalogModelDetail: Hashable, Sendable, JSON.Coded {
        public var codeSnippets: [Cloudflare.AiModelCatalogCodeSnippet]
        public var createdAt: String
        public var description: String
        public var examples: [Cloudflare.AiModelCatalogExample]
        public var metadata: JSON
        public var modality: String
        public var modelId: String
        public var name: String
        public var pinned: Bool
        public var pricing: JSON
        public var schema: Cloudflare.AiModelCatalogCatalogModelDetail.Schema
        public var supportsAsync: Bool
        public var tags: [String]
        public var task: String
        public var zdr: Bool
        public var author: String?
        public var banner: Cloudflare.AiModelCatalogCatalogModelDetail.Banner?
        public var catalogOnly: Bool?
        public var contextLength: Int64?
        public var coverImageUrl: String?
        public var defaultExample: JSON?
        public var externalInfo: String?
        public var maxOutputTokens: Int64?
        public var modelProviders: [Cloudflare.AiModelCatalogModelProvider]?
        public var providerDetails: [Cloudflare.AiModelCatalogCatalogModelDetail.ProviderDetails]?
        public var providerId: String?
        public var providers: [String]?
        public var requestFormats: [String]?
        public var schemaVersion: String?
        public var terms: String?
        public var zdrComment: String?

        public init(
            codeSnippets: [Cloudflare.AiModelCatalogCodeSnippet],
            createdAt: String,
            description: String,
            examples: [Cloudflare.AiModelCatalogExample],
            metadata: JSON,
            modality: String,
            modelId: String,
            name: String,
            pinned: Bool,
            pricing: JSON,
            schema: Cloudflare.AiModelCatalogCatalogModelDetail.Schema,
            supportsAsync: Bool,
            tags: [String],
            task: String,
            zdr: Bool,
            author: String? = nil,
            banner: Cloudflare.AiModelCatalogCatalogModelDetail.Banner? = nil,
            catalogOnly: Bool? = nil,
            contextLength: Int64? = nil,
            coverImageUrl: String? = nil,
            defaultExample: JSON? = nil,
            externalInfo: String? = nil,
            maxOutputTokens: Int64? = nil,
            modelProviders: [Cloudflare.AiModelCatalogModelProvider]? = nil,
            providerDetails: [Cloudflare.AiModelCatalogCatalogModelDetail.ProviderDetails]? = nil,
            providerId: String? = nil,
            providers: [String]? = nil,
            requestFormats: [String]? = nil,
            schemaVersion: String? = nil,
            terms: String? = nil,
            zdrComment: String? = nil
        ) {
            self.codeSnippets = codeSnippets
            self.createdAt = createdAt
            self.description = description
            self.examples = examples
            self.metadata = metadata
            self.modality = modality
            self.modelId = modelId
            self.name = name
            self.pinned = pinned
            self.pricing = pricing
            self.schema = schema
            self.supportsAsync = supportsAsync
            self.tags = tags
            self.task = task
            self.zdr = zdr
            self.author = author
            self.banner = banner
            self.catalogOnly = catalogOnly
            self.contextLength = contextLength
            self.coverImageUrl = coverImageUrl
            self.defaultExample = defaultExample
            self.externalInfo = externalInfo
            self.maxOutputTokens = maxOutputTokens
            self.modelProviders = modelProviders
            self.providerDetails = providerDetails
            self.providerId = providerId
            self.providers = providers
            self.requestFormats = requestFormats
            self.schemaVersion = schemaVersion
            self.terms = terms
            self.zdrComment = zdrComment
        }
    }
}

extension Cloudflare.AiModelCatalogCatalogModelDetail.Banner {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Link: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var label: String?

        public init(url: String, label: String? = nil) {
            self.url = url
            self.label = label
        }
    }
}

extension Cloudflare.AiModelCatalogCatalogModelDetail.Schema {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["input", "output"]) { return .aiModelCatalogInputOutputSchema(try Cloudflare.AiModelCatalogInputOutputSchema.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aiModelCatalogInputOutputSchema(let value): try Cloudflare.AiModelCatalogInputOutputSchema.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AiModelCatalogCatalogModelDetail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Banner: Hashable, Sendable, JSON.Coded {
        public var severity: String
        public var text: String
        public var dismissible: Bool?
        public var id: String?
        public var link: Cloudflare.AiModelCatalogCatalogModelDetail.Banner.Link?
        public var title: String?

        public init(severity: String, text: String, dismissible: Bool? = nil, id: String? = nil, link: Cloudflare.AiModelCatalogCatalogModelDetail.Banner.Link? = nil, title: String? = nil) {
            self.severity = severity
            self.text = text
            self.dismissible = dismissible
            self.id = id
            self.link = link
            self.title = title
        }
    }
}

extension Cloudflare.AiModelCatalogCatalogModelDetail {
    @Coded(keys: .snake)
    public struct ProviderDetails: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var pricing: JSON?

        public init(id: String, pricing: JSON? = nil) {
            self.id = id
            self.pricing = pricing
        }
    }
}

extension Cloudflare.AiModelCatalogCatalogModelDetail {
    public enum Schema: Hashable, Sendable, JSON.Coded {
        indirect case aiModelCatalogInputOutputSchema(Cloudflare.AiModelCatalogInputOutputSchema)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiModelCatalogModel: Hashable, Sendable, JSON.Coded {
        public var codeSnippets: [Cloudflare.AiModelCatalogCodeSnippet]
        public var createdAt: String
        public var description: String
        public var metadata: JSON
        public var modality: String
        public var modelId: String
        public var name: String
        public var pinned: Bool
        public var pricing: JSON
        public var supportsAsync: Bool
        public var tags: [String]
        public var task: String
        public var zdr: Bool
        public var author: String?
        public var banner: Cloudflare.AiModelCatalogModel.Banner?
        public var catalogOnly: Bool?
        public var contextLength: Int64?
        public var coverImageUrl: String?
        public var defaultExample: JSON?
        public var examples: [Cloudflare.AiModelCatalogExample]?
        public var externalInfo: String?
        public var maxOutputTokens: Int64?
        public var modelProviders: [Cloudflare.AiModelCatalogModelProvider]?
        public var providerDetails: [Cloudflare.AiModelCatalogModel.ProviderDetails]?
        public var providerId: String?
        public var providers: [String]?
        public var requestFormats: [String]?
        public var schema: Cloudflare.AiModelCatalogModel.Schema?
        public var schemaVersion: String?
        public var terms: String?
        public var zdrComment: String?

        public init(
            codeSnippets: [Cloudflare.AiModelCatalogCodeSnippet],
            createdAt: String,
            description: String,
            metadata: JSON,
            modality: String,
            modelId: String,
            name: String,
            pinned: Bool,
            pricing: JSON,
            supportsAsync: Bool,
            tags: [String],
            task: String,
            zdr: Bool,
            author: String? = nil,
            banner: Cloudflare.AiModelCatalogModel.Banner? = nil,
            catalogOnly: Bool? = nil,
            contextLength: Int64? = nil,
            coverImageUrl: String? = nil,
            defaultExample: JSON? = nil,
            examples: [Cloudflare.AiModelCatalogExample]? = nil,
            externalInfo: String? = nil,
            maxOutputTokens: Int64? = nil,
            modelProviders: [Cloudflare.AiModelCatalogModelProvider]? = nil,
            providerDetails: [Cloudflare.AiModelCatalogModel.ProviderDetails]? = nil,
            providerId: String? = nil,
            providers: [String]? = nil,
            requestFormats: [String]? = nil,
            schema: Cloudflare.AiModelCatalogModel.Schema? = nil,
            schemaVersion: String? = nil,
            terms: String? = nil,
            zdrComment: String? = nil
        ) {
            self.codeSnippets = codeSnippets
            self.createdAt = createdAt
            self.description = description
            self.metadata = metadata
            self.modality = modality
            self.modelId = modelId
            self.name = name
            self.pinned = pinned
            self.pricing = pricing
            self.supportsAsync = supportsAsync
            self.tags = tags
            self.task = task
            self.zdr = zdr
            self.author = author
            self.banner = banner
            self.catalogOnly = catalogOnly
            self.contextLength = contextLength
            self.coverImageUrl = coverImageUrl
            self.defaultExample = defaultExample
            self.examples = examples
            self.externalInfo = externalInfo
            self.maxOutputTokens = maxOutputTokens
            self.modelProviders = modelProviders
            self.providerDetails = providerDetails
            self.providerId = providerId
            self.providers = providers
            self.requestFormats = requestFormats
            self.schema = schema
            self.schemaVersion = schemaVersion
            self.terms = terms
            self.zdrComment = zdrComment
        }
    }
}

extension Cloudflare.AiModelCatalogModel.Banner {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Link: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var label: String?

        public init(url: String, label: String? = nil) {
            self.url = url
            self.label = label
        }
    }
}

extension Cloudflare.AiModelCatalogModel.Schema {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["input", "output"]) { return .aiModelCatalogInputOutputSchema(try Cloudflare.AiModelCatalogInputOutputSchema.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aiModelCatalogInputOutputSchema(let value): try Cloudflare.AiModelCatalogInputOutputSchema.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AiModelCatalogModel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Banner: Hashable, Sendable, JSON.Coded {
        public var severity: String
        public var text: String
        public var dismissible: Bool?
        public var id: String?
        public var link: Cloudflare.AiModelCatalogModel.Banner.Link?
        public var title: String?

        public init(severity: String, text: String, dismissible: Bool? = nil, id: String? = nil, link: Cloudflare.AiModelCatalogModel.Banner.Link? = nil, title: String? = nil) {
            self.severity = severity
            self.text = text
            self.dismissible = dismissible
            self.id = id
            self.link = link
            self.title = title
        }
    }
}

extension Cloudflare.AiModelCatalogModel {
    @Coded(keys: .snake)
    public struct ProviderDetails: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var pricing: JSON?

        public init(id: String, pricing: JSON? = nil) {
            self.id = id
            self.pricing = pricing
        }
    }
}

extension Cloudflare.AiModelCatalogModel {
    public enum Schema: Hashable, Sendable, JSON.Coded {
        indirect case aiModelCatalogInputOutputSchema(Cloudflare.AiModelCatalogInputOutputSchema)
        indirect case object(JSON)
        case other(JSON)
    }
}
