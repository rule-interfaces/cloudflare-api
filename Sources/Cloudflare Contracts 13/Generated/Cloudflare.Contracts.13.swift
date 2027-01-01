public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts13.Accounts.Autorag.Rags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sync: Sync.Interface, Sendable {
        public protocol Interface {
            func update(accountId: String, id: String) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Autorag.Rags.Sync.Reply.Update
        }
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Sync: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Autorag.Rags.Sync.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "autorag/rags"
        \.id
        "sync"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts13.Accounts.Autorag.Rags.Sync.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts13.Accounts.Autorag.Rags.Sync.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Sync {
    public enum Reply {}
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Sync.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts13.Accounts.Autorag.Rags.Sync.Reply.Update.Result
        public var success: Bool

        public init(result: CloudflareContracts13.Accounts.Autorag.Rags.Sync.Reply.Update.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Sync.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var jobId: String

        public init(jobId: String) {
            self.jobId = jobId
        }
    }
}

extension CloudflareContracts13.Accounts.Autorag {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rags: Rags.Interface, Sendable {
        public protocol Interface {
            var files: CloudflareContracts13.Accounts.Autorag.Rags.Files { get }
            var jobs: CloudflareContracts13.Accounts.Autorag.Rags.Jobs { get }
            var sync: CloudflareContracts13.Accounts.Autorag.Rags.Sync { get }
            func aiSearch(
                accountId: String,
                id: String,
                _ request: CloudflareContracts13.Accounts.Autorag.Rags.Request.AiSearch
            ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Autorag.Rags.Reply.AiSearch
            func search(
                accountId: String,
                id: String,
                _ request: CloudflareContracts13.Accounts.Autorag.Rags.Request.Search
            ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Autorag.Rags.Reply.Search
        }
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Autorag.Rags.AiSearch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "autorag/rags"
        \.id
        "ai-search"
        HTTP.Body.json(CloudflareContracts13.Accounts.Autorag.Rags.Request.AiSearch.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts13.Accounts.Autorag.Rags.Reply.AiSearch.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts13.Accounts.Autorag.Rags.Reply.AiSearch.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Search: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "autorag/rags"
        \.id
        "search"
        HTTP.Body.json(CloudflareContracts13.Accounts.Autorag.Rags.Request.Search.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts13.Accounts.Autorag.Rags.Reply.Search.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts13.Accounts.Autorag.Rags.Reply.Search.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiSearch: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var filters: Cloudflare.Filters2?
        public var maxNumResults: Int64?
        public var model: CloudflareContracts13.Accounts.Autorag.Rags.Request.AiSearch.Model?
        public var rankingOptions: Cloudflare.RankingOptions?
        public var reranking: Cloudflare.Reranking2?
        public var rewriteQuery: Bool?
        public var stream: Bool?
        public var systemPrompt: String?

        public init(
            query: String,
            filters: Cloudflare.Filters2? = nil,
            maxNumResults: Int64? = nil,
            model: CloudflareContracts13.Accounts.Autorag.Rags.Request.AiSearch.Model? = nil,
            rankingOptions: Cloudflare.RankingOptions? = nil,
            reranking: Cloudflare.Reranking2? = nil,
            rewriteQuery: Bool? = nil,
            stream: Bool? = nil,
            systemPrompt: String? = nil
        ) {
            self.query = query
            self.filters = filters
            self.maxNumResults = maxNumResults
            self.model = model
            self.rankingOptions = rankingOptions
            self.reranking = reranking
            self.rewriteQuery = rewriteQuery
            self.stream = stream
            self.systemPrompt = systemPrompt
        }
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var filters: Cloudflare.Filters2?
        public var maxNumResults: Int64?
        public var rankingOptions: Cloudflare.RankingOptions?
        public var reranking: Cloudflare.Reranking2?
        public var rewriteQuery: Bool?

        public init(
            query: String,
            filters: Cloudflare.Filters2? = nil,
            maxNumResults: Int64? = nil,
            rankingOptions: Cloudflare.RankingOptions? = nil,
            reranking: Cloudflare.Reranking2? = nil,
            rewriteQuery: Bool? = nil
        ) {
            self.query = query
            self.filters = filters
            self.maxNumResults = maxNumResults
            self.rankingOptions = rankingOptions
            self.reranking = reranking
            self.rewriteQuery = rewriteQuery
        }
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags {
    public enum Reply {}
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiSearch: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts13.Accounts.Autorag.Rags.Reply.AiSearch.Result
        public var success: Bool

        public init(result: CloudflareContracts13.Accounts.Autorag.Rags.Reply.AiSearch.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts13.Accounts.Autorag.Rags.Reply.Search.Result
        public var success: Bool

        public init(result: CloudflareContracts13.Accounts.Autorag.Rags.Reply.Search.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Request.AiSearch.Model {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "@cf/meta/llama-3.3-70b-instruct-fp8-fast": .cfMetaLlama3370BInstructFp8Fast
            case "@cf/meta/llama-3.1-8b-instruct-fast": .cfMetaLlama318BInstructFast
            case "@cf/meta/llama-3.1-8b-instruct-fp8": .cfMetaLlama318BInstructFp8
            case "@cf/meta/llama-4-scout-17b-16e-instruct": .cfMetaLlama4Scout17B16EInstruct
            case "@cf/qwen/qwen3-30b-a3b-fp8": .cfQwenQwen330BA3bFp8
            case "@cf/deepseek-ai/deepseek-r1-distill-qwen-32b": .cfDeepseekAiDeepseekR1DistillQwen32B
            case "@cf/moonshotai/kimi-k2-instruct": .cfMoonshotaiKimiK2Instruct
            case "anthropic/claude-3-7-sonnet": .anthropicClaude37Sonnet
            case "anthropic/claude-sonnet-4": .anthropicClaudeSonnet4
            case "anthropic/claude-opus-4": .anthropicClaudeOpus4
            case "anthropic/claude-3-5-haiku": .anthropicClaude35Haiku
            case "cerebras/qwen-3-235b-a22b-instruct": .cerebrasQwen3235BA22bInstruct
            case "cerebras/qwen-3-235b-a22b-thinking": .cerebrasQwen3235BA22bThinking
            case "cerebras/llama-3.3-70b": .cerebrasLlama3370B
            case "cerebras/llama-4-maverick-17b-128e-instruct": .cerebrasLlama4Maverick17B128EInstruct
            case "cerebras/llama-4-scout-17b-16e-instruct": .cerebrasLlama4Scout17B16EInstruct
            case "cerebras/gpt-oss-120b": .cerebrasGptOss120B
            case "google-ai-studio/gemini-2.5-flash": .googleAiStudioGemini25Flash
            case "google-ai-studio/gemini-2.5-pro": .googleAiStudioGemini25Pro
            case "grok/grok-4": .grokGrok4
            case "groq/llama-3.3-70b-versatile": .groqLlama3370BVersatile
            case "groq/llama-3.1-8b-instant": .groqLlama318BInstant
            case "openai/gpt-5": .openaiGpt5
            case "openai/gpt-5-mini": .openaiGpt5Mini
            case "openai/gpt-5-nano": .openaiGpt5Nano
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cfMetaLlama3370BInstructFp8Fast: "@cf/meta/llama-3.3-70b-instruct-fp8-fast"
        case .cfMetaLlama318BInstructFast: "@cf/meta/llama-3.1-8b-instruct-fast"
        case .cfMetaLlama318BInstructFp8: "@cf/meta/llama-3.1-8b-instruct-fp8"
        case .cfMetaLlama4Scout17B16EInstruct: "@cf/meta/llama-4-scout-17b-16e-instruct"
        case .cfQwenQwen330BA3bFp8: "@cf/qwen/qwen3-30b-a3b-fp8"
        case .cfDeepseekAiDeepseekR1DistillQwen32B: "@cf/deepseek-ai/deepseek-r1-distill-qwen-32b"
        case .cfMoonshotaiKimiK2Instruct: "@cf/moonshotai/kimi-k2-instruct"
        case .anthropicClaude37Sonnet: "anthropic/claude-3-7-sonnet"
        case .anthropicClaudeSonnet4: "anthropic/claude-sonnet-4"
        case .anthropicClaudeOpus4: "anthropic/claude-opus-4"
        case .anthropicClaude35Haiku: "anthropic/claude-3-5-haiku"
        case .cerebrasQwen3235BA22bInstruct: "cerebras/qwen-3-235b-a22b-instruct"
        case .cerebrasQwen3235BA22bThinking: "cerebras/qwen-3-235b-a22b-thinking"
        case .cerebrasLlama3370B: "cerebras/llama-3.3-70b"
        case .cerebrasLlama4Maverick17B128EInstruct: "cerebras/llama-4-maverick-17b-128e-instruct"
        case .cerebrasLlama4Scout17B16EInstruct: "cerebras/llama-4-scout-17b-16e-instruct"
        case .cerebrasGptOss120B: "cerebras/gpt-oss-120b"
        case .googleAiStudioGemini25Flash: "google-ai-studio/gemini-2.5-flash"
        case .googleAiStudioGemini25Pro: "google-ai-studio/gemini-2.5-pro"
        case .grokGrok4: "grok/grok-4"
        case .groqLlama3370BVersatile: "groq/llama-3.3-70b-versatile"
        case .groqLlama318BInstant: "groq/llama-3.1-8b-instant"
        case .openaiGpt5: "openai/gpt-5"
        case .openaiGpt5Mini: "openai/gpt-5-mini"
        case .openaiGpt5Nano: "openai/gpt-5-nano"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Request.AiSearch {
    public enum Model: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cfMetaLlama3370BInstructFp8Fast
        case cfMetaLlama318BInstructFast
        case cfMetaLlama318BInstructFp8
        case cfMetaLlama4Scout17B16EInstruct
        case cfQwenQwen330BA3bFp8
        case cfDeepseekAiDeepseekR1DistillQwen32B
        case cfMoonshotaiKimiK2Instruct
        case anthropicClaude37Sonnet
        case anthropicClaudeSonnet4
        case anthropicClaudeOpus4
        case anthropicClaude35Haiku
        case cerebrasQwen3235BA22bInstruct
        case cerebrasQwen3235BA22bThinking
        case cerebrasLlama3370B
        case cerebrasLlama4Maverick17B128EInstruct
        case cerebrasLlama4Scout17B16EInstruct
        case cerebrasGptOss120B
        case googleAiStudioGemini25Flash
        case googleAiStudioGemini25Pro
        case grokGrok4
        case groqLlama3370BVersatile
        case groqLlama318BInstant
        case openaiGpt5
        case openaiGpt5Mini
        case openaiGpt5Nano
        case other(String)
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Reply.AiSearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var response: String
        public var searchQuery: String
        public var data: [Cloudflare.Data3]?
        public var hasMore: Bool?
        public var nextPage: String?
        public var object: String?

        public init(response: String, searchQuery: String, data: [Cloudflare.Data3]? = nil, hasMore: Bool? = nil, nextPage: String? = nil, object: String? = nil) {
            self.response = response
            self.searchQuery = searchQuery
            self.data = data
            self.hasMore = hasMore
            self.nextPage = nextPage
            self.object = object
        }
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Reply.Search {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var searchQuery: String
        public var data: [Cloudflare.Data3]?
        public var hasMore: Bool?
        public var nextPage: String?
        public var object: String?

        public init(searchQuery: String, data: [Cloudflare.Data3]? = nil, hasMore: Bool? = nil, nextPage: String? = nil, object: String? = nil) {
            self.searchQuery = searchQuery
            self.data = data
            self.hasMore = hasMore
            self.nextPage = nextPage
            self.object = object
        }
    }
}

extension CloudflareContracts13.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Autorag: Autorag.Interface, Sendable {
        public protocol Interface {
            var rags: CloudflareContracts13.Accounts.Autorag.Rags { get }
        }
    }
}

extension CloudflareContracts13.Accounts.Autorag: HTTP.Interface {}
