public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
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

extension CloudflareContracts16.Accounts.Calls.Apps.Secrets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rotate: Rotate.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                appId: String
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts16.Accounts.Calls.Apps.Secrets.Rotate.Reply.CreateHeaders, Cloudflare.CallsAppSecretRotationResponse>
        }
    }
}

extension CloudflareContracts16.Accounts.Calls.Apps.Secrets.Rotate: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Calls.Apps.Secrets.Rotate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "calls/apps"
        \.appId
        "secrets/rotate"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts16.Accounts.Calls.Apps.Secrets.Rotate.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Cloudflare.CallsAppSecretRotationResponse.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts16.Accounts.Calls.Apps.Secrets.Rotate.Reply.CreateHeaders.self), HTTP.Reply.JSON(Cloudflare.CallsAppSecretRotationResponse.coder)),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts16.Accounts.Calls.Apps.Secrets.Rotate {
    public enum Reply {}
}

extension CloudflareContracts16.Accounts.Calls.Apps.Secrets.Rotate.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var cacheControl: String?

        public init(cacheControl: String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}

extension CloudflareContracts16.Accounts.Calls.Apps.Secrets.Rotate.Reply.CreateHeaders {
    public static var names: [String] { ["Cache-Control"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cacheControl: values.cacheControl)
    }

    public var values: Values { .init(cacheControl: cacheControl) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts16.Accounts.Calls.Apps.Secrets.Rotate.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Cache-Control")
        public var cacheControl: String?

        public init(cacheControl: String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}

extension CloudflareContracts16.Accounts.Calls.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            var rotate: CloudflareContracts16.Accounts.Calls.Apps.Secrets.Rotate { get }
        }
    }
}

extension CloudflareContracts16.Accounts.Calls.Apps.Secrets: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Calls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            var secrets: CloudflareContracts16.Accounts.Calls.Apps.Secrets { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.CallsAppResponseCollection
            func create(accountId: String, _ request: CloudflareContracts16.Accounts.Calls.Apps.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.CallsAppResponseSingleWithSecret
            func get(accountId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.CallsAppResponseSingle
            func replace(accountId: String, appId: String, _ request: CloudflareContracts16.Accounts.Calls.Apps.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.CallsAppResponseSingle
            func delete(accountId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.CallsAppResponseSingle
        }
    }
}

extension CloudflareContracts16.Accounts.Calls.Apps: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Calls.Apps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "calls/apps"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CallsAppResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CallsAppResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Calls.Apps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "calls/apps"
        HTTP.Body.json(CloudflareContracts16.Accounts.Calls.Apps.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CallsAppResponseSingleWithSecret.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CallsAppResponseSingleWithSecret.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Calls.Apps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "calls/apps"
        \.appId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CallsAppResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CallsAppResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Calls.Apps.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "calls/apps"
        \.appId
        HTTP.Body.json(CloudflareContracts16.Accounts.Calls.Apps.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CallsAppResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CallsAppResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Calls.Apps.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "calls/apps"
        \.appId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CallsAppResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CallsAppResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Calls.Apps {
    public enum Request {}
}

extension CloudflareContracts16.Accounts.Calls.Apps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension CloudflareContracts16.Accounts.Calls.Apps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension CloudflareContracts16.Accounts.Calls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TurnKeys: TurnKeys.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.CallsTurnKeyCollection
            func create(accountId: String, _ request: CloudflareContracts16.Accounts.Calls.TurnKeys.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.CallsTurnKeySingleWithSecret
            func get(accountId: String, keyId: String) async throws(Cloudflare.Failure) -> Cloudflare.CallsTurnKeyResponseSingle
            func replace(
                accountId: String,
                keyId: String,
                _ request: CloudflareContracts16.Accounts.Calls.TurnKeys.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CallsTurnKeyResponseSingle
            func delete(accountId: String, keyId: String) async throws(Cloudflare.Failure) -> Cloudflare.CallsTurnKeyResponseSingle
        }
    }
}

extension CloudflareContracts16.Accounts.Calls.TurnKeys: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Calls.TurnKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "calls/turn_keys"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CallsTurnKeyCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CallsTurnKeyCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Calls.TurnKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "calls/turn_keys"
        HTTP.Body.json(CloudflareContracts16.Accounts.Calls.TurnKeys.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CallsTurnKeySingleWithSecret.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CallsTurnKeySingleWithSecret.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Calls.TurnKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "calls/turn_keys"
        \.keyId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CallsTurnKeyResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CallsTurnKeyResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Calls.TurnKeys.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "calls/turn_keys"
        \.keyId
        HTTP.Body.json(CloudflareContracts16.Accounts.Calls.TurnKeys.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CallsTurnKeyResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CallsTurnKeyResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Calls.TurnKeys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "calls/turn_keys"
        \.keyId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CallsTurnKeyResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CallsTurnKeyResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Calls.TurnKeys {
    public enum Request {}
}

extension CloudflareContracts16.Accounts.Calls.TurnKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension CloudflareContracts16.Accounts.Calls.TurnKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}
