public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scripts: Scripts.Interface, Sendable {
        public protocol Interface {
            var bindings: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Bindings { get }
            var content: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content { get }
            var secrets: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets { get }
            var secretsBulk: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk { get }
            var settings: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings { get }
            var tags: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags { get }
            func list(
                accountId: String,
                dispatchNamespace: String,
                _ query: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.List
            func delete(
                accountId: String,
                dispatchNamespace: String,
                _ query: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.DeleteAccountIdDispatchNamespaceQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersNamespaceScriptDeleteBulkResponse
            func get(accountId: String, dispatchNamespace: String, scriptName: String) async throws(Cloudflare.Failure) -> Cloudflare.WorkersNamespaceScriptResponseSingle
            func replace(
                accountId: String,
                dispatchNamespace: String,
                scriptName: String,
                _ query: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.ReplaceQuery,
                _ request: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.Replace
            func delete(
                accountId: String,
                dispatchNamespace: String,
                scriptName: String,
                _ query: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.DeleteAccountIdDispatchNamespaceScriptNameQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseNullResult
            func assetsUploadSession(
                accountId: String,
                dispatchNamespace: String,
                scriptName: String,
                _ request: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.AssetsUploadSession
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersCreateAssetsUploadSessionResponse
            func replaceJavascript(
                accountId: String,
                dispatchNamespace: String,
                scriptName: String,
                _ query: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.ReplaceJavascriptQuery,
                _ request: [Byte]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.ReplaceJavascript
            func replaceJavascriptScriptName(
                accountId: String,
                dispatchNamespace: String,
                scriptName: String,
                _ query: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.ReplaceJavascriptScriptNameQuery,
                _ request: [Byte]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.ReplaceJavascriptScriptName
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        "scripts"
        HTTP.Query.form(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.DeleteAccountIdDispatchNamespaceQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        "scripts"
        HTTP.Query.form(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.DeleteAccountIdDispatchNamespaceQuery.self)
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        "scripts"
        \.scriptName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersNamespaceScriptResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersNamespaceScriptResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        "scripts"
        \.scriptName
        HTTP.Query.form(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.ReplaceQuery.self)
        HTTP.Body.multipart(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.DeleteAccountIdDispatchNamespaceScriptName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        "scripts"
        \.scriptName
        HTTP.Query.form(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.DeleteAccountIdDispatchNamespaceScriptNameQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersApiResponseNullResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersApiResponseNullResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.AssetsUploadSession: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        "scripts"
        \.scriptName
        "assets-upload-session"
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.AssetsUploadSession.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersCreateAssetsUploadSessionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersCreateAssetsUploadSessionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.ReplaceJavascript: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        "scripts"
        \.scriptName
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Content-Type"), .init(unchecked: "application/javascript"))
        HTTP.Query.form(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.ReplaceJavascriptQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "javascript"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.ReplaceJavascript.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.ReplaceJavascript.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.ReplaceJavascriptScriptName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        "scripts"
        \.scriptName
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Content-Type"), .init(unchecked: "text/javascript"))
        HTTP.Query.form(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.ReplaceJavascriptScriptNameQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "text", subtype: "javascript"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.ReplaceJavascriptScriptName.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.ReplaceJavascriptScriptName.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var tags: String?

        public init(tags: String? = nil) {
            self.tags = tags
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteAccountIdDispatchNamespaceQuery: Hashable, Sendable, Form.Coded {
        public var tags: String
        public var limit: Int64?

        public init(tags: String, limit: Int64? = nil) {
            self.tags = tags
            self.limit = limit
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var bindingsInherit: String?

        public init(bindingsInherit: String? = nil) {
            self.bindingsInherit = bindingsInherit
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var metadata: Cloudflare.Encoded<Cloudflare.WorkersMultipartScriptMetadata>
        public var filesValue: [HTTP.Body.Multipart.File]

        @inline(never)
        public init(metadata: Cloudflare.Encoded<Cloudflare.WorkersMultipartScriptMetadata>, filesValue: [HTTP.Body.Multipart.File] = []) {
            self.metadata = metadata
            self.filesValue = filesValue
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteAccountIdDispatchNamespaceScriptNameQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssetsUploadSession: Hashable, Sendable, JSON.Coded {
        public var manifest: [String: Cloudflare.WorkersManifestValue]

        public init(manifest: [String: Cloudflare.WorkersManifestValue]) {
            self.manifest = manifest
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceJavascriptQuery: Hashable, Sendable, Form.Coded {
        public var bindingsInherit: String?

        public init(bindingsInherit: String? = nil) {
            self.bindingsInherit = bindingsInherit
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceJavascriptScriptNameQuery: Hashable, Sendable, Form.Coded {
        public var bindingsInherit: String?

        public init(bindingsInherit: String? = nil) {
            self.bindingsInherit = bindingsInherit
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.List.Success
        public var result: [Cloudflare.WorkersNamespaceScriptResponse]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.WorkersNamespaceScriptResponse]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.List.Success,
            result: [Cloudflare.WorkersNamespaceScriptResponse]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.Replace.Success
        public var result: Cloudflare.WorkersScriptResponseUpload

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersScriptResponseUpload) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.Replace.Success,
            result: Cloudflare.WorkersScriptResponseUpload
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceJavascript: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.ReplaceJavascript.Success
        public var result: Cloudflare.WorkersScriptResponseUpload

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersScriptResponseUpload) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.ReplaceJavascript.Success,
            result: Cloudflare.WorkersScriptResponseUpload
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceJavascriptScriptName: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.ReplaceJavascriptScriptName.Success
        public var result: Cloudflare.WorkersScriptResponseUpload

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersScriptResponseUpload) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.ReplaceJavascriptScriptName.Success,
            result: Cloudflare.WorkersScriptResponseUpload
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.List.Success {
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

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(metadata: values.metadata, filesValue: files["files"] ?? [])
    }

    public var values: Values { .init(metadata: metadata) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        if !filesValue.isEmpty { parts["files"] = filesValue }
        return parts
    }

    public static var contentTypes: [String: String] { ["metadata": "application/json"] }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var metadata: Cloudflare.Encoded<Cloudflare.WorkersMultipartScriptMetadata>

        @inline(never)
        public init(metadata: Cloudflare.Encoded<Cloudflare.WorkersMultipartScriptMetadata>) {
            self.metadata = metadata
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.Replace.Success {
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

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.ReplaceJavascript.Success {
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

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.ReplaceJavascript {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.ReplaceJavascriptScriptName.Success {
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

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.ReplaceJavascriptScriptName {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
