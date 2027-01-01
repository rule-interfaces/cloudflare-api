public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Coder
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts17.Accounts.DataSecurity.Posture {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var evaluate: CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate { get }
            var jobs: CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Jobs { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.PostureWebhookListResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.Create
            func get(accountId: String, webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.PostureWebhookResponse
            func replace(
                accountId: String,
                webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.Replace
            func delete(accountId: String, webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.PostureApiResponseCommon
            func evaluateWebhookId(
                accountId: String,
                webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.EvaluateWebhookId
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "data-security/posture/webhooks"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureWebhookListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureWebhookListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "data-security/posture/webhooks"
        HTTP.Body.json(CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "data-security/posture/webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureWebhookResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureWebhookResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "data-security/posture/webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "data-security/posture/webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.EvaluateWebhookId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "data-security/posture/webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "evaluate"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.EvaluateWebhookId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.EvaluateWebhookId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var authenticationType: CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Create.AuthenticationType
        public var destinationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var label: String
        public var headers: [Cloudflare.PostureWebhookHeaderInput]?
        public var signingSecret: String?
        public var status: CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Create.Status?

        public init(
            authenticationType: CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Create.AuthenticationType,
            destinationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            label: String,
            headers: [Cloudflare.PostureWebhookHeaderInput]? = nil,
            signingSecret: String? = nil,
            status: CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Create.Status? = nil
        ) {
            self.authenticationType = authenticationType
            self.destinationUrl = destinationUrl
            self.label = label
            self.headers = headers
            self.signingSecret = signingSecret
            self.status = status
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var authenticationType: CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Replace.AuthenticationType
        public var destinationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var label: String
        public var status: CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Replace.Status
        public var headers: [Cloudflare.PostureWebhookHeaderInput]?
        public var signingSecret: String?

        public init(
            authenticationType: CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Replace.AuthenticationType,
            destinationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            label: String,
            status: CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Replace.Status,
            headers: [Cloudflare.PostureWebhookHeaderInput]? = nil,
            signingSecret: String? = nil
        ) {
            self.authenticationType = authenticationType
            self.destinationUrl = destinationUrl
            self.label = label
            self.status = status
            self.headers = headers
            self.signingSecret = signingSecret
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks {
    public enum Reply {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.Create.Errors]
        public var messages: [CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.Create.Messages]
        public var success: Bool
        public var result: Cloudflare.PostureWebhook?

        public init(
            errors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.Create.Errors],
            messages: [CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.Create.Messages],
            success: Bool,
            result: Cloudflare.PostureWebhook? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.Replace.Errors]
        public var messages: [CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.Replace.Messages]
        public var success: Bool
        public var result: Cloudflare.PostureWebhook?

        public init(
            errors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.Replace.Errors],
            messages: [CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.Replace.Messages],
            success: Bool,
            result: Cloudflare.PostureWebhook? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluateWebhookId: Hashable, Sendable, JSON.Coded {
        public var errors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.EvaluateWebhookId.Errors]
        public var messages: [CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.EvaluateWebhookId.Messages]
        public var success: Bool
        public var result: Cloudflare.PostureEvaluateNewWebhookResponse?

        public init(
            errors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.EvaluateWebhookId.Errors],
            messages: [CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.EvaluateWebhookId.Messages],
            success: Bool,
            result: Cloudflare.PostureEvaluateNewWebhookResponse? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Create.AuthenticationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Basic Auth": .basicAuth
            case "None": .none
            case "Bearer Auth": .bearerAuth
            case "Static Headers": .staticHeaders
            case "HMAC-Signing": .hmacSigning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basicAuth: "Basic Auth"
        case .none: "None"
        case .bearerAuth: "Bearer Auth"
        case .staticHeaders: "Static Headers"
        case .hmacSigning: "HMAC-Signing"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Create {
    public enum AuthenticationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicAuth
        case none
        case bearerAuth
        case staticHeaders
        case hmacSigning
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "authenticationType": authenticationType as Any,
                "destinationUrl": destinationUrl as Any,
                "label": label as Any,
                "headers": headers as Any,
                "signingSecret": signingSecret.map { _ in "hidden" } as Any,
                "status": status as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Replace.AuthenticationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Basic Auth": .basicAuth
            case "None": .none
            case "Bearer Auth": .bearerAuth
            case "Static Headers": .staticHeaders
            case "HMAC-Signing": .hmacSigning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basicAuth: "Basic Auth"
        case .none: "None"
        case .bearerAuth: "Bearer Auth"
        case .staticHeaders: "Static Headers"
        case .hmacSigning: "HMAC-Signing"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Replace.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Replace {
    public enum AuthenticationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicAuth
        case none
        case bearerAuth
        case staticHeaders
        case hmacSigning
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Replace: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "authenticationType": authenticationType as Any,
                "destinationUrl": destinationUrl as Any,
                "label": label as Any,
                "status": status as Any,
                "headers": headers as Any,
                "signingSecret": signingSecret.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.EvaluateWebhookId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.EvaluateWebhookId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Posture: Posture.Interface, Sendable {
        public protocol Interface {
            var actions: CloudflareContracts17.Accounts.DataSecurity.Posture.Actions { get }
            var assetSchemas: CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas { get }
            var content: CloudflareContracts17.Accounts.DataSecurity.Posture.Content { get }
            var exports: CloudflareContracts17.Accounts.DataSecurity.Posture.Exports { get }
            var findingTypes: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes { get }
            var findings: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings { get }
            var policies: CloudflareContracts17.Accounts.DataSecurity.Posture.Policies { get }
            var policyLogs: CloudflareContracts17.Accounts.DataSecurity.Posture.PolicyLogs { get }
            var remediations: CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations { get }
            var webhooks: CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks { get }
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture: HTTP.Interface {}

extension CloudflareContracts17.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DataSecurity: DataSecurity.Interface, Sendable {
        public protocol Interface {
            var posture: CloudflareContracts17.Accounts.DataSecurity.Posture { get }
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity: HTTP.Interface {}
