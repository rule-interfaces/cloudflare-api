public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_9
import Coder_Macros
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

extension CloudflareContracts10.Accounts.Workers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scripts: Scripts.Interface, Sendable {
        public protocol Interface {
            var content: CloudflareContracts10.Accounts.Workers.Scripts.Content { get }
            var deployments: CloudflareContracts10.Accounts.Workers.Scripts.Deployments { get }
            var schedules: CloudflareContracts10.Accounts.Workers.Scripts.Schedules { get }
            var scriptSettings: CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings { get }
            var secrets: CloudflareContracts10.Accounts.Workers.Scripts.Secrets { get }
            var secretsBulk: CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk { get }
            var settings: CloudflareContracts10.Accounts.Workers.Scripts.Settings { get }
            var subdomain: CloudflareContracts10.Accounts.Workers.Scripts.Subdomain { get }
            var tails: CloudflareContracts10.Accounts.Workers.Scripts.Tails { get }
            var usageModel: CloudflareContracts10.Accounts.Workers.Scripts.UsageModel { get }
            var versions: CloudflareContracts10.Accounts.Workers.Scripts.Versions { get }
            func list(accountId: String, _ query: CloudflareContracts10.Accounts.Workers.Scripts.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.WorkersScriptResponseCollection
            func get(accountId: String, scriptName: String) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Byte]?>
            func replace(
                accountId: String,
                scriptName: String,
                _ query: CloudflareContracts10.Accounts.Workers.Scripts.Request.ReplaceQuery,
                _ request: CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Reply.Replace
            func delete(
                accountId: String,
                scriptName: String,
                _ query: CloudflareContracts10.Accounts.Workers.Scripts.Request.DeleteQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseNullResult
            func assetsUploadSession(
                accountId: String,
                scriptName: String,
                _ request: CloudflareContracts10.Accounts.Workers.Scripts.Request.AssetsUploadSession
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersCreateAssetsUploadSessionResponse
            func replaceJavascript(
                accountId: String,
                scriptName: String,
                _ query: CloudflareContracts10.Accounts.Workers.Scripts.Request.ReplaceJavascriptQuery,
                _ request: [Byte]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Reply.ReplaceJavascript
            func replaceJavascriptScriptName(
                accountId: String,
                scriptName: String,
                _ query: CloudflareContracts10.Accounts.Workers.Scripts.Request.ReplaceJavascriptScriptNameQuery,
                _ request: [Byte]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Reply.ReplaceJavascriptScriptName
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers.Scripts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Scripts.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersScriptResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersScriptResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/javascript"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.Octets>>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.Octets(type: "application", subtype: "javascript"))), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Scripts.Request.ReplaceQuery.self)
        HTTP.Body.multipart(CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Scripts.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Scripts.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Scripts.Request.DeleteQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersApiResponseNullResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersApiResponseNullResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.AssetsUploadSession: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "assets-upload-session"
        HTTP.Body.json(CloudflareContracts10.Accounts.Workers.Scripts.Request.AssetsUploadSession.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersCreateAssetsUploadSessionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersCreateAssetsUploadSessionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.ReplaceJavascript: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Content-Type"), .init(unchecked: "application/javascript"))
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Scripts.Request.ReplaceJavascriptQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "javascript"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Scripts.Reply.ReplaceJavascript.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Scripts.Reply.ReplaceJavascript.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.ReplaceJavascriptScriptName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Content-Type"), .init(unchecked: "text/javascript"))
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Scripts.Request.ReplaceJavascriptScriptNameQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "text", subtype: "javascript"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Scripts.Reply.ReplaceJavascriptScriptName.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Scripts.Reply.ReplaceJavascriptScriptName.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var tags: String?

        public init(tags: String? = nil) {
            self.tags = tags
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var bindingsInherit: String?

        public init(bindingsInherit: String? = nil) {
            self.bindingsInherit = bindingsInherit
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var metadata: Cloudflare.Encoded<CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace.Values.Metadata>
        public var filesValue: [HTTP.Body.Multipart.File]

        @inline(never)
        public init(metadata: Cloudflare.Encoded<CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace.Values.Metadata>, filesValue: [HTTP.Body.Multipart.File] = []) {
            self.metadata = metadata
            self.filesValue = filesValue
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssetsUploadSession: Hashable, Sendable, JSON.Coded {
        public var manifest: [String: Cloudflare.WorkersManifestValue]

        public init(manifest: [String: Cloudflare.WorkersManifestValue]) {
            self.manifest = manifest
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceJavascriptQuery: Hashable, Sendable, Form.Coded {
        public var bindingsInherit: String?

        public init(bindingsInherit: String? = nil) {
            self.bindingsInherit = bindingsInherit
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceJavascriptScriptNameQuery: Hashable, Sendable, Form.Coded {
        public var bindingsInherit: String?

        public init(bindingsInherit: String? = nil) {
            self.bindingsInherit = bindingsInherit
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts {
    public enum Reply {}
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Scripts.Reply.Replace.Success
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
            success: CloudflareContracts10.Accounts.Workers.Scripts.Reply.Replace.Success,
            result: Cloudflare.WorkersScriptResponseUpload
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceJavascript: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Scripts.Reply.ReplaceJavascript.Success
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
            success: CloudflareContracts10.Accounts.Workers.Scripts.Reply.ReplaceJavascript.Success,
            result: Cloudflare.WorkersScriptResponseUpload
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceJavascriptScriptName: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Scripts.Reply.ReplaceJavascriptScriptName.Success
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
            success: CloudflareContracts10.Accounts.Workers.Scripts.Reply.ReplaceJavascriptScriptName.Success,
            result: Cloudflare.WorkersScriptResponseUpload
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace.Values.Metadata.CodeUpdateStrategy {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .workersCodeUpdateStrategy(try Cloudflare.WorkersCodeUpdateStrategy.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workersCodeUpdateStrategy(let value): try Cloudflare.WorkersCodeUpdateStrategy.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace.Values.Metadata.Migrations {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .workersSingleStepMigrations(try Cloudflare.WorkersSingleStepMigrations.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .workersMultipleStepMigrations(try Cloudflare.WorkersMultipleStepMigrations.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workersSingleStepMigrations(let value): try Cloudflare.WorkersSingleStepMigrations.coder.json(value)
                case .workersMultipleStepMigrations(let value): try Cloudflare.WorkersMultipleStepMigrations.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace.Values.Metadata.UsageModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "bundled": .bundled
            case "unbound": .unbound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .bundled: "bundled"
        case .unbound: "unbound"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace.Values.Metadata {
    public enum CodeUpdateStrategy: Hashable, Sendable, JSON.Coded {
        indirect case workersCodeUpdateStrategy(Cloudflare.WorkersCodeUpdateStrategy)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace.Values.Metadata {
    public enum Migrations: Hashable, Sendable, JSON.Coded {
        indirect case workersSingleStepMigrations(Cloudflare.WorkersSingleStepMigrations)
        indirect case workersMultipleStepMigrations(Cloudflare.WorkersMultipleStepMigrations)
        case other(JSON)
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace.Values.Metadata {
    public enum UsageModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case bundled
        case unbound
        case other(String)
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace.Values.Metadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Annotations: Hashable, Sendable, JSON.Coded {
        @Named("workers/message")
        public var workersMessage: String?
        @Named("workers/tag")
        public var workersTag: String?

        public init(workersMessage: String? = nil, workersTag: String? = nil) {
            self.workersMessage = workersMessage
            self.workersTag = workersTag
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace.Values {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var assets: Cloudflare.WorkersAssets2?
        public var bindings: [Cloudflare.WorkersBindingItem]?
        public var bodyPart: String?
        public var cacheOptions: Cloudflare.WorkersCacheOptions?
        public var codeUpdateStrategy: CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace.Values.Metadata.CodeUpdateStrategy?
        public var compatibilityDate: String?
        public var compatibilityFlags: [String]?
        public var exports: [String: Cloudflare.WorkersExportConfig]?
        public var exportsReconciliation: Cloudflare.WorkersExportsReconciliationResult?
        public var keepAssets: Bool?
        public var keepBindings: [String]?
        public var limits: Cloudflare.WorkersLimits?
        public var logpush: Bool?
        public var mainModule: String?
        public var migrations: CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace.Values.Metadata.Migrations?
        public var observability: Cloudflare.WorkersObservability2?
        public var packageDependencies: [Cloudflare.PackageDependencies]?
        public var placement: Cloudflare.WorkersPlacementInfo?
        public var tags: [String]?
        public var tailConsumers: [Cloudflare.WorkersTailConsumersScript]?
        public var usageModel: CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace.Values.Metadata.UsageModel?
        public var annotations: CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace.Values.Metadata.Annotations?

        @inline(never)
        public init(
            assets: Cloudflare.WorkersAssets2? = nil,
            bindings: [Cloudflare.WorkersBindingItem]? = nil,
            bodyPart: String? = nil,
            cacheOptions: Cloudflare.WorkersCacheOptions? = nil,
            codeUpdateStrategy: CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace.Values.Metadata.CodeUpdateStrategy? = nil,
            compatibilityDate: String? = nil,
            compatibilityFlags: [String]? = nil,
            exports: [String: Cloudflare.WorkersExportConfig]? = nil,
            exportsReconciliation: Cloudflare.WorkersExportsReconciliationResult? = nil,
            keepAssets: Bool? = nil,
            keepBindings: [String]? = nil,
            limits: Cloudflare.WorkersLimits? = nil,
            logpush: Bool? = nil,
            mainModule: String? = nil,
            migrations: CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace.Values.Metadata.Migrations? = nil,
            observability: Cloudflare.WorkersObservability2? = nil,
            packageDependencies: [Cloudflare.PackageDependencies]? = nil,
            placement: Cloudflare.WorkersPlacementInfo? = nil,
            tags: [String]? = nil,
            tailConsumers: [Cloudflare.WorkersTailConsumersScript]? = nil,
            usageModel: CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace.Values.Metadata.UsageModel? = nil,
            annotations: CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace.Values.Metadata.Annotations? = nil
        ) {
            self.assets = assets
            self.bindings = bindings
            self.bodyPart = bodyPart
            self.cacheOptions = cacheOptions
            self.codeUpdateStrategy = codeUpdateStrategy
            self.compatibilityDate = compatibilityDate
            self.compatibilityFlags = compatibilityFlags
            self.exports = exports
            self.exportsReconciliation = exportsReconciliation
            self.keepAssets = keepAssets
            self.keepBindings = keepBindings
            self.limits = limits
            self.logpush = logpush
            self.mainModule = mainModule
            self.migrations = migrations
            self.observability = observability
            self.packageDependencies = packageDependencies
            self.placement = placement
            self.tags = tags
            self.tailConsumers = tailConsumers
            self.usageModel = usageModel
            self.annotations = annotations
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace {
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

extension CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var metadata: Cloudflare.Encoded<CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace.Values.Metadata>

        @inline(never)
        public init(metadata: Cloudflare.Encoded<CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace.Values.Metadata>) {
            self.metadata = metadata
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Reply.Replace.Success {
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

extension CloudflareContracts10.Accounts.Workers.Scripts.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Reply.ReplaceJavascript.Success {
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

extension CloudflareContracts10.Accounts.Workers.Scripts.Reply.ReplaceJavascript {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Reply.ReplaceJavascriptScriptName.Success {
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

extension CloudflareContracts10.Accounts.Workers.Scripts.Reply.ReplaceJavascriptScriptName {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
