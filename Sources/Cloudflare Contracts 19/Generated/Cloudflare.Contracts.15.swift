public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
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

extension CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Flags: Flags.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                appId: String,
                _ query: CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Request.CreateQuery,
                _ headers: CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Request.CreateHeaders,
                _ request: CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Request.Create
            ) async throws(Cloudflare.Failure)
                -> HTTP.Reply.Message<CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Reply.CreateHeaders, Cloudflare.FlagshipOfrepBulkEvaluationResponse>
            func update(
                accountId: String,
                appId: String,
                flagKey: String,
                _ request: CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.FlagshipOfrepEvaluationSuccess
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "flagship/apps"
        \.appId
        "ofrep/v1/evaluate/flags"
        HTTP.Query.form(CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Request.CreateQuery.self)
        HTTP.Header.record(CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Request.CreateHeaders.self)
        HTTP.Body.json(CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Cloudflare.FlagshipOfrepBulkEvaluationResponse.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Cloudflare.FlagshipOfrepBulkEvaluationResponse.coder)
            ),
            or: Cloudflare.Failure.refusal
        )
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "flagship/apps"
        \.appId
        "ofrep/v1/evaluate/flags"
        \.flagKey
        HTTP.Body.json(CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Request.Update.self)
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("flagConfigEtag")
        public var flagConfigEtag: String?

        public init(flagConfigEtag: String? = nil) {
            self.flagConfigEtag = flagConfigEtag
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var ifNoneMatch: String?
        public var flagshipEventStream: String?

        public init(ifNoneMatch: String? = nil, flagshipEventStream: String? = nil) {
            self.ifNoneMatch = ifNoneMatch
            self.flagshipEventStream = flagshipEventStream
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var context: [String: Cloudflare.FlagshipJsonValue]?

        public init(context: [String: Cloudflare.FlagshipJsonValue]? = nil) {
            self.context = context
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var context: [String: Cloudflare.FlagshipJsonValue]?

        public init(context: [String: Cloudflare.FlagshipJsonValue]? = nil) {
            self.context = context
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags {
    public enum Reply {}
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Request.CreateHeaders {
    public static var names: [String] { ["If-None-Match", "Flagship-Event-Stream"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifNoneMatch: values.ifNoneMatch, flagshipEventStream: values.flagshipEventStream)
    }

    public var values: Values { .init(ifNoneMatch: ifNoneMatch, flagshipEventStream: flagshipEventStream) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Request.CreateHeaders {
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

extension CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Reply.CreateHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evaluate: Evaluate.Interface, Sendable {
        public protocol Interface {
            var flags: CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags { get }
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate: HTTP.Interface {}
