public import Cloudflare_Namespace
public import Cloudflare_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts12.Accounts.Ai.Tasks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Tasks.Search.Reply.List
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Tasks.Search: HTTP.Interface {}

extension CloudflareContracts12.Accounts.Ai.Tasks.Search.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai/tasks/search"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.Ai.Tasks.Search.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.Ai.Tasks.Search.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.Ai.Tasks.Search {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.Ai.Tasks.Search.Reply {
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
    public struct Tasks: Tasks.Interface, Sendable {
        public protocol Interface {
            var search: CloudflareContracts12.Accounts.Ai.Tasks.Search { get }
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Tasks: HTTP.Interface {}

extension CloudflareContracts12.Accounts.Ai.Tomarkdown {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Supported: Supported.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Tomarkdown.Supported.Reply.List
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Tomarkdown.Supported: HTTP.Interface {}

extension CloudflareContracts12.Accounts.Ai.Tomarkdown.Supported.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai/tomarkdown/supported"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.Ai.Tomarkdown.Supported.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.Ai.Tomarkdown.Supported.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.Ai.Tomarkdown.Supported {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.Ai.Tomarkdown.Supported.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [CloudflareContracts12.Accounts.Ai.Tomarkdown.Supported.Reply.List.Result]
        public var success: Bool

        public init(result: [CloudflareContracts12.Accounts.Ai.Tomarkdown.Supported.Reply.List.Result], success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Tomarkdown.Supported.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var `extension`: String
        @Named("mimeType")
        public var mimeType: String

        public init(extension: String, mimeType: String) {
            self.`extension` = `extension`
            self.mimeType = mimeType
        }
    }
}

extension CloudflareContracts12.Accounts.Ai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tomarkdown: Tomarkdown.Interface, Sendable {
        public protocol Interface {
            var supported: CloudflareContracts12.Accounts.Ai.Tomarkdown.Supported { get }
            func create(
                accountId: String,
                _ request: CloudflareContracts12.Accounts.Ai.Tomarkdown.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Tomarkdown.Reply.Create
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Tomarkdown: HTTP.Interface {}

extension CloudflareContracts12.Accounts.Ai.Tomarkdown.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai/tomarkdown"
        HTTP.Body.multipart(CloudflareContracts12.Accounts.Ai.Tomarkdown.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.Ai.Tomarkdown.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.Ai.Tomarkdown.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.Ai.Tomarkdown {
    public enum Request {}
}

extension CloudflareContracts12.Accounts.Ai.Tomarkdown.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var filesValue: [HTTP.Body.Multipart.File]

        public init(filesValue: [HTTP.Body.Multipart.File] = []) {
            self.filesValue = filesValue
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Tomarkdown {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.Ai.Tomarkdown.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var result: [CloudflareContracts12.Accounts.Ai.Tomarkdown.Reply.Create.Result]
        public var success: Bool

        public init(result: [CloudflareContracts12.Accounts.Ai.Tomarkdown.Reply.Create.Result], success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Tomarkdown.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(filesValue: files["files"] ?? [])
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        if !filesValue.isEmpty { parts["files"] = filesValue }
        return parts
    }
}

extension CloudflareContracts12.Accounts.Ai.Tomarkdown.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Tomarkdown.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var format: String
        @Named("mimeType")
        public var mimeType: String
        public var name: String
        public var tokens: String

        public init(data: String, format: String, mimeType: String, name: String, tokens: String) {
            self.data = data
            self.format = format
            self.mimeType = mimeType
            self.name = name
            self.tokens = tokens
        }
    }
}
