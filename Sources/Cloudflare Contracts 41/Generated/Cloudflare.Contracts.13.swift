public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_4
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts41.Zones.Snippets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String, snippetName: String) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts41.Zones.Snippets.Content.Reply.GetHeaders, [Byte]>
        }
    }
}

extension CloudflareContracts41.Zones.Snippets.Content: HTTP.Interface {}

extension CloudflareContracts41.Zones.Snippets.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "snippets"
        \.snippetName
        "content"
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts41.Zones.Snippets.Content.Reply.GetHeaders>, HTTP.Reply.Octets>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts41.Zones.Snippets.Content.Reply.GetHeaders.self), HTTP.Reply.Octets()), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts41.Zones.Snippets.Content {
    public enum Reply {}
}

extension CloudflareContracts41.Zones.Snippets.Content.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var contentType: String
        public var cfEntrypoint: String?

        public init(contentType: String, cfEntrypoint: String? = nil) {
            self.contentType = contentType
            self.cfEntrypoint = cfEntrypoint
        }
    }
}

extension CloudflareContracts41.Zones.Snippets.Content.Reply.GetHeaders {
    public static var names: [String] { ["cf-entrypoint", "Content-Type"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentType: values.contentType, cfEntrypoint: values.cfEntrypoint)
    }

    public var values: Values { .init(contentType: contentType, cfEntrypoint: cfEntrypoint) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts41.Zones.Snippets.Content.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Type")
        public var contentType: String
        @Named("cf-entrypoint")
        public var cfEntrypoint: String?

        public init(contentType: String, cfEntrypoint: String? = nil) {
            self.contentType = contentType
            self.cfEntrypoint = cfEntrypoint
        }
    }
}

extension CloudflareContracts41.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snippets: Snippets.Interface, Sendable {
        public protocol Interface {
            var snippetRules: CloudflareContracts41.Zones.Snippets.SnippetRules { get }
            var content: CloudflareContracts41.Zones.Snippets.Content { get }
            func list(zoneId: String, _ query: CloudflareContracts41.Zones.Snippets.Request.ListQuery) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Snippets.Reply.List
            func get(zoneId: String, snippetName: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Snippets.Reply.Get
            func replace(
                zoneId: String,
                snippetName: String,
                _ request: CloudflareContracts41.Zones.Snippets.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Snippets.Reply.Replace
            func delete(zoneId: String, snippetName: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Snippets.Reply.Delete
        }
    }
}

extension CloudflareContracts41.Zones.Snippets: HTTP.Interface {}

extension CloudflareContracts41.Zones.Snippets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "snippets"
        HTTP.Query.form(CloudflareContracts41.Zones.Snippets.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Snippets.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Snippets.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Snippets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/zones/{}/snippets/snippet_rules")
        "client/v4/zones"
        \.zoneId
        "snippets"
        \.snippetName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Snippets.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Snippets.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Snippets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/zones/{}/snippets/snippet_rules")
        "client/v4/zones"
        \.zoneId
        "snippets"
        \.snippetName
        HTTP.Body.multipart(CloudflareContracts41.Zones.Snippets.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Snippets.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Snippets.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Snippets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/zones/{}/snippets/snippet_rules")
        "client/v4/zones"
        \.zoneId
        "snippets"
        \.snippetName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Snippets.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Snippets.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Snippets {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Snippets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts41.Zones.Snippets.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var metadata: Cloudflare.Encoded<CloudflareContracts41.Zones.Snippets.Request.Replace.Values.Metadata>
        public var additional: [String: [String]]

        public init(metadata: Cloudflare.Encoded<CloudflareContracts41.Zones.Snippets.Request.Replace.Values.Metadata>, additional: [String: [String]] = [:]) {
            self.metadata = metadata
            self.additional = additional
        }
    }
}

extension CloudflareContracts41.Zones.Snippets {
    public enum Reply {}
}

extension CloudflareContracts41.Zones.Snippets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.SnippetsMessage]
        public let success: CloudflareContracts41.Zones.Snippets.Reply.List.Success
        public var result: [Cloudflare.SnippetsSnippet]
        public var resultInfo: Cloudflare.SnippetsResultInfo?

        public init(errors: [JSON], messages: [Cloudflare.SnippetsMessage], result: [Cloudflare.SnippetsSnippet], resultInfo: Cloudflare.SnippetsResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [JSON],
            messages: [Cloudflare.SnippetsMessage],
            success: CloudflareContracts41.Zones.Snippets.Reply.List.Success,
            result: [Cloudflare.SnippetsSnippet],
            resultInfo: Cloudflare.SnippetsResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts41.Zones.Snippets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.SnippetsMessage]
        public let success: CloudflareContracts41.Zones.Snippets.Reply.Get.Success
        public var result: Cloudflare.SnippetsSnippet

        public init(errors: [JSON], messages: [Cloudflare.SnippetsMessage], result: Cloudflare.SnippetsSnippet) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [JSON], messages: [Cloudflare.SnippetsMessage], success: CloudflareContracts41.Zones.Snippets.Reply.Get.Success, result: Cloudflare.SnippetsSnippet) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Snippets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.SnippetsMessage]
        public let success: CloudflareContracts41.Zones.Snippets.Reply.Replace.Success
        public var result: Cloudflare.SnippetsSnippet

        public init(errors: [JSON], messages: [Cloudflare.SnippetsMessage], result: Cloudflare.SnippetsSnippet) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [JSON], messages: [Cloudflare.SnippetsMessage], success: CloudflareContracts41.Zones.Snippets.Reply.Replace.Success, result: Cloudflare.SnippetsSnippet) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Snippets.Reply {
    @Coded(keys: .snake)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.SnippetsMessage]
        public let success: CloudflareContracts41.Zones.Snippets.Reply.Delete.Success
        public var result: JSON?

        public init(errors: [JSON], messages: [Cloudflare.SnippetsMessage], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [JSON], messages: [Cloudflare.SnippetsMessage], success: CloudflareContracts41.Zones.Snippets.Reply.Delete.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Snippets.Reply.List.Success {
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

extension CloudflareContracts41.Zones.Snippets.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts41.Zones.Snippets.Reply.Get.Success {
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

extension CloudflareContracts41.Zones.Snippets.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts41.Zones.Snippets.Request.Replace.Values {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var mainModule: String

        public init(mainModule: String) {
            self.mainModule = mainModule
        }
    }
}

extension CloudflareContracts41.Zones.Snippets.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(metadata: values.metadata, additional: values.additional)
    }

    public var values: Values { .init(metadata: metadata, additional: additional) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }

    public static var contentTypes: [String: String] { ["metadata": "application/json"] }
}

extension CloudflareContracts41.Zones.Snippets.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var metadata: Cloudflare.Encoded<CloudflareContracts41.Zones.Snippets.Request.Replace.Values.Metadata>
        @Remaining
        public var additional: [String: [String]]

        public init(metadata: Cloudflare.Encoded<CloudflareContracts41.Zones.Snippets.Request.Replace.Values.Metadata>, additional: [String: [String]] = [:]) {
            self.metadata = metadata
            self.additional = additional
        }
    }
}

extension CloudflareContracts41.Zones.Snippets.Reply.Replace.Success {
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

extension CloudflareContracts41.Zones.Snippets.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts41.Zones.Snippets.Reply.Delete.Success {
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

extension CloudflareContracts41.Zones.Snippets.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
