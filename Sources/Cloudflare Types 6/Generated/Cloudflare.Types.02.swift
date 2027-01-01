public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiSearchInstanceListJobsReply: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.Result20]
        public var resultInfo: Cloudflare.ResultInfo5
        public var success: Bool

        public init(result: [Cloudflare.Result20], resultInfo: Cloudflare.ResultInfo5, success: Bool) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiSearchInstanceCreateJobReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result20
        public var success: Bool

        public init(result: Cloudflare.Result20, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiSearchListInstancesReply: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.AiSearchListInstancesReply.Result]
        public var resultInfo: Cloudflare.ResultInfo5
        public let success: Cloudflare.AiSearchListInstancesReply.Success

        public init(result: [Cloudflare.AiSearchListInstancesReply.Result], resultInfo: Cloudflare.ResultInfo5) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(result: [Cloudflare.AiSearchListInstancesReply.Result], resultInfo: Cloudflare.ResultInfo5, success: Cloudflare.AiSearchListInstancesReply.Success) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.CacheThreshold {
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

extension Cloudflare.AiSearchListInstancesReply.Result.CacheTtl {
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

extension Cloudflare.AiSearchListInstancesReply.Result.CustomMetadata.DataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "number": .number
            case "boolean": .boolean
            case "datetime": .datetime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .number: "number"
        case .boolean: "boolean"
        case .datetime: "datetime"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.CustomMetadata {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case number
        case boolean
        case datetime
        case other(String)
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.FusionMethod {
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

extension Cloudflare.AiSearchListInstancesReply.Result.IndexingOptions.KeywordTokenizer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "porter": .porter
            case "trigram": .trigram
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .porter: "porter"
        case .trigram: "trigram"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.IndexingOptions {
    public enum KeywordTokenizer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case porter
        case trigram
        case other(String)
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.PublicEndpointParams.RateLimit.Technique {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed": .fixed
            case "sliding": .sliding
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "fixed"
        case .sliding: "sliding"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.PublicEndpointParams.RateLimit {
    public enum Technique: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case sliding
        case other(String)
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.PublicEndpointParams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mcp: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var disabled: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(description: String? = nil, disabled: Bool? = nil, additional: [String: JSON] = [:]) {
            self.description = description
            self.disabled = disabled
            self.additional = additional
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.PublicEndpointParams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var periodMs: Int64?
        public var requests: Int64?
        public var technique: Cloudflare.AiSearchListInstancesReply.Result.PublicEndpointParams.RateLimit.Technique?
        @Rest
        public var additional: [String: JSON]

        public init(
            periodMs: Int64? = nil,
            requests: Int64? = nil,
            technique: Cloudflare.AiSearchListInstancesReply.Result.PublicEndpointParams.RateLimit.Technique? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.periodMs = periodMs
            self.requests = requests
            self.technique = technique
            self.additional = additional
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.RetrievalOptions.BoostBy.DataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "number": .number
            case "datetime": .datetime
            case "text": .text
            case "boolean": .boolean
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .number: "number"
        case .datetime: "datetime"
        case .text: "text"
        case .boolean: "boolean"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.RetrievalOptions.BoostBy.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            case "exists": .exists
            case "not_exists": .notExists
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .exists: "exists"
        case .notExists: "not_exists"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.RetrievalOptions.BoostBy {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case number
        case datetime
        case text
        case boolean
        case other(String)
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.RetrievalOptions.BoostBy {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case exists
        case notExists
        case other(String)
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.RetrievalOptions.KeywordMatchMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "and": .and
            case "or": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "and"
        case .or: "or"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.RetrievalOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoostBy: Hashable, Sendable, JSON.Coded {
        public var field: String
        @Named("dataType")
        public var dataType: Cloudflare.AiSearchListInstancesReply.Result.RetrievalOptions.BoostBy.DataType?
        public var direction: Cloudflare.AiSearchListInstancesReply.Result.RetrievalOptions.BoostBy.Direction?
        @Rest
        public var additional: [String: JSON]

        public init(
            field: String,
            dataType: Cloudflare.AiSearchListInstancesReply.Result.RetrievalOptions.BoostBy.DataType? = nil,
            direction: Cloudflare.AiSearchListInstancesReply.Result.RetrievalOptions.BoostBy.Direction? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.field = field
            self.dataType = dataType
            self.direction = direction
            self.additional = additional
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.RetrievalOptions {
    public enum KeywordMatchMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.SourceParams.WebCrawler.DiscoverOptions.Source {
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

extension Cloudflare.AiSearchListInstancesReply.Result.SourceParams.WebCrawler.DiscoverOptions {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case sitemaps
        case links
        case other(String)
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.SourceParams.WebCrawler.ParseOptions.BrowserRenderingWaitUntil {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "load": .load
            case "domcontentloaded": .domcontentloaded
            case "networkidle0": .networkidle0
            case "networkidle2": .networkidle2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .load: "load"
        case .domcontentloaded: "domcontentloaded"
        case .networkidle0: "networkidle0"
        case .networkidle2: "networkidle2"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.SourceParams.WebCrawler.ParseOptions {
    public enum BrowserRenderingWaitUntil: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case load
        case domcontentloaded
        case networkidle0
        case networkidle2
        case other(String)
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.SourceParams.WebCrawler.ParseOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentSelector: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var selector: String
        @Rest
        public var additional: [String: JSON]

        public init(path: String, selector: String, additional: [String: JSON] = [:]) {
            self.path = path
            self.selector = selector
            self.additional = additional
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.SourceParams.WebCrawler.ParseType {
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

extension Cloudflare.AiSearchListInstancesReply.Result.SourceParams.WebCrawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscoverOptions: Hashable, Sendable, JSON.Coded {
        public var depth: Double?
        public var includeExternalLinks: Bool?
        public var includeSubdomains: Bool?
        public var limit: Int64?
        public var maxAge: Double?
        public var source: Cloudflare.AiSearchListInstancesReply.Result.SourceParams.WebCrawler.DiscoverOptions.Source?
        @Rest
        public var additional: [String: JSON]

        public init(
            depth: Double? = nil,
            includeExternalLinks: Bool? = nil,
            includeSubdomains: Bool? = nil,
            limit: Int64? = nil,
            maxAge: Double? = nil,
            source: Cloudflare.AiSearchListInstancesReply.Result.SourceParams.WebCrawler.DiscoverOptions.Source? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.depth = depth
            self.includeExternalLinks = includeExternalLinks
            self.includeSubdomains = includeSubdomains
            self.limit = limit
            self.maxAge = maxAge
            self.source = source
            self.additional = additional
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.SourceParams.WebCrawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParseOptions: Hashable, Sendable, JSON.Coded {
        public var browserRenderingWaitUntil: Cloudflare.AiSearchListInstancesReply.Result.SourceParams.WebCrawler.ParseOptions.BrowserRenderingWaitUntil?
        public var contentSelector: [Cloudflare.AiSearchListInstancesReply.Result.SourceParams.WebCrawler.ParseOptions.ContentSelector]?
        public var includeHeaders: [String: String]?
        public var includeImages: Bool?
        public var specificSitemaps: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var useBrowserRendering: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(
            browserRenderingWaitUntil: Cloudflare.AiSearchListInstancesReply.Result.SourceParams.WebCrawler.ParseOptions.BrowserRenderingWaitUntil? = nil,
            contentSelector: [Cloudflare.AiSearchListInstancesReply.Result.SourceParams.WebCrawler.ParseOptions.ContentSelector]? = nil,
            includeHeaders: [String: String]? = nil,
            includeImages: Bool? = nil,
            specificSitemaps: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            useBrowserRendering: Bool? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.browserRenderingWaitUntil = browserRenderingWaitUntil
            self.contentSelector = contentSelector
            self.includeHeaders = includeHeaders
            self.includeImages = includeImages
            self.specificSitemaps = specificSitemaps
            self.useBrowserRendering = useBrowserRendering
            self.additional = additional
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.SourceParams.WebCrawler {
    public enum ParseType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sitemap
        case discover
        case other(String)
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.SourceParams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct D1: Hashable, Sendable, JSON.Coded {
        public var query: String?
        public var template: String?
        @Rest
        public var additional: [String: JSON]

        public init(query: String? = nil, template: String? = nil, additional: [String: JSON] = [:]) {
            self.query = query
            self.template = template
            self.additional = additional
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.SourceParams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebCrawler: Hashable, Sendable, JSON.Coded {
        public var discoverOptions: Cloudflare.AiSearchListInstancesReply.Result.SourceParams.WebCrawler.DiscoverOptions?
        public var parseOptions: Cloudflare.AiSearchListInstancesReply.Result.SourceParams.WebCrawler.ParseOptions?
        public var parseType: Cloudflare.AiSearchListInstancesReply.Result.SourceParams.WebCrawler.ParseType?
        @Rest
        public var additional: [String: JSON]

        public init(
            discoverOptions: Cloudflare.AiSearchListInstancesReply.Result.SourceParams.WebCrawler.DiscoverOptions? = nil,
            parseOptions: Cloudflare.AiSearchListInstancesReply.Result.SourceParams.WebCrawler.ParseOptions? = nil,
            parseType: Cloudflare.AiSearchListInstancesReply.Result.SourceParams.WebCrawler.ParseType? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.discoverOptions = discoverOptions
            self.parseOptions = parseOptions
            self.parseType = parseType
            self.additional = additional
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result.SyncInterval {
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

extension Cloudflare.AiSearchListInstancesReply.Result.TypeValue {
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

extension Cloudflare.AiSearchListInstancesReply.Result {
    public enum CacheThreshold: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case superStrictMatch
        case closeEnough
        case flexibleFriend
        case anythingGoes
        case other(String)
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result {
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

extension Cloudflare.AiSearchListInstancesReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomMetadata: Hashable, Sendable, JSON.Coded {
        public var dataType: Cloudflare.AiSearchListInstancesReply.Result.CustomMetadata.DataType
        public var fieldName: String

        public init(dataType: Cloudflare.AiSearchListInstancesReply.Result.CustomMetadata.DataType, fieldName: String) {
            self.dataType = dataType
            self.fieldName = fieldName
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result {
    public enum FusionMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case max
        case rrf
        case other(String)
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexMethod: Hashable, Sendable, JSON.Coded {
        public var keyword: Bool
        public var vector: Bool
        @Rest
        public var additional: [String: JSON]

        public init(keyword: Bool, vector: Bool, additional: [String: JSON] = [:]) {
            self.keyword = keyword
            self.vector = vector
            self.additional = additional
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexingOptions: Hashable, Sendable, JSON.Coded {
        public var fileSummary: Bool?
        public var keywordTokenizer: Cloudflare.AiSearchListInstancesReply.Result.IndexingOptions.KeywordTokenizer?
        public var useOcr: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(
            fileSummary: Bool? = nil,
            keywordTokenizer: Cloudflare.AiSearchListInstancesReply.Result.IndexingOptions.KeywordTokenizer? = nil,
            useOcr: Bool? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.fileSummary = fileSummary
            self.keywordTokenizer = keywordTokenizer
            self.useOcr = useOcr
            self.additional = additional
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var createdFromAisearchWizard: Bool?
        public var createdFromEmdashPlugin: Cloudflare.CreatedFromEmdashPlugin?
        public var workerDomain: String?
        @Rest
        public var additional: [String: JSON]

        public init(createdFromAisearchWizard: Bool? = nil, createdFromEmdashPlugin: Cloudflare.CreatedFromEmdashPlugin? = nil, workerDomain: String? = nil, additional: [String: JSON] = [:]) {
            self.createdFromAisearchWizard = createdFromAisearchWizard
            self.createdFromEmdashPlugin = createdFromEmdashPlugin
            self.workerDomain = workerDomain
            self.additional = additional
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicEndpointParams: Hashable, Sendable, JSON.Coded {
        public var authorizedHosts: [String]?
        public var chatCompletionsEndpoint: Cloudflare.ChatCompletionsEndpoint?
        public var customDomains: [String]?
        public var defaultDomainEnabled: Bool?
        public var enabled: Bool?
        public var mcp: Cloudflare.AiSearchListInstancesReply.Result.PublicEndpointParams.Mcp?
        public var rateLimit: Cloudflare.AiSearchListInstancesReply.Result.PublicEndpointParams.RateLimit?
        public var searchEndpoint: Cloudflare.ChatCompletionsEndpoint?
        @Rest
        public var additional: [String: JSON]

        public init(
            authorizedHosts: [String]? = nil,
            chatCompletionsEndpoint: Cloudflare.ChatCompletionsEndpoint? = nil,
            customDomains: [String]? = nil,
            defaultDomainEnabled: Bool? = nil,
            enabled: Bool? = nil,
            mcp: Cloudflare.AiSearchListInstancesReply.Result.PublicEndpointParams.Mcp? = nil,
            rateLimit: Cloudflare.AiSearchListInstancesReply.Result.PublicEndpointParams.RateLimit? = nil,
            searchEndpoint: Cloudflare.ChatCompletionsEndpoint? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.authorizedHosts = authorizedHosts
            self.chatCompletionsEndpoint = chatCompletionsEndpoint
            self.customDomains = customDomains
            self.defaultDomainEnabled = defaultDomainEnabled
            self.enabled = enabled
            self.mcp = mcp
            self.rateLimit = rateLimit
            self.searchEndpoint = searchEndpoint
            self.additional = additional
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrievalOptions: Hashable, Sendable, JSON.Coded {
        public var boostBy: [Cloudflare.AiSearchListInstancesReply.Result.RetrievalOptions.BoostBy]?
        public var keywordMatchMode: Cloudflare.AiSearchListInstancesReply.Result.RetrievalOptions.KeywordMatchMode?
        @Rest
        public var additional: [String: JSON]

        public init(
            boostBy: [Cloudflare.AiSearchListInstancesReply.Result.RetrievalOptions.BoostBy]? = nil,
            keywordMatchMode: Cloudflare.AiSearchListInstancesReply.Result.RetrievalOptions.KeywordMatchMode? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.boostBy = boostBy
            self.keywordMatchMode = keywordMatchMode
            self.additional = additional
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result {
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

extension Cloudflare.AiSearchListInstancesReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceParams: Hashable, Sendable, JSON.Coded {
        public var d1: Cloudflare.AiSearchListInstancesReply.Result.SourceParams.D1?
        public var excludeItems: [String]?
        public var includeItems: [String]?
        public var prefix: String?
        public var r2Jurisdiction: String?
        public var webCrawler: Cloudflare.AiSearchListInstancesReply.Result.SourceParams.WebCrawler?
        @Rest
        public var additional: [String: JSON]

        public init(
            d1: Cloudflare.AiSearchListInstancesReply.Result.SourceParams.D1? = nil,
            excludeItems: [String]? = nil,
            includeItems: [String]? = nil,
            prefix: String? = nil,
            r2Jurisdiction: String? = nil,
            webCrawler: Cloudflare.AiSearchListInstancesReply.Result.SourceParams.WebCrawler? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.d1 = d1
            self.excludeItems = excludeItems
            self.includeItems = includeItems
            self.prefix = prefix
            self.r2Jurisdiction = r2Jurisdiction
            self.webCrawler = webCrawler
            self.additional = additional
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply.Result {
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

extension Cloudflare.AiSearchListInstancesReply.Result {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case r2
        case webCrawler
        case d1
        case other(String)
    }
}

extension Cloudflare.AiSearchListInstancesReply.Success {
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

extension Cloudflare.AiSearchListInstancesReply {
    @Coded(keys: .snake)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var cache: Bool
        public var cacheTtl: Cloudflare.AiSearchListInstancesReply.Result.CacheTtl
        public var chunk: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enable: Bool
        public var engineVersion: Double
        public var fusionMethod: Cloudflare.AiSearchListInstancesReply.Result.FusionMethod
        public var hybridSearchEnabled: Bool
        public var id: String
        public var indexMethod: Cloudflare.AiSearchListInstancesReply.Result.IndexMethod
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var namespace: String
        public var paused: Bool
        public var reranking: Bool
        public var rewriteQuery: Bool
        public var status: String
        public var summarization: Bool
        public var syncInterval: Cloudflare.AiSearchListInstancesReply.Result.SyncInterval
        public var aiGatewayId: String?
        public var aiSearchModel: String?
        public var cacheThreshold: Cloudflare.AiSearchListInstancesReply.Result.CacheThreshold?
        public var chunkOverlap: Double?
        public var chunkSize: Double?
        public var createdBy: String?
        public var customMetadata: [Cloudflare.AiSearchListInstancesReply.Result.CustomMetadata]?
        public var embeddingModel: String?
        public var indexingOptions: Cloudflare.AiSearchListInstancesReply.Result.IndexingOptions?
        public var lastActivity: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var maxNumResults: Double?
        public var metadata: Cloudflare.AiSearchListInstancesReply.Result.Metadata?
        public var modifiedBy: String?
        public var publicEndpointId: String?
        public var publicEndpointParams: Cloudflare.AiSearchListInstancesReply.Result.PublicEndpointParams?
        public var rerankingModel: String?
        public var retrievalOptions: Cloudflare.AiSearchListInstancesReply.Result.RetrievalOptions?
        public var rewriteModel: String?
        public var scoreThreshold: Double?
        public var searchForAgents: Cloudflare.AiSearchListInstancesReply.Result.SearchForAgents?
        public var source: String?
        public var sourceParams: Cloudflare.AiSearchListInstancesReply.Result.SourceParams?
        public var summarizationModel: String?
        public var systemPromptAiSearch: String?
        public var systemPromptIndexSummarization: String?
        public var systemPromptRewriteQuery: String?
        public var tokenId: String?
        public var type: Cloudflare.AiSearchListInstancesReply.Result.TypeValue?

        @inline(never)
        public init(
            cache: Bool,
            cacheTtl: Cloudflare.AiSearchListInstancesReply.Result.CacheTtl,
            chunk: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enable: Bool,
            engineVersion: Double,
            fusionMethod: Cloudflare.AiSearchListInstancesReply.Result.FusionMethod,
            hybridSearchEnabled: Bool,
            id: String,
            indexMethod: Cloudflare.AiSearchListInstancesReply.Result.IndexMethod,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            namespace: String,
            paused: Bool,
            reranking: Bool,
            rewriteQuery: Bool,
            status: String,
            summarization: Bool,
            syncInterval: Cloudflare.AiSearchListInstancesReply.Result.SyncInterval,
            aiGatewayId: String? = nil,
            aiSearchModel: String? = nil,
            cacheThreshold: Cloudflare.AiSearchListInstancesReply.Result.CacheThreshold? = nil,
            chunkOverlap: Double? = nil,
            chunkSize: Double? = nil,
            createdBy: String? = nil,
            customMetadata: [Cloudflare.AiSearchListInstancesReply.Result.CustomMetadata]? = nil,
            embeddingModel: String? = nil,
            indexingOptions: Cloudflare.AiSearchListInstancesReply.Result.IndexingOptions? = nil,
            lastActivity: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            maxNumResults: Double? = nil,
            metadata: Cloudflare.AiSearchListInstancesReply.Result.Metadata? = nil,
            modifiedBy: String? = nil,
            publicEndpointId: String? = nil,
            publicEndpointParams: Cloudflare.AiSearchListInstancesReply.Result.PublicEndpointParams? = nil,
            rerankingModel: String? = nil,
            retrievalOptions: Cloudflare.AiSearchListInstancesReply.Result.RetrievalOptions? = nil,
            rewriteModel: String? = nil,
            scoreThreshold: Double? = nil,
            searchForAgents: Cloudflare.AiSearchListInstancesReply.Result.SearchForAgents? = nil,
            source: String? = nil,
            sourceParams: Cloudflare.AiSearchListInstancesReply.Result.SourceParams? = nil,
            summarizationModel: String? = nil,
            systemPromptAiSearch: String? = nil,
            systemPromptIndexSummarization: String? = nil,
            systemPromptRewriteQuery: String? = nil,
            tokenId: String? = nil,
            type: Cloudflare.AiSearchListInstancesReply.Result.TypeValue? = nil
        ) {
            self.cache = cache
            self.cacheTtl = cacheTtl
            self.chunk = chunk
            self.createdAt = createdAt
            self.enable = enable
            self.engineVersion = engineVersion
            self.fusionMethod = fusionMethod
            self.hybridSearchEnabled = hybridSearchEnabled
            self.id = id
            self.indexMethod = indexMethod
            self.modifiedAt = modifiedAt
            self.namespace = namespace
            self.paused = paused
            self.reranking = reranking
            self.rewriteQuery = rewriteQuery
            self.status = status
            self.summarization = summarization
            self.syncInterval = syncInterval
            self.aiGatewayId = aiGatewayId
            self.aiSearchModel = aiSearchModel
            self.cacheThreshold = cacheThreshold
            self.chunkOverlap = chunkOverlap
            self.chunkSize = chunkSize
            self.createdBy = createdBy
            self.customMetadata = customMetadata
            self.embeddingModel = embeddingModel
            self.indexingOptions = indexingOptions
            self.lastActivity = lastActivity
            self.maxNumResults = maxNumResults
            self.metadata = metadata
            self.modifiedBy = modifiedBy
            self.publicEndpointId = publicEndpointId
            self.publicEndpointParams = publicEndpointParams
            self.rerankingModel = rerankingModel
            self.retrievalOptions = retrievalOptions
            self.rewriteModel = rewriteModel
            self.scoreThreshold = scoreThreshold
            self.searchForAgents = searchForAgents
            self.source = source
            self.sourceParams = sourceParams
            self.summarizationModel = summarizationModel
            self.systemPromptAiSearch = systemPromptAiSearch
            self.systemPromptIndexSummarization = systemPromptIndexSummarization
            self.systemPromptRewriteQuery = systemPromptRewriteQuery
            self.tokenId = tokenId
            self.type = type
        }
    }
}

extension Cloudflare.AiSearchListInstancesReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
