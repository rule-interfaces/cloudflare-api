public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_3
public import Cloudflare_Types_6
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Chat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Completions: Completions.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                namespace: String,
                id: String,
                _ request: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Chat.Completions.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchInstanceChatCompletionReply
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Chat.Completions: HTTP.Interface {}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Chat.Completions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        \.id
        "chat/completions"
        HTTP.Body.json(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Chat.Completions.Request.Create.self)
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Chat.Completions {
    public enum Request {}
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Chat.Completions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var messages: [Cloudflare.Messages]
        public var aiSearchOptions: Cloudflare.AiSearchOptions?
        public var model: String?
        public var stream: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(messages: [Cloudflare.Messages], aiSearchOptions: Cloudflare.AiSearchOptions? = nil, model: String? = nil, stream: Bool? = nil, additional: [String: JSON] = [:]) {
            self.messages = messages
            self.aiSearchOptions = aiSearchOptions
            self.model = model
            self.stream = stream
            self.additional = additional
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var completions: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Chat.Completions { get }
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Chat: HTTP.Interface {}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chunks: Chunks.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                namespace: String,
                id: String,
                itemId: String,
                _ query: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks.Reply.List
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks: HTTP.Interface {}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        \.id
        "items"
        \.itemId
        "chunks"
        HTTP.Query.form(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks {
    public enum Request {}
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks.Reply.List.Result]
        public var resultInfo: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks.Reply.List.ResultInfo
        public var success: Bool

        public init(
            result: [CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks.Reply.List.Result],
            resultInfo: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks.Reply.List.ResultInfo,
            success: Bool
        ) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks.Reply.List.Result.SourceMediaType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "audio": .audio
            case "video": .video
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .audio: "audio"
        case .video: "video"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks.Reply.List.Result {
    public enum SourceMediaType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audio
        case video
        case other(String)
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var item: Cloudflare.Item
        public var text: String
        public var endByte: Double?
        public var mediaEndMs: Int64?
        public var mediaStartMs: Int64?
        public var sourceMediaType: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks.Reply.List.Result.SourceMediaType?
        public var startByte: Double?

        public init(
            id: String,
            item: Cloudflare.Item,
            text: String,
            endByte: Double? = nil,
            mediaEndMs: Int64? = nil,
            mediaStartMs: Int64? = nil,
            sourceMediaType: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks.Reply.List.Result.SourceMediaType? = nil,
            startByte: Double? = nil
        ) {
            self.id = id
            self.item = item
            self.text = text
            self.endByte = endByte
            self.mediaEndMs = mediaEndMs
            self.mediaStartMs = mediaStartMs
            self.sourceMediaType = sourceMediaType
            self.startByte = startByte
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var limit: Int64
        public var offset: Int64
        public var total: Int64

        public init(count: Int64, limit: Int64, offset: Int64, total: Int64) {
            self.count = count
            self.limit = limit
            self.offset = offset
            self.total = total
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Download: Download.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, namespace: String, id: String, itemId: String) async throws(Cloudflare.Failure) -> [Byte]
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Download: HTTP.Interface {}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Download.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        \.id
        "items"
        \.itemId
        "download"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                namespace: String,
                id: String,
                itemId: String,
                _ query: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Logs.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Logs.Reply.List
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Logs: HTTP.Interface {}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Logs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        \.id
        "items"
        \.itemId
        "logs"
        HTTP.Query.form(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Logs.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Logs.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Logs.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Logs {
    public enum Request {}
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Logs {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Logs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Logs.Reply.List.Result]
        public var resultInfo: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Logs.Reply.List.ResultInfo
        public var success: Bool

        public init(
            result: [CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Logs.Reply.List.Result],
            resultInfo: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Logs.Reply.List.ResultInfo,
            success: Bool
        ) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Logs.Reply.List {
    @Coded(keys: .snake)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var action: String
        @Named("fileKey")
        public var fileKey: String
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("chunkCount")
        public var chunkCount: Int64?
        @Named("errorType")
        public var errorType: String?
        public var message: String?
        @Named("processingTimeMs")
        public var processingTimeMs: Int64?

        public init(
            action: String,
            fileKey: String,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            chunkCount: Int64? = nil,
            errorType: String? = nil,
            message: String? = nil,
            processingTimeMs: Int64? = nil
        ) {
            self.action = action
            self.fileKey = fileKey
            self.timestamp = timestamp
            self.chunkCount = chunkCount
            self.errorType = errorType
            self.message = message
            self.processingTimeMs = processingTimeMs
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Logs.Reply.List {
    @Coded(keys: .snake)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var perPage: Int64
        public var truncated: Bool
        public var cursor: String?

        public init(count: Int64, perPage: Int64, truncated: Bool, cursor: String? = nil) {
            self.count = count
            self.perPage = perPage
            self.truncated = truncated
            self.cursor = cursor
        }
    }
}
