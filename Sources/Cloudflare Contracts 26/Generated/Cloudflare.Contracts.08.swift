public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_4
public import Cloudflare_Types_8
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

extension CloudflareContracts26.Accounts.Rulesets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                rulesetId: String,
                _ query: CloudflareContracts26.Accounts.Rulesets.Rules.Request.CreateQuery,
                _ request: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create
            func update(
                accountId: String,
                rulesetId: String,
                ruleId: String,
                _ query: CloudflareContracts26.Accounts.Rulesets.Rules.Request.UpdateQuery,
                _ request: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update
            func delete(
                accountId: String,
                rulesetId: String,
                ruleId: String,
                _ query: CloudflareContracts26.Accounts.Rulesets.Rules.Request.DeleteQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules: HTTP.Interface {}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "rulesets"
        \.rulesetId
        "rules"
        HTTP.Query.form(CloudflareContracts26.Accounts.Rulesets.Rules.Request.CreateQuery.self)
        HTTP.Body.json(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "rulesets"
        \.rulesetId
        "rules"
        \.ruleId
        HTTP.Query.form(CloudflareContracts26.Accounts.Rulesets.Rules.Request.UpdateQuery.self)
        HTTP.Body.json(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "rulesets"
        \.rulesetId
        "rules"
        \.ruleId
        HTTP.Query.form(CloudflareContracts26.Accounts.Rulesets.Rules.Request.DeleteQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules {
    public enum Request {}
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var dryRun: Bool?

        public init(dryRun: Bool? = nil) {
            self.dryRun = dryRun
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var version: String
        public var position: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.Position?
        public var action: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.Action?
        public var actionParameters: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters?
        public var categories: [String]?
        public var description: String?
        public var enabled: Bool?
        public var exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck?
        public var expression: String?
        public var id: String?
        public var logging: Cloudflare.RulesetsRuleLogging?
        public var ratelimit: Cloudflare.RulesetsRuleRatelimit?
        public var ref: String?

        public init(
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            version: String,
            position: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.Position? = nil,
            action: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.Action? = nil,
            actionParameters: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters? = nil,
            categories: [String]? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck? = nil,
            expression: String? = nil,
            id: String? = nil,
            logging: Cloudflare.RulesetsRuleLogging? = nil,
            ratelimit: Cloudflare.RulesetsRuleRatelimit? = nil,
            ref: String? = nil
        ) {
            self.lastUpdated = lastUpdated
            self.version = version
            self.position = position
            self.action = action
            self.actionParameters = actionParameters
            self.categories = categories
            self.description = description
            self.enabled = enabled
            self.exposedCredentialCheck = exposedCredentialCheck
            self.expression = expression
            self.id = id
            self.logging = logging
            self.ratelimit = ratelimit
            self.ref = ref
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var dryRun: Bool?

        public init(dryRun: Bool? = nil) {
            self.dryRun = dryRun
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var version: String
        public var position: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.Position?
        public var action: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.Action?
        public var actionParameters: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters?
        public var categories: [String]?
        public var description: String?
        public var enabled: Bool?
        public var exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck?
        public var expression: String?
        public var id: String?
        public var logging: Cloudflare.RulesetsRuleLogging?
        public var ratelimit: Cloudflare.RulesetsRuleRatelimit?
        public var ref: String?

        public init(
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            version: String,
            position: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.Position? = nil,
            action: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.Action? = nil,
            actionParameters: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters? = nil,
            categories: [String]? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck? = nil,
            expression: String? = nil,
            id: String? = nil,
            logging: Cloudflare.RulesetsRuleLogging? = nil,
            ratelimit: Cloudflare.RulesetsRuleRatelimit? = nil,
            ref: String? = nil
        ) {
            self.lastUpdated = lastUpdated
            self.version = version
            self.position = position
            self.action = action
            self.actionParameters = actionParameters
            self.categories = categories
            self.description = description
            self.enabled = enabled
            self.exposedCredentialCheck = exposedCredentialCheck
            self.expression = expression
            self.id = id
            self.logging = logging
            self.ratelimit = ratelimit
            self.ref = ref
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var dryRun: Bool?

        public init(dryRun: Bool? = nil) {
            self.dryRun = dryRun
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules {
    public enum Reply {}
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RulesetsMessage]
        public var messages: [Cloudflare.RulesetsMessage]
        public var result: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create.Result
        public let success: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create.Success

        public init(errors: [Cloudflare.RulesetsMessage], messages: [Cloudflare.RulesetsMessage], result: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RulesetsMessage],
            messages: [Cloudflare.RulesetsMessage],
            result: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create.Result,
            success: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RulesetsMessage]
        public var messages: [Cloudflare.RulesetsMessage]
        public var result: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update.Result
        public let success: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update.Success

        public init(errors: [Cloudflare.RulesetsMessage], messages: [Cloudflare.RulesetsMessage], result: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RulesetsMessage],
            messages: [Cloudflare.RulesetsMessage],
            result: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update.Result,
            success: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RulesetsMessage]
        public var messages: [Cloudflare.RulesetsMessage]
        public var result: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete.Result
        public let success: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete.Success

        public init(errors: [Cloudflare.RulesetsMessage], messages: [Cloudflare.RulesetsMessage], result: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RulesetsMessage],
            messages: [Cloudflare.RulesetsMessage],
            result: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete.Result,
            success: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.Position {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .before(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.Position.Before.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .after(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.Position.After.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .index(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.Position.Index.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .before(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.Position.Before.coder.json(value)
                case .after(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.Position.After.coder.json(value)
                case .index(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.Position.Index.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.Position {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Before: Hashable, Sendable, JSON.Coded {
        public var before: String?

        public init(before: String? = nil) {
            self.before = before
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.Position {
    @Coded(keys: .snake, nulls: .omitted)
    public struct After: Hashable, Sendable, JSON.Coded {
        public var after: String?

        public init(after: String? = nil) {
            self.after = after
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.Position {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Index: Hashable, Sendable, JSON.Coded {
        public var index: Int64?

        public init(index: Int64? = nil) {
            self.index = index
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "challenge": .challenge
            case "compress_response": .compressResponse
            case "ddos_dynamic": .ddosDynamic
            case "execute": .execute
            case "force_connection_close": .forceConnectionClose
            case "js_challenge": .jsChallenge
            case "log": .log
            case "log_custom_field": .logCustomField
            case "managed_challenge": .managedChallenge
            case "redirect": .redirect
            case "rewrite": .rewrite
            case "route": .route
            case "score": .score
            case "serve_error": .serveError
            case "set_cache_control": .setCacheControl
            case "set_cache_settings": .setCacheSettings
            case "set_cache_tags": .setCacheTags
            case "set_config": .setConfig
            case "skip": .skip
            case "transform_response_html": .transformResponseHtml
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .challenge: "challenge"
        case .compressResponse: "compress_response"
        case .ddosDynamic: "ddos_dynamic"
        case .execute: "execute"
        case .forceConnectionClose: "force_connection_close"
        case .jsChallenge: "js_challenge"
        case .log: "log"
        case .logCustomField: "log_custom_field"
        case .managedChallenge: "managed_challenge"
        case .redirect: "redirect"
        case .rewrite: "rewrite"
        case .route: "route"
        case .score: "score"
        case .serveError: "serve_error"
        case .setCacheControl: "set_cache_control"
        case .setCacheSettings: "set_cache_settings"
        case .setCacheTags: "set_cache_tags"
        case .setConfig: "set_config"
        case .skip: "skip"
        case .transformResponseHtml: "transform_response_html"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Response {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseValue: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var contentType: String
        public var statusCode: Int64
        public var headers: [Cloudflare.RulesetsResponseHeader]?

        public init(content: String, contentType: String, statusCode: Int64, headers: [Cloudflare.RulesetsResponseHeader]? = nil) {
            self.content = content
            self.contentType = contentType
            self.statusCode = statusCode
            self.headers = headers
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Algorithms.AlgorithmsValue.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "auto": .auto
            case "default": .`default`
            case "gzip": .gzip
            case "brotli": .brotli
            case "zstd": .zstd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .auto: "auto"
        case .`default`: "default"
        case .gzip: "gzip"
        case .brotli: "brotli"
        case .zstd: "zstd"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Algorithms.AlgorithmsValue {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case `default`
        case gzip
        case brotli
        case zstd
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Algorithms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlgorithmsValue: Hashable, Sendable, JSON.Coded {
        public var name: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Algorithms.AlgorithmsValue.Name?

        public init(name: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Algorithms.AlgorithmsValue.Name? = nil) {
            self.name = name
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.CookieFields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CookieFieldsValue: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.CookieFields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RawResponseFields: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var preserveDuplicates: Bool?

        public init(name: String, preserveDuplicates: Bool? = nil) {
            self.name = name
            self.preserveDuplicates = preserveDuplicates
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.CookieFields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestFields: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.CookieFields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFields: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var preserveDuplicates: Bool?

        public init(name: String, preserveDuplicates: Bool? = nil) {
            self.name = name
            self.preserveDuplicates = preserveDuplicates
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.CookieFields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformedRequestFields: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.AddStaticHeader.Operation {
    public var description: String { rawValue }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.AddStaticHeader {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case add
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.AddDynamicHeader.Operation {
    public var description: String { rawValue }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.AddDynamicHeader {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case add
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.SetStaticHeader.Operation {
    public var description: String { rawValue }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.SetStaticHeader {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case set
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.SetDynamicHeader.Operation {
    public var description: String { rawValue }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.SetDynamicHeader {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case set
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.RemoveHeader.Operation {
    public var description: String { rawValue }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.RemoveHeader {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case remove
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["operation"] == .string("add") {
                    do throws(JSON.Error) {
                        return .addStaticHeader(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.AddStaticHeader.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["operation"] == .string("add") {
                    return .addDynamicHeader(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.AddDynamicHeader.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("set") {
                    do throws(JSON.Error) {
                        return .setStaticHeader(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.SetStaticHeader.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["operation"] == .string("set") {
                    return .setDynamicHeader(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.SetDynamicHeader.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("remove") {
                    return .removeHeader(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.RemoveHeader.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .addStaticHeader(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.AddStaticHeader.coder.json(value)
                case .addDynamicHeader(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.AddDynamicHeader.coder.json(value)
                case .setStaticHeader(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.SetStaticHeader.coder.json(value)
                case .setDynamicHeader(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.SetDynamicHeader.coder.json(value)
                case .removeHeader(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.RemoveHeader.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddStaticHeader: Hashable, Sendable, JSON.Coded {
        public let operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.AddStaticHeader.Operation
        public var value: String

        public init(value: String) {
            self.value = value
            self.operation = .add
        }

        private init(operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.AddStaticHeader.Operation, value: String) {
            self.operation = operation
            self.value = value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddDynamicHeader: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public let operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.AddDynamicHeader.Operation

        public init(expression: String) {
            self.expression = expression
            self.operation = .add
        }

        private init(expression: String, operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.AddDynamicHeader.Operation) {
            self.expression = expression
            self.operation = operation
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetStaticHeader: Hashable, Sendable, JSON.Coded {
        public let operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.SetStaticHeader.Operation
        public var value: String

        public init(value: String) {
            self.value = value
            self.operation = .set
        }

        private init(operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.SetStaticHeader.Operation, value: String) {
            self.operation = operation
            self.value = value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetDynamicHeader: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public let operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.SetDynamicHeader.Operation

        public init(expression: String) {
            self.expression = expression
            self.operation = .set
        }

        private init(expression: String, operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.SetDynamicHeader.Operation) {
            self.expression = expression
            self.operation = operation
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveHeader: Hashable, Sendable, JSON.Coded {
        public let operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.RemoveHeader.Operation

        public init() {
            self.operation = .remove
        }

        private init(operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.RemoveHeader.Operation) {
            self.operation = operation
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri {
    public enum Headers: Hashable, Sendable, JSON.Coded {
        indirect case addStaticHeader(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.AddStaticHeader)
        indirect case addDynamicHeader(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.AddDynamicHeader)
        indirect case setStaticHeader(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.SetStaticHeader)
        indirect case setDynamicHeader(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.SetDynamicHeader)
        indirect case removeHeader(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers.RemoveHeader)
        case other(JSON)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.ContentType.ContentTypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "application/json": .applicationJson
            case "text/html": .textHtml
            case "text/plain": .textPlain
            case "text/xml": .textXml
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .applicationJson: "application/json"
        case .textHtml: "text/html"
        case .textPlain: "text/plain"
        case .textXml: "text/xml"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.ContentType {
    public enum ContentTypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case applicationJson
        case textHtml
        case textPlain
        case textXml
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.AddCacheTagsValues.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.AddCacheTagsValues {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.AddCacheTagsExpression.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.AddCacheTagsExpression {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.RemoveCacheTagsValues.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.RemoveCacheTagsValues {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.RemoveCacheTagsExpression.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.RemoveCacheTagsExpression {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.SetCacheTagsValues.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.SetCacheTagsValues {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.SetCacheTagsExpression.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.SetCacheTagsExpression {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any` {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["operation", "values"]) {
                    do throws(JSON.Error) {
                        return .addCacheTagsValues(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.AddCacheTagsValues.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["operation", "expression"]) {
                    do throws(JSON.Error) {
                        return .addCacheTagsExpression(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.AddCacheTagsExpression.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["operation", "values"]) {
                    do throws(JSON.Error) {
                        return .removeCacheTagsValues(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.RemoveCacheTagsValues.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["operation", "expression"]) {
                    do throws(JSON.Error) {
                        return .removeCacheTagsExpression(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.RemoveCacheTagsExpression.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["operation", "values"]) {
                    return .setCacheTagsValues(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.SetCacheTagsValues.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["operation", "expression"]) {
                    return .setCacheTagsExpression(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.SetCacheTagsExpression.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .addCacheTagsValues(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.AddCacheTagsValues.coder.json(value)
                case .addCacheTagsExpression(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.AddCacheTagsExpression.coder.json(value)
                case .removeCacheTagsValues(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.RemoveCacheTagsValues.coder.json(value)
                case .removeCacheTagsExpression(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.RemoveCacheTagsExpression.coder.json(value)
                case .setCacheTagsValues(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.SetCacheTagsValues.coder.json(value)
                case .setCacheTagsExpression(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.SetCacheTagsExpression.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddCacheTagsValues: Hashable, Sendable, JSON.Coded {
        public var operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.AddCacheTagsValues.Operation
        public var values: [String]

        public init(operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.AddCacheTagsValues.Operation, values: [String]) {
            self.operation = operation
            self.values = values
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddCacheTagsExpression: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.AddCacheTagsExpression.Operation

        public init(expression: String, operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.AddCacheTagsExpression.Operation) {
            self.expression = expression
            self.operation = operation
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveCacheTagsValues: Hashable, Sendable, JSON.Coded {
        public var operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.RemoveCacheTagsValues.Operation
        public var values: [String]

        public init(operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.RemoveCacheTagsValues.Operation, values: [String]) {
            self.operation = operation
            self.values = values
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveCacheTagsExpression: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.RemoveCacheTagsExpression.Operation

        public init(expression: String, operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.RemoveCacheTagsExpression.Operation) {
            self.expression = expression
            self.operation = operation
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetCacheTagsValues: Hashable, Sendable, JSON.Coded {
        public var operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.SetCacheTagsValues.Operation
        public var values: [String]

        public init(operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.SetCacheTagsValues.Operation, values: [String]) {
            self.operation = operation
            self.values = values
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetCacheTagsExpression: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.SetCacheTagsExpression.Operation

        public init(expression: String, operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.SetCacheTagsExpression.Operation) {
            self.expression = expression
            self.operation = operation
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AutomaticHttpsRewrites.Polish {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "lossless": .lossless
            case "lossy": .lossy
            case "webp": .webp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .lossless: "lossless"
        case .lossy: "lossy"
        case .webp: "webp"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AutomaticHttpsRewrites.RequestBodyBuffering {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "standard": .standard
            case "full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .standard: "standard"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AutomaticHttpsRewrites.ResponseBodyBuffering {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AutomaticHttpsRewrites.SecurityLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "essentially_off": .essentiallyOff
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "under_attack": .underAttack
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .essentiallyOff: "essentially_off"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .underAttack: "under_attack"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AutomaticHttpsRewrites.Ssl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "flexible": .flexible
            case "full": .full
            case "strict": .strict
            case "origin_pull": .originPull
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .flexible: "flexible"
        case .full: "full"
        case .strict: "strict"
        case .originPull: "origin_pull"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AutomaticHttpsRewrites {
    public enum Polish: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case lossless
        case lossy
        case webp
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AutomaticHttpsRewrites {
    public enum RequestBodyBuffering: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case standard
        case full
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AutomaticHttpsRewrites {
    public enum ResponseBodyBuffering: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case standard
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AutomaticHttpsRewrites {
    public enum SecurityLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case essentiallyOff
        case low
        case medium
        case high
        case underAttack
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AutomaticHttpsRewrites {
    public enum Ssl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case flexible
        case full
        case strict
        case originPull
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Current.Phases {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ddos_l4": .ddosL4
            case "ddos_l7": .ddosL7
            case "http_config_settings": .httpConfigSettings
            case "http_custom_errors": .httpCustomErrors
            case "http_log_custom_fields": .httpLogCustomFields
            case "http_ratelimit": .httpRatelimit
            case "http_request_cache_settings": .httpRequestCacheSettings
            case "http_request_dynamic_redirect": .httpRequestDynamicRedirect
            case "http_request_firewall_custom": .httpRequestFirewallCustom
            case "http_request_firewall_managed": .httpRequestFirewallManaged
            case "http_request_late_transform": .httpRequestLateTransform
            case "http_request_origin": .httpRequestOrigin
            case "http_request_redirect": .httpRequestRedirect
            case "http_request_sanitize": .httpRequestSanitize
            case "http_request_sbfm": .httpRequestSbfm
            case "http_request_transform": .httpRequestTransform
            case "http_response_cache_settings": .httpResponseCacheSettings
            case "http_response_compression": .httpResponseCompression
            case "http_response_firewall_custom": .httpResponseFirewallCustom
            case "http_response_firewall_managed": .httpResponseFirewallManaged
            case "http_response_headers_transform": .httpResponseHeadersTransform
            case "magic_transit": .magicTransit
            case "magic_transit_ids_managed": .magicTransitIdsManaged
            case "magic_transit_managed": .magicTransitManaged
            case "magic_transit_ratelimit": .magicTransitRatelimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ddosL4: "ddos_l4"
        case .ddosL7: "ddos_l7"
        case .httpConfigSettings: "http_config_settings"
        case .httpCustomErrors: "http_custom_errors"
        case .httpLogCustomFields: "http_log_custom_fields"
        case .httpRatelimit: "http_ratelimit"
        case .httpRequestCacheSettings: "http_request_cache_settings"
        case .httpRequestDynamicRedirect: "http_request_dynamic_redirect"
        case .httpRequestFirewallCustom: "http_request_firewall_custom"
        case .httpRequestFirewallManaged: "http_request_firewall_managed"
        case .httpRequestLateTransform: "http_request_late_transform"
        case .httpRequestOrigin: "http_request_origin"
        case .httpRequestRedirect: "http_request_redirect"
        case .httpRequestSanitize: "http_request_sanitize"
        case .httpRequestSbfm: "http_request_sbfm"
        case .httpRequestTransform: "http_request_transform"
        case .httpResponseCacheSettings: "http_response_cache_settings"
        case .httpResponseCompression: "http_response_compression"
        case .httpResponseFirewallCustom: "http_response_firewall_custom"
        case .httpResponseFirewallManaged: "http_response_firewall_managed"
        case .httpResponseHeadersTransform: "http_response_headers_transform"
        case .magicTransit: "magic_transit"
        case .magicTransitIdsManaged: "magic_transit_ids_managed"
        case .magicTransitManaged: "magic_transit_managed"
        case .magicTransitRatelimit: "magic_transit_ratelimit"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Current.Products {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bic": .bic
            case "hot": .hot
            case "rateLimit": .rateLimit
            case "securityLevel": .securityLevel
            case "uaBlock": .uaBlock
            case "waf": .waf
            case "zoneLockdown": .zoneLockdown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bic: "bic"
        case .hot: "hot"
        case .rateLimit: "rateLimit"
        case .securityLevel: "securityLevel"
        case .uaBlock: "uaBlock"
        case .waf: "waf"
        case .zoneLockdown: "zoneLockdown"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Current {
    public enum Phases: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ddosL4
        case ddosL7
        case httpConfigSettings
        case httpCustomErrors
        case httpLogCustomFields
        case httpRatelimit
        case httpRequestCacheSettings
        case httpRequestDynamicRedirect
        case httpRequestFirewallCustom
        case httpRequestFirewallManaged
        case httpRequestLateTransform
        case httpRequestOrigin
        case httpRequestRedirect
        case httpRequestSanitize
        case httpRequestSbfm
        case httpRequestTransform
        case httpResponseCacheSettings
        case httpResponseCompression
        case httpResponseFirewallCustom
        case httpResponseFirewallManaged
        case httpResponseHeadersTransform
        case magicTransit
        case magicTransitIdsManaged
        case magicTransitManaged
        case magicTransitRatelimit
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Current {
    public enum Products: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bic
        case hot
        case rateLimit
        case securityLevel
        case uaBlock
        case waf
        case zoneLockdown
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["algorithms"]) {
                    return .algorithms(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Algorithms.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["id"]) { return .id(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Id.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["increment"]) {
                    return .increment(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Increment.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["content_type"]) {
                    return .contentType(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.ContentType.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["link_maze"]) {
                    return .linkMaze(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.LinkMaze.coder.parse(json: json))
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .response(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Response.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .actionParameters(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .cookieFields(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.CookieFields.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .fromList(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.FromList.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .uri(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .hostHeader(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.HostHeader.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .immutable(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Immutable.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .additionalCacheablePorts(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AdditionalCacheablePorts.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .any(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .automaticHttpsRewrites(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AutomaticHttpsRewrites.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .current(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Current.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .response(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Response.coder.json(value)
                case .actionParameters(let value): try JSON.coder.json(value)
                case .algorithms(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Algorithms.coder.json(value)
                case .id(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Id.coder.json(value)
                case .cookieFields(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.CookieFields.coder.json(value)
                case .fromList(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.FromList.coder.json(value)
                case .uri(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.coder.json(value)
                case .hostHeader(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.HostHeader.coder.json(value)
                case .increment(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Increment.coder.json(value)
                case .contentType(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.ContentType.coder.json(value)
                case .immutable(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Immutable.coder.json(value)
                case .additionalCacheablePorts(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AdditionalCacheablePorts.coder.json(value)
                case .any(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.coder.json(value)
                case .automaticHttpsRewrites(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AutomaticHttpsRewrites.coder.json(value)
                case .current(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Current.coder.json(value)
                case .linkMaze(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.LinkMaze.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        public var response: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Response.ResponseValue?

        public init(response: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Response.ResponseValue? = nil) {
            self.response = response
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Algorithms: Hashable, Sendable, JSON.Coded {
        public var algorithms: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Algorithms.AlgorithmsValue]

        public init(algorithms: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Algorithms.AlgorithmsValue]) {
            self.algorithms = algorithms
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Id: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var matchedData: Cloudflare.RulesetsExecuteMatchedData?
        public var overrides: Cloudflare.RulesetsExecuteOverrides?

        public init(id: String, matchedData: Cloudflare.RulesetsExecuteMatchedData? = nil, overrides: Cloudflare.RulesetsExecuteOverrides? = nil) {
            self.id = id
            self.matchedData = matchedData
            self.overrides = overrides
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CookieFields: Hashable, Sendable, JSON.Coded {
        public var cookieFields: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.CookieFields.CookieFieldsValue]?
        public var rawResponseFields: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.CookieFields.RawResponseFields]?
        public var requestFields: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.CookieFields.RequestFields]?
        public var responseFields: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.CookieFields.ResponseFields]?
        public var transformedRequestFields: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.CookieFields.TransformedRequestFields]?

        public init(
            cookieFields: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.CookieFields.CookieFieldsValue]? = nil,
            rawResponseFields: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.CookieFields.RawResponseFields]? = nil,
            requestFields: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.CookieFields.RequestFields]? = nil,
            responseFields: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.CookieFields.ResponseFields]? = nil,
            transformedRequestFields: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.CookieFields.TransformedRequestFields]? = nil
        ) {
            self.cookieFields = cookieFields
            self.rawResponseFields = rawResponseFields
            self.requestFields = requestFields
            self.responseFields = responseFields
            self.transformedRequestFields = transformedRequestFields
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FromList: Hashable, Sendable, JSON.Coded {
        public var fromList: Cloudflare.RulesetsRedirectFromList?
        public var fromValue: Cloudflare.RulesetsRedirectFromValue?

        public init(fromList: Cloudflare.RulesetsRedirectFromList? = nil, fromValue: Cloudflare.RulesetsRedirectFromValue? = nil) {
            self.fromList = fromList
            self.fromValue = fromValue
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Uri: Hashable, Sendable, JSON.Coded {
        public var headers: [String: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers]?
        public var uri: Cloudflare.RulesetsRewriteUri?

        public init(headers: [String: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri.Headers]? = nil, uri: Cloudflare.RulesetsRewriteUri? = nil) {
            self.headers = headers
            self.uri = uri
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostHeader: Hashable, Sendable, JSON.Coded {
        public var hostHeader: String?
        public var origin: Cloudflare.RulesetsRouteOrigin?
        public var sni: Cloudflare.RulesetsRouteSNI?

        public init(hostHeader: String? = nil, origin: Cloudflare.RulesetsRouteOrigin? = nil, sni: Cloudflare.RulesetsRouteSNI? = nil) {
            self.hostHeader = hostHeader
            self.origin = origin
            self.sni = sni
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Increment: Hashable, Sendable, JSON.Coded {
        public var increment: Int64

        public init(increment: Int64) {
            self.increment = increment
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentType: Hashable, Sendable, JSON.Coded {
        public var contentType: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.ContentType.ContentTypeValue
        public var headers: [Cloudflare.RulesetsResponseHeader]?
        public var statusCode: Int64?
        public var content: String?
        public var assetName: String?

        public init(
            contentType: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.ContentType.ContentTypeValue,
            headers: [Cloudflare.RulesetsResponseHeader]? = nil,
            statusCode: Int64? = nil,
            content: String? = nil,
            assetName: String? = nil
        ) {
            self.contentType = contentType
            self.headers = headers
            self.statusCode = statusCode
            self.content = content
            self.assetName = assetName
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Immutable: Hashable, Sendable, JSON.Coded {
        public var immutable: Cloudflare.RulesetsSetCacheControlDirective?
        @Named("max-age")
        public var maxAge: Cloudflare.RulesetsSetCacheControlDirectiveWithValue?
        @Named("must-revalidate")
        public var mustRevalidate: Cloudflare.RulesetsSetCacheControlDirective?
        @Named("must-understand")
        public var mustUnderstand: Cloudflare.RulesetsSetCacheControlDirective?
        @Named("no-cache")
        public var noCache: Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers?
        @Named("no-store")
        public var noStore: Cloudflare.RulesetsSetCacheControlDirective?
        @Named("no-transform")
        public var noTransform: Cloudflare.RulesetsSetCacheControlDirective?
        public var `private`: Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers?
        @Named("proxy-revalidate")
        public var proxyRevalidate: Cloudflare.RulesetsSetCacheControlDirective?
        public var `public`: Cloudflare.RulesetsSetCacheControlDirective?
        @Named("s-maxage")
        public var sMaxage: Cloudflare.RulesetsSetCacheControlDirectiveWithValue?
        @Named("stale-if-error")
        public var staleIfError: Cloudflare.RulesetsSetCacheControlDirectiveWithValue?
        @Named("stale-while-revalidate")
        public var staleWhileRevalidate: Cloudflare.RulesetsSetCacheControlDirectiveWithValue?

        public init(
            immutable: Cloudflare.RulesetsSetCacheControlDirective? = nil,
            maxAge: Cloudflare.RulesetsSetCacheControlDirectiveWithValue? = nil,
            mustRevalidate: Cloudflare.RulesetsSetCacheControlDirective? = nil,
            mustUnderstand: Cloudflare.RulesetsSetCacheControlDirective? = nil,
            noCache: Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers? = nil,
            noStore: Cloudflare.RulesetsSetCacheControlDirective? = nil,
            noTransform: Cloudflare.RulesetsSetCacheControlDirective? = nil,
            private: Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers? = nil,
            proxyRevalidate: Cloudflare.RulesetsSetCacheControlDirective? = nil,
            public: Cloudflare.RulesetsSetCacheControlDirective? = nil,
            sMaxage: Cloudflare.RulesetsSetCacheControlDirectiveWithValue? = nil,
            staleIfError: Cloudflare.RulesetsSetCacheControlDirectiveWithValue? = nil,
            staleWhileRevalidate: Cloudflare.RulesetsSetCacheControlDirectiveWithValue? = nil
        ) {
            self.immutable = immutable
            self.maxAge = maxAge
            self.mustRevalidate = mustRevalidate
            self.mustUnderstand = mustUnderstand
            self.noCache = noCache
            self.noStore = noStore
            self.noTransform = noTransform
            self.`private` = `private`
            self.proxyRevalidate = proxyRevalidate
            self.`public` = `public`
            self.sMaxage = sMaxage
            self.staleIfError = staleIfError
            self.staleWhileRevalidate = staleWhileRevalidate
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalCacheablePorts: Hashable, Sendable, JSON.Coded {
        public var additionalCacheablePorts: [Int64]?
        public var browserTtl: Cloudflare.RulesetsSetCacheSettingsBrowserTTL?
        public var cache: Bool?
        public var cacheKey: Cloudflare.RulesetsSetCacheSettingsCacheKey?
        public var cacheReserve: Cloudflare.RulesetsSetCacheSettingsCacheReserve?
        public var edgeTtl: Cloudflare.RulesetsSetCacheSettingsEdgeTTL?
        public var originCacheControl: Bool?
        public var originErrorPagePassthru: Bool?
        public var originRangeRequests: Cloudflare.RulesetsSetCacheSettingsOriginRangeRequests?
        public var readTimeout: Int64?
        public var respectStrongEtags: Bool?
        public var serveStale: Cloudflare.RulesetsSetCacheSettingsServeStale?
        public var sharedDictionary: Cloudflare.RulesetsSetCacheSettingsSharedDictionary?
        public var stripEtags: Bool?
        public var stripLastModified: Bool?
        public var stripSetCookie: Bool?
        public var vary: Cloudflare.RulesetsSetCacheSettingsVary?

        public init(
            additionalCacheablePorts: [Int64]? = nil,
            browserTtl: Cloudflare.RulesetsSetCacheSettingsBrowserTTL? = nil,
            cache: Bool? = nil,
            cacheKey: Cloudflare.RulesetsSetCacheSettingsCacheKey? = nil,
            cacheReserve: Cloudflare.RulesetsSetCacheSettingsCacheReserve? = nil,
            edgeTtl: Cloudflare.RulesetsSetCacheSettingsEdgeTTL? = nil,
            originCacheControl: Bool? = nil,
            originErrorPagePassthru: Bool? = nil,
            originRangeRequests: Cloudflare.RulesetsSetCacheSettingsOriginRangeRequests? = nil,
            readTimeout: Int64? = nil,
            respectStrongEtags: Bool? = nil,
            serveStale: Cloudflare.RulesetsSetCacheSettingsServeStale? = nil,
            sharedDictionary: Cloudflare.RulesetsSetCacheSettingsSharedDictionary? = nil,
            stripEtags: Bool? = nil,
            stripLastModified: Bool? = nil,
            stripSetCookie: Bool? = nil,
            vary: Cloudflare.RulesetsSetCacheSettingsVary? = nil
        ) {
            self.additionalCacheablePorts = additionalCacheablePorts
            self.browserTtl = browserTtl
            self.cache = cache
            self.cacheKey = cacheKey
            self.cacheReserve = cacheReserve
            self.edgeTtl = edgeTtl
            self.originCacheControl = originCacheControl
            self.originErrorPagePassthru = originErrorPagePassthru
            self.originRangeRequests = originRangeRequests
            self.readTimeout = readTimeout
            self.respectStrongEtags = respectStrongEtags
            self.serveStale = serveStale
            self.sharedDictionary = sharedDictionary
            self.stripEtags = stripEtags
            self.stripLastModified = stripLastModified
            self.stripSetCookie = stripSetCookie
            self.vary = vary
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case addCacheTagsValues(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.AddCacheTagsValues)
        indirect case addCacheTagsExpression(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.AddCacheTagsExpression)
        indirect case removeCacheTagsValues(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.RemoveCacheTagsValues)
        indirect case removeCacheTagsExpression(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.RemoveCacheTagsExpression)
        indirect case setCacheTagsValues(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.SetCacheTagsValues)
        indirect case setCacheTagsExpression(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`.SetCacheTagsExpression)
        case other(JSON)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomaticHttpsRewrites: Hashable, Sendable, JSON.Coded {
        public var automaticHttpsRewrites: Bool?
        public var autominify: Cloudflare.RulesetsSetConfigAutominify?
        public var bic: Bool?
        public var contentConverter: Bool?
        public var disableApps: Bool?
        public var disableGoogleTagGateway: Bool?
        public var disablePayPerCrawl: Bool?
        public var disableRum: Bool?
        public var disableZaraz: Bool?
        public var emailObfuscation: Bool?
        public var fonts: Bool?
        public var hotlinkProtection: Bool?
        public var mirage: Bool?
        public var opportunisticEncryption: Bool?
        public var polish: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AutomaticHttpsRewrites.Polish?
        public var redirectsForAiTraining: Bool?
        public var requestBodyBuffering: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AutomaticHttpsRewrites.RequestBodyBuffering?
        public var responseBodyBuffering: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AutomaticHttpsRewrites.ResponseBodyBuffering?
        public var rocketLoader: Bool?
        public var securityLevel: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AutomaticHttpsRewrites.SecurityLevel?
        public var serverSideExcludes: Bool?
        public var ssl: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AutomaticHttpsRewrites.Ssl?
        public var sxg: Bool?
        public var webmcpDefaultPacks: Bool?
        public var webmcpEnabled: Bool?
        public var webmcpPacks: [String]?

        public init(
            automaticHttpsRewrites: Bool? = nil,
            autominify: Cloudflare.RulesetsSetConfigAutominify? = nil,
            bic: Bool? = nil,
            contentConverter: Bool? = nil,
            disableApps: Bool? = nil,
            disableGoogleTagGateway: Bool? = nil,
            disablePayPerCrawl: Bool? = nil,
            disableRum: Bool? = nil,
            disableZaraz: Bool? = nil,
            emailObfuscation: Bool? = nil,
            fonts: Bool? = nil,
            hotlinkProtection: Bool? = nil,
            mirage: Bool? = nil,
            opportunisticEncryption: Bool? = nil,
            polish: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AutomaticHttpsRewrites.Polish? = nil,
            redirectsForAiTraining: Bool? = nil,
            requestBodyBuffering: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AutomaticHttpsRewrites.RequestBodyBuffering? = nil,
            responseBodyBuffering: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AutomaticHttpsRewrites.ResponseBodyBuffering? = nil,
            rocketLoader: Bool? = nil,
            securityLevel: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AutomaticHttpsRewrites.SecurityLevel? = nil,
            serverSideExcludes: Bool? = nil,
            ssl: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AutomaticHttpsRewrites.Ssl? = nil,
            sxg: Bool? = nil,
            webmcpDefaultPacks: Bool? = nil,
            webmcpEnabled: Bool? = nil,
            webmcpPacks: [String]? = nil
        ) {
            self.automaticHttpsRewrites = automaticHttpsRewrites
            self.autominify = autominify
            self.bic = bic
            self.contentConverter = contentConverter
            self.disableApps = disableApps
            self.disableGoogleTagGateway = disableGoogleTagGateway
            self.disablePayPerCrawl = disablePayPerCrawl
            self.disableRum = disableRum
            self.disableZaraz = disableZaraz
            self.emailObfuscation = emailObfuscation
            self.fonts = fonts
            self.hotlinkProtection = hotlinkProtection
            self.mirage = mirage
            self.opportunisticEncryption = opportunisticEncryption
            self.polish = polish
            self.redirectsForAiTraining = redirectsForAiTraining
            self.requestBodyBuffering = requestBodyBuffering
            self.responseBodyBuffering = responseBodyBuffering
            self.rocketLoader = rocketLoader
            self.securityLevel = securityLevel
            self.serverSideExcludes = serverSideExcludes
            self.ssl = ssl
            self.sxg = sxg
            self.webmcpDefaultPacks = webmcpDefaultPacks
            self.webmcpEnabled = webmcpEnabled
            self.webmcpPacks = webmcpPacks
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Current: Hashable, Sendable, JSON.Coded {
        public var phase: String?
        public var phases: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Current.Phases]?
        public var products: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Current.Products]?
        public var rules: [String: [String]]?
        public var ruleset: String?
        public var rulesets: [String]?

        public init(
            phase: String? = nil,
            phases: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Current.Phases]? = nil,
            products: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Current.Products]? = nil,
            rules: [String: [String]]? = nil,
            ruleset: String? = nil,
            rulesets: [String]? = nil
        ) {
            self.phase = phase
            self.phases = phases
            self.products = products
            self.rules = rules
            self.ruleset = ruleset
            self.rulesets = rulesets
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkMaze: Hashable, Sendable, JSON.Coded {
        public var linkMaze: JSON

        public init(linkMaze: JSON) {
            self.linkMaze = linkMaze
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create {
    public enum Position: Hashable, Sendable, JSON.Coded {
        indirect case before(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.Position.Before)
        indirect case after(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.Position.After)
        indirect case index(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.Position.Index)
        case other(JSON)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case challenge
        case compressResponse
        case ddosDynamic
        case execute
        case forceConnectionClose
        case jsChallenge
        case log
        case logCustomField
        case managedChallenge
        case redirect
        case rewrite
        case route
        case score
        case serveError
        case setCacheControl
        case setCacheSettings
        case setCacheTags
        case setConfig
        case skip
        case transformResponseHtml
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create {
    public enum ActionParameters: Hashable, Sendable, JSON.Coded {
        indirect case response(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Response)
        indirect case actionParameters(JSON)
        indirect case algorithms(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Algorithms)
        indirect case id(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Id)
        indirect case cookieFields(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.CookieFields)
        indirect case fromList(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.FromList)
        indirect case uri(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Uri)
        indirect case hostHeader(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.HostHeader)
        indirect case increment(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Increment)
        indirect case contentType(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.ContentType)
        indirect case immutable(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Immutable)
        indirect case additionalCacheablePorts(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AdditionalCacheablePorts)
        indirect case any(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.`Any`)
        indirect case automaticHttpsRewrites(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.AutomaticHttpsRewrites)
        indirect case current(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.Current)
        indirect case linkMaze(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters.LinkMaze)
        case other(JSON)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create.Result.RulesetsRuleset.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "managed": .managed
            case "custom": .custom
            case "root": .root
            case "zone": .zone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .managed: "managed"
        case .custom: "custom"
        case .root: "root"
        case .zone: "zone"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create.Result.RulesetsRuleset.Phase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ddos_l4": .ddosL4
            case "ddos_l7": .ddosL7
            case "http_config_settings": .httpConfigSettings
            case "http_custom_errors": .httpCustomErrors
            case "http_log_custom_fields": .httpLogCustomFields
            case "http_ratelimit": .httpRatelimit
            case "http_request_cache_settings": .httpRequestCacheSettings
            case "http_request_dynamic_redirect": .httpRequestDynamicRedirect
            case "http_request_firewall_custom": .httpRequestFirewallCustom
            case "http_request_firewall_managed": .httpRequestFirewallManaged
            case "http_request_late_transform": .httpRequestLateTransform
            case "http_request_origin": .httpRequestOrigin
            case "http_request_redirect": .httpRequestRedirect
            case "http_request_sanitize": .httpRequestSanitize
            case "http_request_sbfm": .httpRequestSbfm
            case "http_request_transform": .httpRequestTransform
            case "http_response_cache_settings": .httpResponseCacheSettings
            case "http_response_compression": .httpResponseCompression
            case "http_response_firewall_custom": .httpResponseFirewallCustom
            case "http_response_firewall_managed": .httpResponseFirewallManaged
            case "http_response_headers_transform": .httpResponseHeadersTransform
            case "magic_transit": .magicTransit
            case "magic_transit_ids_managed": .magicTransitIdsManaged
            case "magic_transit_managed": .magicTransitManaged
            case "magic_transit_ratelimit": .magicTransitRatelimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ddosL4: "ddos_l4"
        case .ddosL7: "ddos_l7"
        case .httpConfigSettings: "http_config_settings"
        case .httpCustomErrors: "http_custom_errors"
        case .httpLogCustomFields: "http_log_custom_fields"
        case .httpRatelimit: "http_ratelimit"
        case .httpRequestCacheSettings: "http_request_cache_settings"
        case .httpRequestDynamicRedirect: "http_request_dynamic_redirect"
        case .httpRequestFirewallCustom: "http_request_firewall_custom"
        case .httpRequestFirewallManaged: "http_request_firewall_managed"
        case .httpRequestLateTransform: "http_request_late_transform"
        case .httpRequestOrigin: "http_request_origin"
        case .httpRequestRedirect: "http_request_redirect"
        case .httpRequestSanitize: "http_request_sanitize"
        case .httpRequestSbfm: "http_request_sbfm"
        case .httpRequestTransform: "http_request_transform"
        case .httpResponseCacheSettings: "http_response_cache_settings"
        case .httpResponseCompression: "http_response_compression"
        case .httpResponseFirewallCustom: "http_response_firewall_custom"
        case .httpResponseFirewallManaged: "http_response_firewall_managed"
        case .httpResponseHeadersTransform: "http_response_headers_transform"
        case .magicTransit: "magic_transit"
        case .magicTransitIdsManaged: "magic_transit_ids_managed"
        case .magicTransitManaged: "magic_transit_managed"
        case .magicTransitRatelimit: "magic_transit_ratelimit"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create.Result.RulesetsRuleset {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managed
        case custom
        case root
        case zone
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create.Result.RulesetsRuleset {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ddosL4
        case ddosL7
        case httpConfigSettings
        case httpCustomErrors
        case httpLogCustomFields
        case httpRatelimit
        case httpRequestCacheSettings
        case httpRequestDynamicRedirect
        case httpRequestFirewallCustom
        case httpRequestFirewallManaged
        case httpRequestLateTransform
        case httpRequestOrigin
        case httpRequestRedirect
        case httpRequestSanitize
        case httpRequestSbfm
        case httpRequestTransform
        case httpResponseCacheSettings
        case httpResponseCompression
        case httpResponseFirewallCustom
        case httpResponseFirewallManaged
        case httpResponseHeadersTransform
        case magicTransit
        case magicTransitIdsManaged
        case magicTransitManaged
        case magicTransitRatelimit
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["id", "version", "last_updated", "name", "kind", "phase", "rules"]) {
                    return .rulesetsRuleset(try CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create.Result.RulesetsRuleset.coder.parse(json: json))
                }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .rulesetsRuleset(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create.Result.RulesetsRuleset.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsRuleset: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var version: String
        public var kind: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create.Result.RulesetsRuleset.Kind
        public var phase: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create.Result.RulesetsRuleset.Phase
        public var rules: [Cloudflare.RulesetsResponseRule]
        public var description: String?

        public init(
            id: String,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            version: String,
            kind: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create.Result.RulesetsRuleset.Kind,
            phase: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create.Result.RulesetsRuleset.Phase,
            rules: [Cloudflare.RulesetsResponseRule],
            description: String? = nil
        ) {
            self.id = id
            self.lastUpdated = lastUpdated
            self.name = name
            self.version = version
            self.kind = kind
            self.phase = phase
            self.rules = rules
            self.description = description
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create.Success {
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

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case rulesetsRuleset(CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create.Result.RulesetsRuleset)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.Position {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .before(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.Position.Before.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .after(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.Position.After.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .index(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.Position.Index.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .before(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.Position.Before.coder.json(value)
                case .after(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.Position.After.coder.json(value)
                case .index(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.Position.Index.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.Position {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Before: Hashable, Sendable, JSON.Coded {
        public var before: String?

        public init(before: String? = nil) {
            self.before = before
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.Position {
    @Coded(keys: .snake, nulls: .omitted)
    public struct After: Hashable, Sendable, JSON.Coded {
        public var after: String?

        public init(after: String? = nil) {
            self.after = after
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.Position {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Index: Hashable, Sendable, JSON.Coded {
        public var index: Int64?

        public init(index: Int64? = nil) {
            self.index = index
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "challenge": .challenge
            case "compress_response": .compressResponse
            case "ddos_dynamic": .ddosDynamic
            case "execute": .execute
            case "force_connection_close": .forceConnectionClose
            case "js_challenge": .jsChallenge
            case "log": .log
            case "log_custom_field": .logCustomField
            case "managed_challenge": .managedChallenge
            case "redirect": .redirect
            case "rewrite": .rewrite
            case "route": .route
            case "score": .score
            case "serve_error": .serveError
            case "set_cache_control": .setCacheControl
            case "set_cache_settings": .setCacheSettings
            case "set_cache_tags": .setCacheTags
            case "set_config": .setConfig
            case "skip": .skip
            case "transform_response_html": .transformResponseHtml
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .challenge: "challenge"
        case .compressResponse: "compress_response"
        case .ddosDynamic: "ddos_dynamic"
        case .execute: "execute"
        case .forceConnectionClose: "force_connection_close"
        case .jsChallenge: "js_challenge"
        case .log: "log"
        case .logCustomField: "log_custom_field"
        case .managedChallenge: "managed_challenge"
        case .redirect: "redirect"
        case .rewrite: "rewrite"
        case .route: "route"
        case .score: "score"
        case .serveError: "serve_error"
        case .setCacheControl: "set_cache_control"
        case .setCacheSettings: "set_cache_settings"
        case .setCacheTags: "set_cache_tags"
        case .setConfig: "set_config"
        case .skip: "skip"
        case .transformResponseHtml: "transform_response_html"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Response {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseValue: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var contentType: String
        public var statusCode: Int64
        public var headers: [Cloudflare.RulesetsResponseHeader]?

        public init(content: String, contentType: String, statusCode: Int64, headers: [Cloudflare.RulesetsResponseHeader]? = nil) {
            self.content = content
            self.contentType = contentType
            self.statusCode = statusCode
            self.headers = headers
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Algorithms.AlgorithmsValue.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "auto": .auto
            case "default": .`default`
            case "gzip": .gzip
            case "brotli": .brotli
            case "zstd": .zstd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .auto: "auto"
        case .`default`: "default"
        case .gzip: "gzip"
        case .brotli: "brotli"
        case .zstd: "zstd"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Algorithms.AlgorithmsValue {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case `default`
        case gzip
        case brotli
        case zstd
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Algorithms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlgorithmsValue: Hashable, Sendable, JSON.Coded {
        public var name: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Algorithms.AlgorithmsValue.Name?

        public init(name: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Algorithms.AlgorithmsValue.Name? = nil) {
            self.name = name
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.CookieFields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CookieFieldsValue: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.CookieFields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RawResponseFields: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var preserveDuplicates: Bool?

        public init(name: String, preserveDuplicates: Bool? = nil) {
            self.name = name
            self.preserveDuplicates = preserveDuplicates
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.CookieFields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestFields: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.CookieFields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFields: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var preserveDuplicates: Bool?

        public init(name: String, preserveDuplicates: Bool? = nil) {
            self.name = name
            self.preserveDuplicates = preserveDuplicates
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.CookieFields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformedRequestFields: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.AddStaticHeader.Operation {
    public var description: String { rawValue }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.AddStaticHeader {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case add
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.AddDynamicHeader.Operation {
    public var description: String { rawValue }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.AddDynamicHeader {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case add
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.SetStaticHeader.Operation {
    public var description: String { rawValue }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.SetStaticHeader {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case set
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.SetDynamicHeader.Operation {
    public var description: String { rawValue }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.SetDynamicHeader {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case set
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.RemoveHeader.Operation {
    public var description: String { rawValue }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.RemoveHeader {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case remove
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["operation"] == .string("add") {
                    do throws(JSON.Error) {
                        return .addStaticHeader(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.AddStaticHeader.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["operation"] == .string("add") {
                    return .addDynamicHeader(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.AddDynamicHeader.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("set") {
                    do throws(JSON.Error) {
                        return .setStaticHeader(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.SetStaticHeader.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["operation"] == .string("set") {
                    return .setDynamicHeader(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.SetDynamicHeader.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("remove") {
                    return .removeHeader(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.RemoveHeader.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .addStaticHeader(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.AddStaticHeader.coder.json(value)
                case .addDynamicHeader(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.AddDynamicHeader.coder.json(value)
                case .setStaticHeader(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.SetStaticHeader.coder.json(value)
                case .setDynamicHeader(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.SetDynamicHeader.coder.json(value)
                case .removeHeader(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.RemoveHeader.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddStaticHeader: Hashable, Sendable, JSON.Coded {
        public let operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.AddStaticHeader.Operation
        public var value: String

        public init(value: String) {
            self.value = value
            self.operation = .add
        }

        private init(operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.AddStaticHeader.Operation, value: String) {
            self.operation = operation
            self.value = value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddDynamicHeader: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public let operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.AddDynamicHeader.Operation

        public init(expression: String) {
            self.expression = expression
            self.operation = .add
        }

        private init(expression: String, operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.AddDynamicHeader.Operation) {
            self.expression = expression
            self.operation = operation
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetStaticHeader: Hashable, Sendable, JSON.Coded {
        public let operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.SetStaticHeader.Operation
        public var value: String

        public init(value: String) {
            self.value = value
            self.operation = .set
        }

        private init(operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.SetStaticHeader.Operation, value: String) {
            self.operation = operation
            self.value = value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetDynamicHeader: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public let operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.SetDynamicHeader.Operation

        public init(expression: String) {
            self.expression = expression
            self.operation = .set
        }

        private init(expression: String, operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.SetDynamicHeader.Operation) {
            self.expression = expression
            self.operation = operation
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveHeader: Hashable, Sendable, JSON.Coded {
        public let operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.RemoveHeader.Operation

        public init() {
            self.operation = .remove
        }

        private init(operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.RemoveHeader.Operation) {
            self.operation = operation
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri {
    public enum Headers: Hashable, Sendable, JSON.Coded {
        indirect case addStaticHeader(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.AddStaticHeader)
        indirect case addDynamicHeader(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.AddDynamicHeader)
        indirect case setStaticHeader(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.SetStaticHeader)
        indirect case setDynamicHeader(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.SetDynamicHeader)
        indirect case removeHeader(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers.RemoveHeader)
        case other(JSON)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.ContentType.ContentTypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "application/json": .applicationJson
            case "text/html": .textHtml
            case "text/plain": .textPlain
            case "text/xml": .textXml
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .applicationJson: "application/json"
        case .textHtml: "text/html"
        case .textPlain: "text/plain"
        case .textXml: "text/xml"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.ContentType {
    public enum ContentTypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case applicationJson
        case textHtml
        case textPlain
        case textXml
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.AddCacheTagsValues.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.AddCacheTagsValues {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.AddCacheTagsExpression.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.AddCacheTagsExpression {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.RemoveCacheTagsValues.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.RemoveCacheTagsValues {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.RemoveCacheTagsExpression.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.RemoveCacheTagsExpression {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.SetCacheTagsValues.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.SetCacheTagsValues {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.SetCacheTagsExpression.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.SetCacheTagsExpression {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any` {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["operation", "values"]) {
                    do throws(JSON.Error) {
                        return .addCacheTagsValues(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.AddCacheTagsValues.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["operation", "expression"]) {
                    do throws(JSON.Error) {
                        return .addCacheTagsExpression(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.AddCacheTagsExpression.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["operation", "values"]) {
                    do throws(JSON.Error) {
                        return .removeCacheTagsValues(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.RemoveCacheTagsValues.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["operation", "expression"]) {
                    do throws(JSON.Error) {
                        return .removeCacheTagsExpression(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.RemoveCacheTagsExpression.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["operation", "values"]) {
                    return .setCacheTagsValues(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.SetCacheTagsValues.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["operation", "expression"]) {
                    return .setCacheTagsExpression(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.SetCacheTagsExpression.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .addCacheTagsValues(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.AddCacheTagsValues.coder.json(value)
                case .addCacheTagsExpression(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.AddCacheTagsExpression.coder.json(value)
                case .removeCacheTagsValues(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.RemoveCacheTagsValues.coder.json(value)
                case .removeCacheTagsExpression(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.RemoveCacheTagsExpression.coder.json(value)
                case .setCacheTagsValues(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.SetCacheTagsValues.coder.json(value)
                case .setCacheTagsExpression(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.SetCacheTagsExpression.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddCacheTagsValues: Hashable, Sendable, JSON.Coded {
        public var operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.AddCacheTagsValues.Operation
        public var values: [String]

        public init(operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.AddCacheTagsValues.Operation, values: [String]) {
            self.operation = operation
            self.values = values
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddCacheTagsExpression: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.AddCacheTagsExpression.Operation

        public init(expression: String, operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.AddCacheTagsExpression.Operation) {
            self.expression = expression
            self.operation = operation
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveCacheTagsValues: Hashable, Sendable, JSON.Coded {
        public var operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.RemoveCacheTagsValues.Operation
        public var values: [String]

        public init(operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.RemoveCacheTagsValues.Operation, values: [String]) {
            self.operation = operation
            self.values = values
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveCacheTagsExpression: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.RemoveCacheTagsExpression.Operation

        public init(expression: String, operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.RemoveCacheTagsExpression.Operation) {
            self.expression = expression
            self.operation = operation
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetCacheTagsValues: Hashable, Sendable, JSON.Coded {
        public var operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.SetCacheTagsValues.Operation
        public var values: [String]

        public init(operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.SetCacheTagsValues.Operation, values: [String]) {
            self.operation = operation
            self.values = values
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetCacheTagsExpression: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.SetCacheTagsExpression.Operation

        public init(expression: String, operation: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.SetCacheTagsExpression.Operation) {
            self.expression = expression
            self.operation = operation
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AutomaticHttpsRewrites.Polish {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "lossless": .lossless
            case "lossy": .lossy
            case "webp": .webp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .lossless: "lossless"
        case .lossy: "lossy"
        case .webp: "webp"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AutomaticHttpsRewrites.RequestBodyBuffering {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "standard": .standard
            case "full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .standard: "standard"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AutomaticHttpsRewrites.ResponseBodyBuffering {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AutomaticHttpsRewrites.SecurityLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "essentially_off": .essentiallyOff
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "under_attack": .underAttack
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .essentiallyOff: "essentially_off"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .underAttack: "under_attack"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AutomaticHttpsRewrites.Ssl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "flexible": .flexible
            case "full": .full
            case "strict": .strict
            case "origin_pull": .originPull
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .flexible: "flexible"
        case .full: "full"
        case .strict: "strict"
        case .originPull: "origin_pull"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AutomaticHttpsRewrites {
    public enum Polish: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case lossless
        case lossy
        case webp
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AutomaticHttpsRewrites {
    public enum RequestBodyBuffering: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case standard
        case full
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AutomaticHttpsRewrites {
    public enum ResponseBodyBuffering: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case standard
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AutomaticHttpsRewrites {
    public enum SecurityLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case essentiallyOff
        case low
        case medium
        case high
        case underAttack
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AutomaticHttpsRewrites {
    public enum Ssl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case flexible
        case full
        case strict
        case originPull
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Current.Phases {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ddos_l4": .ddosL4
            case "ddos_l7": .ddosL7
            case "http_config_settings": .httpConfigSettings
            case "http_custom_errors": .httpCustomErrors
            case "http_log_custom_fields": .httpLogCustomFields
            case "http_ratelimit": .httpRatelimit
            case "http_request_cache_settings": .httpRequestCacheSettings
            case "http_request_dynamic_redirect": .httpRequestDynamicRedirect
            case "http_request_firewall_custom": .httpRequestFirewallCustom
            case "http_request_firewall_managed": .httpRequestFirewallManaged
            case "http_request_late_transform": .httpRequestLateTransform
            case "http_request_origin": .httpRequestOrigin
            case "http_request_redirect": .httpRequestRedirect
            case "http_request_sanitize": .httpRequestSanitize
            case "http_request_sbfm": .httpRequestSbfm
            case "http_request_transform": .httpRequestTransform
            case "http_response_cache_settings": .httpResponseCacheSettings
            case "http_response_compression": .httpResponseCompression
            case "http_response_firewall_custom": .httpResponseFirewallCustom
            case "http_response_firewall_managed": .httpResponseFirewallManaged
            case "http_response_headers_transform": .httpResponseHeadersTransform
            case "magic_transit": .magicTransit
            case "magic_transit_ids_managed": .magicTransitIdsManaged
            case "magic_transit_managed": .magicTransitManaged
            case "magic_transit_ratelimit": .magicTransitRatelimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ddosL4: "ddos_l4"
        case .ddosL7: "ddos_l7"
        case .httpConfigSettings: "http_config_settings"
        case .httpCustomErrors: "http_custom_errors"
        case .httpLogCustomFields: "http_log_custom_fields"
        case .httpRatelimit: "http_ratelimit"
        case .httpRequestCacheSettings: "http_request_cache_settings"
        case .httpRequestDynamicRedirect: "http_request_dynamic_redirect"
        case .httpRequestFirewallCustom: "http_request_firewall_custom"
        case .httpRequestFirewallManaged: "http_request_firewall_managed"
        case .httpRequestLateTransform: "http_request_late_transform"
        case .httpRequestOrigin: "http_request_origin"
        case .httpRequestRedirect: "http_request_redirect"
        case .httpRequestSanitize: "http_request_sanitize"
        case .httpRequestSbfm: "http_request_sbfm"
        case .httpRequestTransform: "http_request_transform"
        case .httpResponseCacheSettings: "http_response_cache_settings"
        case .httpResponseCompression: "http_response_compression"
        case .httpResponseFirewallCustom: "http_response_firewall_custom"
        case .httpResponseFirewallManaged: "http_response_firewall_managed"
        case .httpResponseHeadersTransform: "http_response_headers_transform"
        case .magicTransit: "magic_transit"
        case .magicTransitIdsManaged: "magic_transit_ids_managed"
        case .magicTransitManaged: "magic_transit_managed"
        case .magicTransitRatelimit: "magic_transit_ratelimit"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Current.Products {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bic": .bic
            case "hot": .hot
            case "rateLimit": .rateLimit
            case "securityLevel": .securityLevel
            case "uaBlock": .uaBlock
            case "waf": .waf
            case "zoneLockdown": .zoneLockdown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bic: "bic"
        case .hot: "hot"
        case .rateLimit: "rateLimit"
        case .securityLevel: "securityLevel"
        case .uaBlock: "uaBlock"
        case .waf: "waf"
        case .zoneLockdown: "zoneLockdown"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Current {
    public enum Phases: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ddosL4
        case ddosL7
        case httpConfigSettings
        case httpCustomErrors
        case httpLogCustomFields
        case httpRatelimit
        case httpRequestCacheSettings
        case httpRequestDynamicRedirect
        case httpRequestFirewallCustom
        case httpRequestFirewallManaged
        case httpRequestLateTransform
        case httpRequestOrigin
        case httpRequestRedirect
        case httpRequestSanitize
        case httpRequestSbfm
        case httpRequestTransform
        case httpResponseCacheSettings
        case httpResponseCompression
        case httpResponseFirewallCustom
        case httpResponseFirewallManaged
        case httpResponseHeadersTransform
        case magicTransit
        case magicTransitIdsManaged
        case magicTransitManaged
        case magicTransitRatelimit
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Current {
    public enum Products: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bic
        case hot
        case rateLimit
        case securityLevel
        case uaBlock
        case waf
        case zoneLockdown
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["algorithms"]) {
                    return .algorithms(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Algorithms.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["id"]) { return .id(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Id.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["increment"]) {
                    return .increment(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Increment.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["content_type"]) {
                    return .contentType(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.ContentType.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["link_maze"]) {
                    return .linkMaze(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.LinkMaze.coder.parse(json: json))
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .response(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Response.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .actionParameters(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .cookieFields(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.CookieFields.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .fromList(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.FromList.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .uri(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .hostHeader(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.HostHeader.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .immutable(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Immutable.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .additionalCacheablePorts(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AdditionalCacheablePorts.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .any(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .automaticHttpsRewrites(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AutomaticHttpsRewrites.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .current(try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Current.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .response(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Response.coder.json(value)
                case .actionParameters(let value): try JSON.coder.json(value)
                case .algorithms(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Algorithms.coder.json(value)
                case .id(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Id.coder.json(value)
                case .cookieFields(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.CookieFields.coder.json(value)
                case .fromList(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.FromList.coder.json(value)
                case .uri(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.coder.json(value)
                case .hostHeader(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.HostHeader.coder.json(value)
                case .increment(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Increment.coder.json(value)
                case .contentType(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.ContentType.coder.json(value)
                case .immutable(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Immutable.coder.json(value)
                case .additionalCacheablePorts(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AdditionalCacheablePorts.coder.json(value)
                case .any(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.coder.json(value)
                case .automaticHttpsRewrites(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AutomaticHttpsRewrites.coder.json(value)
                case .current(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Current.coder.json(value)
                case .linkMaze(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.LinkMaze.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        public var response: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Response.ResponseValue?

        public init(response: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Response.ResponseValue? = nil) {
            self.response = response
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Algorithms: Hashable, Sendable, JSON.Coded {
        public var algorithms: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Algorithms.AlgorithmsValue]

        public init(algorithms: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Algorithms.AlgorithmsValue]) {
            self.algorithms = algorithms
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Id: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var matchedData: Cloudflare.RulesetsExecuteMatchedData?
        public var overrides: Cloudflare.RulesetsExecuteOverrides?

        public init(id: String, matchedData: Cloudflare.RulesetsExecuteMatchedData? = nil, overrides: Cloudflare.RulesetsExecuteOverrides? = nil) {
            self.id = id
            self.matchedData = matchedData
            self.overrides = overrides
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CookieFields: Hashable, Sendable, JSON.Coded {
        public var cookieFields: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.CookieFields.CookieFieldsValue]?
        public var rawResponseFields: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.CookieFields.RawResponseFields]?
        public var requestFields: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.CookieFields.RequestFields]?
        public var responseFields: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.CookieFields.ResponseFields]?
        public var transformedRequestFields: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.CookieFields.TransformedRequestFields]?

        public init(
            cookieFields: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.CookieFields.CookieFieldsValue]? = nil,
            rawResponseFields: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.CookieFields.RawResponseFields]? = nil,
            requestFields: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.CookieFields.RequestFields]? = nil,
            responseFields: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.CookieFields.ResponseFields]? = nil,
            transformedRequestFields: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.CookieFields.TransformedRequestFields]? = nil
        ) {
            self.cookieFields = cookieFields
            self.rawResponseFields = rawResponseFields
            self.requestFields = requestFields
            self.responseFields = responseFields
            self.transformedRequestFields = transformedRequestFields
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FromList: Hashable, Sendable, JSON.Coded {
        public var fromList: Cloudflare.RulesetsRedirectFromList?
        public var fromValue: Cloudflare.RulesetsRedirectFromValue?

        public init(fromList: Cloudflare.RulesetsRedirectFromList? = nil, fromValue: Cloudflare.RulesetsRedirectFromValue? = nil) {
            self.fromList = fromList
            self.fromValue = fromValue
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Uri: Hashable, Sendable, JSON.Coded {
        public var headers: [String: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers]?
        public var uri: Cloudflare.RulesetsRewriteUri?

        public init(headers: [String: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri.Headers]? = nil, uri: Cloudflare.RulesetsRewriteUri? = nil) {
            self.headers = headers
            self.uri = uri
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostHeader: Hashable, Sendable, JSON.Coded {
        public var hostHeader: String?
        public var origin: Cloudflare.RulesetsRouteOrigin?
        public var sni: Cloudflare.RulesetsRouteSNI?

        public init(hostHeader: String? = nil, origin: Cloudflare.RulesetsRouteOrigin? = nil, sni: Cloudflare.RulesetsRouteSNI? = nil) {
            self.hostHeader = hostHeader
            self.origin = origin
            self.sni = sni
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Increment: Hashable, Sendable, JSON.Coded {
        public var increment: Int64

        public init(increment: Int64) {
            self.increment = increment
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentType: Hashable, Sendable, JSON.Coded {
        public var contentType: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.ContentType.ContentTypeValue
        public var headers: [Cloudflare.RulesetsResponseHeader]?
        public var statusCode: Int64?
        public var content: String?
        public var assetName: String?

        public init(
            contentType: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.ContentType.ContentTypeValue,
            headers: [Cloudflare.RulesetsResponseHeader]? = nil,
            statusCode: Int64? = nil,
            content: String? = nil,
            assetName: String? = nil
        ) {
            self.contentType = contentType
            self.headers = headers
            self.statusCode = statusCode
            self.content = content
            self.assetName = assetName
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Immutable: Hashable, Sendable, JSON.Coded {
        public var immutable: Cloudflare.RulesetsSetCacheControlDirective?
        @Named("max-age")
        public var maxAge: Cloudflare.RulesetsSetCacheControlDirectiveWithValue?
        @Named("must-revalidate")
        public var mustRevalidate: Cloudflare.RulesetsSetCacheControlDirective?
        @Named("must-understand")
        public var mustUnderstand: Cloudflare.RulesetsSetCacheControlDirective?
        @Named("no-cache")
        public var noCache: Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers?
        @Named("no-store")
        public var noStore: Cloudflare.RulesetsSetCacheControlDirective?
        @Named("no-transform")
        public var noTransform: Cloudflare.RulesetsSetCacheControlDirective?
        public var `private`: Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers?
        @Named("proxy-revalidate")
        public var proxyRevalidate: Cloudflare.RulesetsSetCacheControlDirective?
        public var `public`: Cloudflare.RulesetsSetCacheControlDirective?
        @Named("s-maxage")
        public var sMaxage: Cloudflare.RulesetsSetCacheControlDirectiveWithValue?
        @Named("stale-if-error")
        public var staleIfError: Cloudflare.RulesetsSetCacheControlDirectiveWithValue?
        @Named("stale-while-revalidate")
        public var staleWhileRevalidate: Cloudflare.RulesetsSetCacheControlDirectiveWithValue?

        public init(
            immutable: Cloudflare.RulesetsSetCacheControlDirective? = nil,
            maxAge: Cloudflare.RulesetsSetCacheControlDirectiveWithValue? = nil,
            mustRevalidate: Cloudflare.RulesetsSetCacheControlDirective? = nil,
            mustUnderstand: Cloudflare.RulesetsSetCacheControlDirective? = nil,
            noCache: Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers? = nil,
            noStore: Cloudflare.RulesetsSetCacheControlDirective? = nil,
            noTransform: Cloudflare.RulesetsSetCacheControlDirective? = nil,
            private: Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers? = nil,
            proxyRevalidate: Cloudflare.RulesetsSetCacheControlDirective? = nil,
            public: Cloudflare.RulesetsSetCacheControlDirective? = nil,
            sMaxage: Cloudflare.RulesetsSetCacheControlDirectiveWithValue? = nil,
            staleIfError: Cloudflare.RulesetsSetCacheControlDirectiveWithValue? = nil,
            staleWhileRevalidate: Cloudflare.RulesetsSetCacheControlDirectiveWithValue? = nil
        ) {
            self.immutable = immutable
            self.maxAge = maxAge
            self.mustRevalidate = mustRevalidate
            self.mustUnderstand = mustUnderstand
            self.noCache = noCache
            self.noStore = noStore
            self.noTransform = noTransform
            self.`private` = `private`
            self.proxyRevalidate = proxyRevalidate
            self.`public` = `public`
            self.sMaxage = sMaxage
            self.staleIfError = staleIfError
            self.staleWhileRevalidate = staleWhileRevalidate
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalCacheablePorts: Hashable, Sendable, JSON.Coded {
        public var additionalCacheablePorts: [Int64]?
        public var browserTtl: Cloudflare.RulesetsSetCacheSettingsBrowserTTL?
        public var cache: Bool?
        public var cacheKey: Cloudflare.RulesetsSetCacheSettingsCacheKey?
        public var cacheReserve: Cloudflare.RulesetsSetCacheSettingsCacheReserve?
        public var edgeTtl: Cloudflare.RulesetsSetCacheSettingsEdgeTTL?
        public var originCacheControl: Bool?
        public var originErrorPagePassthru: Bool?
        public var originRangeRequests: Cloudflare.RulesetsSetCacheSettingsOriginRangeRequests?
        public var readTimeout: Int64?
        public var respectStrongEtags: Bool?
        public var serveStale: Cloudflare.RulesetsSetCacheSettingsServeStale?
        public var sharedDictionary: Cloudflare.RulesetsSetCacheSettingsSharedDictionary?
        public var stripEtags: Bool?
        public var stripLastModified: Bool?
        public var stripSetCookie: Bool?
        public var vary: Cloudflare.RulesetsSetCacheSettingsVary?

        public init(
            additionalCacheablePorts: [Int64]? = nil,
            browserTtl: Cloudflare.RulesetsSetCacheSettingsBrowserTTL? = nil,
            cache: Bool? = nil,
            cacheKey: Cloudflare.RulesetsSetCacheSettingsCacheKey? = nil,
            cacheReserve: Cloudflare.RulesetsSetCacheSettingsCacheReserve? = nil,
            edgeTtl: Cloudflare.RulesetsSetCacheSettingsEdgeTTL? = nil,
            originCacheControl: Bool? = nil,
            originErrorPagePassthru: Bool? = nil,
            originRangeRequests: Cloudflare.RulesetsSetCacheSettingsOriginRangeRequests? = nil,
            readTimeout: Int64? = nil,
            respectStrongEtags: Bool? = nil,
            serveStale: Cloudflare.RulesetsSetCacheSettingsServeStale? = nil,
            sharedDictionary: Cloudflare.RulesetsSetCacheSettingsSharedDictionary? = nil,
            stripEtags: Bool? = nil,
            stripLastModified: Bool? = nil,
            stripSetCookie: Bool? = nil,
            vary: Cloudflare.RulesetsSetCacheSettingsVary? = nil
        ) {
            self.additionalCacheablePorts = additionalCacheablePorts
            self.browserTtl = browserTtl
            self.cache = cache
            self.cacheKey = cacheKey
            self.cacheReserve = cacheReserve
            self.edgeTtl = edgeTtl
            self.originCacheControl = originCacheControl
            self.originErrorPagePassthru = originErrorPagePassthru
            self.originRangeRequests = originRangeRequests
            self.readTimeout = readTimeout
            self.respectStrongEtags = respectStrongEtags
            self.serveStale = serveStale
            self.sharedDictionary = sharedDictionary
            self.stripEtags = stripEtags
            self.stripLastModified = stripLastModified
            self.stripSetCookie = stripSetCookie
            self.vary = vary
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case addCacheTagsValues(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.AddCacheTagsValues)
        indirect case addCacheTagsExpression(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.AddCacheTagsExpression)
        indirect case removeCacheTagsValues(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.RemoveCacheTagsValues)
        indirect case removeCacheTagsExpression(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.RemoveCacheTagsExpression)
        indirect case setCacheTagsValues(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.SetCacheTagsValues)
        indirect case setCacheTagsExpression(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`.SetCacheTagsExpression)
        case other(JSON)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomaticHttpsRewrites: Hashable, Sendable, JSON.Coded {
        public var automaticHttpsRewrites: Bool?
        public var autominify: Cloudflare.RulesetsSetConfigAutominify?
        public var bic: Bool?
        public var contentConverter: Bool?
        public var disableApps: Bool?
        public var disableGoogleTagGateway: Bool?
        public var disablePayPerCrawl: Bool?
        public var disableRum: Bool?
        public var disableZaraz: Bool?
        public var emailObfuscation: Bool?
        public var fonts: Bool?
        public var hotlinkProtection: Bool?
        public var mirage: Bool?
        public var opportunisticEncryption: Bool?
        public var polish: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AutomaticHttpsRewrites.Polish?
        public var redirectsForAiTraining: Bool?
        public var requestBodyBuffering: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AutomaticHttpsRewrites.RequestBodyBuffering?
        public var responseBodyBuffering: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AutomaticHttpsRewrites.ResponseBodyBuffering?
        public var rocketLoader: Bool?
        public var securityLevel: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AutomaticHttpsRewrites.SecurityLevel?
        public var serverSideExcludes: Bool?
        public var ssl: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AutomaticHttpsRewrites.Ssl?
        public var sxg: Bool?
        public var webmcpDefaultPacks: Bool?
        public var webmcpEnabled: Bool?
        public var webmcpPacks: [String]?

        public init(
            automaticHttpsRewrites: Bool? = nil,
            autominify: Cloudflare.RulesetsSetConfigAutominify? = nil,
            bic: Bool? = nil,
            contentConverter: Bool? = nil,
            disableApps: Bool? = nil,
            disableGoogleTagGateway: Bool? = nil,
            disablePayPerCrawl: Bool? = nil,
            disableRum: Bool? = nil,
            disableZaraz: Bool? = nil,
            emailObfuscation: Bool? = nil,
            fonts: Bool? = nil,
            hotlinkProtection: Bool? = nil,
            mirage: Bool? = nil,
            opportunisticEncryption: Bool? = nil,
            polish: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AutomaticHttpsRewrites.Polish? = nil,
            redirectsForAiTraining: Bool? = nil,
            requestBodyBuffering: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AutomaticHttpsRewrites.RequestBodyBuffering? = nil,
            responseBodyBuffering: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AutomaticHttpsRewrites.ResponseBodyBuffering? = nil,
            rocketLoader: Bool? = nil,
            securityLevel: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AutomaticHttpsRewrites.SecurityLevel? = nil,
            serverSideExcludes: Bool? = nil,
            ssl: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AutomaticHttpsRewrites.Ssl? = nil,
            sxg: Bool? = nil,
            webmcpDefaultPacks: Bool? = nil,
            webmcpEnabled: Bool? = nil,
            webmcpPacks: [String]? = nil
        ) {
            self.automaticHttpsRewrites = automaticHttpsRewrites
            self.autominify = autominify
            self.bic = bic
            self.contentConverter = contentConverter
            self.disableApps = disableApps
            self.disableGoogleTagGateway = disableGoogleTagGateway
            self.disablePayPerCrawl = disablePayPerCrawl
            self.disableRum = disableRum
            self.disableZaraz = disableZaraz
            self.emailObfuscation = emailObfuscation
            self.fonts = fonts
            self.hotlinkProtection = hotlinkProtection
            self.mirage = mirage
            self.opportunisticEncryption = opportunisticEncryption
            self.polish = polish
            self.redirectsForAiTraining = redirectsForAiTraining
            self.requestBodyBuffering = requestBodyBuffering
            self.responseBodyBuffering = responseBodyBuffering
            self.rocketLoader = rocketLoader
            self.securityLevel = securityLevel
            self.serverSideExcludes = serverSideExcludes
            self.ssl = ssl
            self.sxg = sxg
            self.webmcpDefaultPacks = webmcpDefaultPacks
            self.webmcpEnabled = webmcpEnabled
            self.webmcpPacks = webmcpPacks
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Current: Hashable, Sendable, JSON.Coded {
        public var phase: String?
        public var phases: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Current.Phases]?
        public var products: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Current.Products]?
        public var rules: [String: [String]]?
        public var ruleset: String?
        public var rulesets: [String]?

        public init(
            phase: String? = nil,
            phases: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Current.Phases]? = nil,
            products: [CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Current.Products]? = nil,
            rules: [String: [String]]? = nil,
            ruleset: String? = nil,
            rulesets: [String]? = nil
        ) {
            self.phase = phase
            self.phases = phases
            self.products = products
            self.rules = rules
            self.ruleset = ruleset
            self.rulesets = rulesets
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkMaze: Hashable, Sendable, JSON.Coded {
        public var linkMaze: JSON

        public init(linkMaze: JSON) {
            self.linkMaze = linkMaze
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update {
    public enum Position: Hashable, Sendable, JSON.Coded {
        indirect case before(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.Position.Before)
        indirect case after(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.Position.After)
        indirect case index(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.Position.Index)
        case other(JSON)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case challenge
        case compressResponse
        case ddosDynamic
        case execute
        case forceConnectionClose
        case jsChallenge
        case log
        case logCustomField
        case managedChallenge
        case redirect
        case rewrite
        case route
        case score
        case serveError
        case setCacheControl
        case setCacheSettings
        case setCacheTags
        case setConfig
        case skip
        case transformResponseHtml
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update {
    public enum ActionParameters: Hashable, Sendable, JSON.Coded {
        indirect case response(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Response)
        indirect case actionParameters(JSON)
        indirect case algorithms(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Algorithms)
        indirect case id(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Id)
        indirect case cookieFields(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.CookieFields)
        indirect case fromList(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.FromList)
        indirect case uri(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Uri)
        indirect case hostHeader(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.HostHeader)
        indirect case increment(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Increment)
        indirect case contentType(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.ContentType)
        indirect case immutable(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Immutable)
        indirect case additionalCacheablePorts(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AdditionalCacheablePorts)
        indirect case any(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.`Any`)
        indirect case automaticHttpsRewrites(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.AutomaticHttpsRewrites)
        indirect case current(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.Current)
        indirect case linkMaze(CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters.LinkMaze)
        case other(JSON)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update.Result.RulesetsRuleset.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "managed": .managed
            case "custom": .custom
            case "root": .root
            case "zone": .zone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .managed: "managed"
        case .custom: "custom"
        case .root: "root"
        case .zone: "zone"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update.Result.RulesetsRuleset.Phase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ddos_l4": .ddosL4
            case "ddos_l7": .ddosL7
            case "http_config_settings": .httpConfigSettings
            case "http_custom_errors": .httpCustomErrors
            case "http_log_custom_fields": .httpLogCustomFields
            case "http_ratelimit": .httpRatelimit
            case "http_request_cache_settings": .httpRequestCacheSettings
            case "http_request_dynamic_redirect": .httpRequestDynamicRedirect
            case "http_request_firewall_custom": .httpRequestFirewallCustom
            case "http_request_firewall_managed": .httpRequestFirewallManaged
            case "http_request_late_transform": .httpRequestLateTransform
            case "http_request_origin": .httpRequestOrigin
            case "http_request_redirect": .httpRequestRedirect
            case "http_request_sanitize": .httpRequestSanitize
            case "http_request_sbfm": .httpRequestSbfm
            case "http_request_transform": .httpRequestTransform
            case "http_response_cache_settings": .httpResponseCacheSettings
            case "http_response_compression": .httpResponseCompression
            case "http_response_firewall_custom": .httpResponseFirewallCustom
            case "http_response_firewall_managed": .httpResponseFirewallManaged
            case "http_response_headers_transform": .httpResponseHeadersTransform
            case "magic_transit": .magicTransit
            case "magic_transit_ids_managed": .magicTransitIdsManaged
            case "magic_transit_managed": .magicTransitManaged
            case "magic_transit_ratelimit": .magicTransitRatelimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ddosL4: "ddos_l4"
        case .ddosL7: "ddos_l7"
        case .httpConfigSettings: "http_config_settings"
        case .httpCustomErrors: "http_custom_errors"
        case .httpLogCustomFields: "http_log_custom_fields"
        case .httpRatelimit: "http_ratelimit"
        case .httpRequestCacheSettings: "http_request_cache_settings"
        case .httpRequestDynamicRedirect: "http_request_dynamic_redirect"
        case .httpRequestFirewallCustom: "http_request_firewall_custom"
        case .httpRequestFirewallManaged: "http_request_firewall_managed"
        case .httpRequestLateTransform: "http_request_late_transform"
        case .httpRequestOrigin: "http_request_origin"
        case .httpRequestRedirect: "http_request_redirect"
        case .httpRequestSanitize: "http_request_sanitize"
        case .httpRequestSbfm: "http_request_sbfm"
        case .httpRequestTransform: "http_request_transform"
        case .httpResponseCacheSettings: "http_response_cache_settings"
        case .httpResponseCompression: "http_response_compression"
        case .httpResponseFirewallCustom: "http_response_firewall_custom"
        case .httpResponseFirewallManaged: "http_response_firewall_managed"
        case .httpResponseHeadersTransform: "http_response_headers_transform"
        case .magicTransit: "magic_transit"
        case .magicTransitIdsManaged: "magic_transit_ids_managed"
        case .magicTransitManaged: "magic_transit_managed"
        case .magicTransitRatelimit: "magic_transit_ratelimit"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update.Result.RulesetsRuleset {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managed
        case custom
        case root
        case zone
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update.Result.RulesetsRuleset {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ddosL4
        case ddosL7
        case httpConfigSettings
        case httpCustomErrors
        case httpLogCustomFields
        case httpRatelimit
        case httpRequestCacheSettings
        case httpRequestDynamicRedirect
        case httpRequestFirewallCustom
        case httpRequestFirewallManaged
        case httpRequestLateTransform
        case httpRequestOrigin
        case httpRequestRedirect
        case httpRequestSanitize
        case httpRequestSbfm
        case httpRequestTransform
        case httpResponseCacheSettings
        case httpResponseCompression
        case httpResponseFirewallCustom
        case httpResponseFirewallManaged
        case httpResponseHeadersTransform
        case magicTransit
        case magicTransitIdsManaged
        case magicTransitManaged
        case magicTransitRatelimit
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["id", "version", "last_updated", "name", "kind", "phase", "rules"]) {
                    return .rulesetsRuleset(try CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update.Result.RulesetsRuleset.coder.parse(json: json))
                }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .rulesetsRuleset(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update.Result.RulesetsRuleset.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsRuleset: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var version: String
        public var kind: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update.Result.RulesetsRuleset.Kind
        public var phase: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update.Result.RulesetsRuleset.Phase
        public var rules: [Cloudflare.RulesetsResponseRule]
        public var description: String?

        public init(
            id: String,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            version: String,
            kind: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update.Result.RulesetsRuleset.Kind,
            phase: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update.Result.RulesetsRuleset.Phase,
            rules: [Cloudflare.RulesetsResponseRule],
            description: String? = nil
        ) {
            self.id = id
            self.lastUpdated = lastUpdated
            self.name = name
            self.version = version
            self.kind = kind
            self.phase = phase
            self.rules = rules
            self.description = description
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update.Success {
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

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case rulesetsRuleset(CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update.Result.RulesetsRuleset)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete.Result.RulesetsRuleset.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "managed": .managed
            case "custom": .custom
            case "root": .root
            case "zone": .zone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .managed: "managed"
        case .custom: "custom"
        case .root: "root"
        case .zone: "zone"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete.Result.RulesetsRuleset.Phase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ddos_l4": .ddosL4
            case "ddos_l7": .ddosL7
            case "http_config_settings": .httpConfigSettings
            case "http_custom_errors": .httpCustomErrors
            case "http_log_custom_fields": .httpLogCustomFields
            case "http_ratelimit": .httpRatelimit
            case "http_request_cache_settings": .httpRequestCacheSettings
            case "http_request_dynamic_redirect": .httpRequestDynamicRedirect
            case "http_request_firewall_custom": .httpRequestFirewallCustom
            case "http_request_firewall_managed": .httpRequestFirewallManaged
            case "http_request_late_transform": .httpRequestLateTransform
            case "http_request_origin": .httpRequestOrigin
            case "http_request_redirect": .httpRequestRedirect
            case "http_request_sanitize": .httpRequestSanitize
            case "http_request_sbfm": .httpRequestSbfm
            case "http_request_transform": .httpRequestTransform
            case "http_response_cache_settings": .httpResponseCacheSettings
            case "http_response_compression": .httpResponseCompression
            case "http_response_firewall_custom": .httpResponseFirewallCustom
            case "http_response_firewall_managed": .httpResponseFirewallManaged
            case "http_response_headers_transform": .httpResponseHeadersTransform
            case "magic_transit": .magicTransit
            case "magic_transit_ids_managed": .magicTransitIdsManaged
            case "magic_transit_managed": .magicTransitManaged
            case "magic_transit_ratelimit": .magicTransitRatelimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ddosL4: "ddos_l4"
        case .ddosL7: "ddos_l7"
        case .httpConfigSettings: "http_config_settings"
        case .httpCustomErrors: "http_custom_errors"
        case .httpLogCustomFields: "http_log_custom_fields"
        case .httpRatelimit: "http_ratelimit"
        case .httpRequestCacheSettings: "http_request_cache_settings"
        case .httpRequestDynamicRedirect: "http_request_dynamic_redirect"
        case .httpRequestFirewallCustom: "http_request_firewall_custom"
        case .httpRequestFirewallManaged: "http_request_firewall_managed"
        case .httpRequestLateTransform: "http_request_late_transform"
        case .httpRequestOrigin: "http_request_origin"
        case .httpRequestRedirect: "http_request_redirect"
        case .httpRequestSanitize: "http_request_sanitize"
        case .httpRequestSbfm: "http_request_sbfm"
        case .httpRequestTransform: "http_request_transform"
        case .httpResponseCacheSettings: "http_response_cache_settings"
        case .httpResponseCompression: "http_response_compression"
        case .httpResponseFirewallCustom: "http_response_firewall_custom"
        case .httpResponseFirewallManaged: "http_response_firewall_managed"
        case .httpResponseHeadersTransform: "http_response_headers_transform"
        case .magicTransit: "magic_transit"
        case .magicTransitIdsManaged: "magic_transit_ids_managed"
        case .magicTransitManaged: "magic_transit_managed"
        case .magicTransitRatelimit: "magic_transit_ratelimit"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete.Result.RulesetsRuleset {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managed
        case custom
        case root
        case zone
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete.Result.RulesetsRuleset {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ddosL4
        case ddosL7
        case httpConfigSettings
        case httpCustomErrors
        case httpLogCustomFields
        case httpRatelimit
        case httpRequestCacheSettings
        case httpRequestDynamicRedirect
        case httpRequestFirewallCustom
        case httpRequestFirewallManaged
        case httpRequestLateTransform
        case httpRequestOrigin
        case httpRequestRedirect
        case httpRequestSanitize
        case httpRequestSbfm
        case httpRequestTransform
        case httpResponseCacheSettings
        case httpResponseCompression
        case httpResponseFirewallCustom
        case httpResponseFirewallManaged
        case httpResponseHeadersTransform
        case magicTransit
        case magicTransitIdsManaged
        case magicTransitManaged
        case magicTransitRatelimit
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["id", "version", "last_updated", "name", "kind", "phase", "rules"]) {
                    return .rulesetsRuleset(try CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete.Result.RulesetsRuleset.coder.parse(json: json))
                }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .rulesetsRuleset(let value): try CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete.Result.RulesetsRuleset.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsRuleset: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var version: String
        public var kind: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete.Result.RulesetsRuleset.Kind
        public var phase: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete.Result.RulesetsRuleset.Phase
        public var rules: [Cloudflare.RulesetsResponseRule]
        public var description: String?

        public init(
            id: String,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            version: String,
            kind: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete.Result.RulesetsRuleset.Kind,
            phase: CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete.Result.RulesetsRuleset.Phase,
            rules: [Cloudflare.RulesetsResponseRule],
            description: String? = nil
        ) {
            self.id = id
            self.lastUpdated = lastUpdated
            self.name = name
            self.version = version
            self.kind = kind
            self.phase = phase
            self.rules = rules
            self.description = description
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete.Success {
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

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case rulesetsRuleset(CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete.Result.RulesetsRuleset)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
