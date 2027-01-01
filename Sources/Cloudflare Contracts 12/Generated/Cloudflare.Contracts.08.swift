public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts12.Accounts.AiSearch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts12.Accounts.AiSearch.Tokens.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.AiSearch.Tokens.Reply.List
            func create(accountId: String, _ request: CloudflareContracts12.Accounts.AiSearch.Tokens.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateTokensReply
            func get(accountId: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateTokensReply
            func replace(
                accountId: String,
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts12.Accounts.AiSearch.Tokens.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateTokensReply
            func delete(accountId: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchMoveInstanceReply
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Tokens: HTTP.Interface {}

extension CloudflareContracts12.Accounts.AiSearch.Tokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-search/tokens"
        HTTP.Query.form(CloudflareContracts12.Accounts.AiSearch.Tokens.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.AiSearch.Tokens.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.AiSearch.Tokens.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Tokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-search/tokens"
        HTTP.Body.json(CloudflareContracts12.Accounts.AiSearch.Tokens.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchCreateTokensReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchCreateTokensReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Tokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-search/tokens"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchCreateTokensReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchCreateTokensReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Tokens.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "ai-search/tokens"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts12.Accounts.AiSearch.Tokens.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchCreateTokensReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchCreateTokensReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Tokens.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "ai-search/tokens"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchMoveInstanceReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchMoveInstanceReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Tokens {
    public enum Request {}
}

extension CloudflareContracts12.Accounts.AiSearch.Tokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var search: String?

        public init(page: Int64? = nil, perPage: Int64? = nil, search: String? = nil) {
            self.page = page
            self.perPage = perPage
            self.search = search
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Tokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cfApiId: String
        public var cfApiKey: String
        public var name: String
        public var legacy: Bool?

        public init(cfApiId: String, cfApiKey: String, name: String, legacy: Bool? = nil) {
            self.cfApiId = cfApiId
            self.cfApiKey = cfApiKey
            self.name = name
            self.legacy = legacy
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Tokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var cfApiId: String
        public var cfApiKey: String
        public var name: String
        public var legacy: Bool?

        public init(cfApiId: String, cfApiKey: String, name: String, legacy: Bool? = nil) {
            self.cfApiId = cfApiId
            self.cfApiKey = cfApiKey
            self.name = name
            self.legacy = legacy
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Tokens {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.AiSearch.Tokens.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.Result23]
        public var resultInfo: Cloudflare.ResultInfo5
        public let success: CloudflareContracts12.Accounts.AiSearch.Tokens.Reply.List.Success

        public init(result: [Cloudflare.Result23], resultInfo: Cloudflare.ResultInfo5) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(result: [Cloudflare.Result23], resultInfo: Cloudflare.ResultInfo5, success: CloudflareContracts12.Accounts.AiSearch.Tokens.Reply.List.Success) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Tokens.Reply.List.Success {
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

extension CloudflareContracts12.Accounts.AiSearch.Tokens.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Tokens.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "cfApiId": cfApiId as Any,
                "cfApiKey": "hidden",
                "name": name as Any,
                "legacy": legacy as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Tokens.Request.Replace: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "cfApiId": cfApiId as Any,
                "cfApiKey": "hidden",
                "name": name as Any,
                "legacy": legacy as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts12.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AiSearch: AiSearch.Interface, Sendable {
        public protocol Interface {
            var instances: CloudflareContracts12.Accounts.AiSearch.Instances { get }
            var namespaces: CloudflareContracts12.Accounts.AiSearch.Namespaces { get }
            var tokens: CloudflareContracts12.Accounts.AiSearch.Tokens { get }
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch: HTTP.Interface {}

extension CloudflareContracts12.Accounts.Ai.Authors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Authors.Search.Reply.List
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Authors.Search: HTTP.Interface {}

extension CloudflareContracts12.Accounts.Ai.Authors.Search.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai/authors/search"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.Ai.Authors.Search.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.Ai.Authors.Search.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.Ai.Authors.Search {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.Ai.Authors.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [String]
        public var result: [JSON]
        public var success: Bool

        public init(errors: [JSON], messages: [String], result: [JSON], success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts12.Accounts.Ai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authors: Authors.Interface, Sendable {
        public protocol Interface {
            var search: CloudflareContracts12.Accounts.Ai.Authors.Search { get }
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Authors: HTTP.Interface {}

extension CloudflareContracts12.Accounts.Ai.Finetunes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Public: Public.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts12.Accounts.Ai.Finetunes.Public.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Finetunes.Public.Reply.List
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Finetunes.Public: HTTP.Interface {}

extension CloudflareContracts12.Accounts.Ai.Finetunes.Public.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai/finetunes/public"
        HTTP.Query.form(CloudflareContracts12.Accounts.Ai.Finetunes.Public.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.Ai.Finetunes.Public.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.Ai.Finetunes.Public.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.Ai.Finetunes.Public {
    public enum Request {}
}

extension CloudflareContracts12.Accounts.Ai.Finetunes.Public.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        @Named("orderBy")
        public var orderBy: String?

        public init(limit: Int64? = nil, offset: Int64? = nil, orderBy: String? = nil) {
            self.limit = limit
            self.offset = offset
            self.orderBy = orderBy
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Finetunes.Public {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.Ai.Finetunes.Public.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.Result24]
        public var success: Bool

        public init(result: [Cloudflare.Result24], success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Finetunes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FinetuneAssets: FinetuneAssets.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                finetuneId: String,
                _ request: CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigDeleteGatewayLogsReply
            func get(accountId: String, finetuneId: String, fileName: String) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets.Reply.Get
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets: HTTP.Interface {}

extension CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai/finetunes"
        \.finetuneId
        "finetune-assets"
        HTTP.Body.multipart(CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigDeleteGatewayLogsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigDeleteGatewayLogsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai/finetunes"
        \.finetuneId
        "finetune-assets"
        \.fileName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets {
    public enum Request {}
}

extension CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var fileName: String

        public init(file: HTTP.Body.Multipart.File, fileName: String) {
            self.file = file
            self.fileName = fileName
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, fileName: values.fileName)
    }

    public var values: Values { .init(fileName: fileName) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var fileName: String

        public init(fileName: String) {
            self.fileName = fileName
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var fileName: String
        public var fileUrl: String

        public init(fileName: String, fileUrl: String) {
            self.fileName = fileName
            self.fileUrl = fileUrl
        }
    }
}
