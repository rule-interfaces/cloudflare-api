public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_7
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts19.Accounts.Firewall {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccessRules: AccessRules.Interface, Sendable {
        public protocol Interface {
            var rules: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules { get }
        }
    }
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Firewall.PayloadLogging {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Key: Key.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallPayloadLoggingKeyResponseSingle
            func replace(
                accountId: String,
                _ request: CloudflareContracts19.Accounts.Firewall.PayloadLogging.Key.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallPayloadLoggingKeyResponseSingle
            func delete(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallPayloadLoggingKeyResponseSingle
        }
    }
}

extension CloudflareContracts19.Accounts.Firewall.PayloadLogging.Key: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Firewall.PayloadLogging.Key.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "firewall/payload_logging/key"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallPayloadLoggingKeyResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallPayloadLoggingKeyResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Firewall.PayloadLogging.Key.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "firewall/payload_logging/key"
        HTTP.Body.json(CloudflareContracts19.Accounts.Firewall.PayloadLogging.Key.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallPayloadLoggingKeyResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallPayloadLoggingKeyResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Firewall.PayloadLogging.Key.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "firewall/payload_logging/key"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallPayloadLoggingKeyResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallPayloadLoggingKeyResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Firewall.PayloadLogging.Key {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.Firewall.PayloadLogging.Key.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var publicKey: String

        public init(publicKey: String) {
            self.publicKey = publicKey
        }
    }
}

extension CloudflareContracts19.Accounts.Firewall {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PayloadLogging: PayloadLogging.Interface, Sendable {
        public protocol Interface {
            var key: CloudflareContracts19.Accounts.Firewall.PayloadLogging.Key { get }
        }
    }
}

extension CloudflareContracts19.Accounts.Firewall.PayloadLogging: HTTP.Interface {}

extension CloudflareContracts19.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Firewall: Firewall.Interface, Sendable {
        public protocol Interface {
            var accessRules: CloudflareContracts19.Accounts.Firewall.AccessRules { get }
            var payloadLogging: CloudflareContracts19.Accounts.Firewall.PayloadLogging { get }
        }
    }
}

extension CloudflareContracts19.Accounts.Firewall: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Flagship.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Definitions: Definitions.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                appId: String,
                _ query: CloudflareContracts19.Accounts.Flagship.Apps.Definitions.Request.GetQuery,
                _ headers: CloudflareContracts19.Accounts.Flagship.Apps.Definitions.Request.GetHeaders
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts19.Accounts.Flagship.Apps.Definitions.Reply.GetHeaders, Cloudflare.FlagshipFlagDefinitions>
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Definitions: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Flagship.Apps.Definitions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "flagship/apps"
        \.appId
        "definitions"
        HTTP.Query.form(CloudflareContracts19.Accounts.Flagship.Apps.Definitions.Request.GetQuery.self)
        HTTP.Header.record(CloudflareContracts19.Accounts.Flagship.Apps.Definitions.Request.GetHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts19.Accounts.Flagship.Apps.Definitions.Reply.GetHeaders>,
                HTTP.Reply.JSON<Cloudflare.FlagshipFlagDefinitions.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts19.Accounts.Flagship.Apps.Definitions.Reply.GetHeaders.self), HTTP.Reply.JSON(Cloudflare.FlagshipFlagDefinitions.coder)),
            or: Cloudflare.Failure.refusal
        )
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Definitions {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Definitions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("flagConfigEtag")
        public var flagConfigEtag: String?

        public init(flagConfigEtag: String? = nil) {
            self.flagConfigEtag = flagConfigEtag
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Definitions.Request {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var ifNoneMatch: String?
        public var flagshipEventStream: String?

        public init(ifNoneMatch: String? = nil, flagshipEventStream: String? = nil) {
            self.ifNoneMatch = ifNoneMatch
            self.flagshipEventStream = flagshipEventStream
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Definitions {
    public enum Reply {}
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Definitions.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Definitions.Request.GetHeaders {
    public static var names: [String] { ["If-None-Match", "Flagship-Event-Stream"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifNoneMatch: values.ifNoneMatch, flagshipEventStream: values.flagshipEventStream)
    }

    public var values: Values { .init(ifNoneMatch: ifNoneMatch, flagshipEventStream: flagshipEventStream) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Definitions.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("Flagship-Event-Stream")
        public var flagshipEventStream: String?

        public init(ifNoneMatch: String? = nil, flagshipEventStream: String? = nil) {
            self.ifNoneMatch = ifNoneMatch
            self.flagshipEventStream = flagshipEventStream
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Definitions.Reply.GetHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Definitions.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evaluate: Evaluate.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                appId: String,
                _ query: CloudflareContracts19.Accounts.Flagship.Apps.Evaluate.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.FlagshipEvaluationResult
            func create(
                accountId: String,
                appId: String,
                _ request: CloudflareContracts19.Accounts.Flagship.Apps.Evaluate.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.FlagshipEvaluationResult
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Evaluate: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Flagship.Apps.Evaluate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "flagship/apps"
        \.appId
        "evaluate"
        HTTP.Query.form(CloudflareContracts19.Accounts.Flagship.Apps.Evaluate.Request.GetQuery.self)
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Evaluate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "flagship/apps"
        \.appId
        "evaluate"
        HTTP.Body.json(CloudflareContracts19.Accounts.Flagship.Apps.Evaluate.Request.Create.self)
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Evaluate {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Evaluate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("flagKey")
        public var flagKey: String
        @Named("targetingKey")
        public var targetingKey: String?

        public init(flagKey: String, targetingKey: String? = nil) {
            self.flagKey = flagKey
            self.targetingKey = targetingKey
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Evaluate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("flagKey")
        public var flagKey: String
        public var context: [String: Cloudflare.FlagshipJsonValue]?

        public init(flagKey: String, context: [String: Cloudflare.FlagshipJsonValue]? = nil) {
            self.flagKey = flagKey
            self.context = context
        }
    }
}
