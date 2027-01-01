public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CloudflareContracts22.Accounts.Logpush {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transformers: Transformers.Interface, Sendable {
        public protocol Interface {
            var preview: CloudflareContracts22.Accounts.Logpush.Transformers.Preview { get }
            var content: CloudflareContracts22.Accounts.Logpush.Transformers.Content { get }
            var versions: CloudflareContracts22.Accounts.Logpush.Transformers.Versions { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.LogpushTransformerResponseCollection
            func create(
                accountId: String,
                _ request: CloudflareContracts22.Accounts.Logpush.Transformers.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.LogpushTransformerResponseSingle
            func get(accountId: String, transformerId: Int64) async throws(Cloudflare.Failure) -> Cloudflare.LogpushTransformerResponseSingle
            func replace(
                accountId: String,
                transformerId: Int64,
                _ request: CloudflareContracts22.Accounts.Logpush.Transformers.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.LogpushTransformerResponseSingle
            func delete(accountId: String, transformerId: Int64) async throws(Cloudflare.Failure) -> Cloudflare.LogpushTransformerDeleteResponse
        }
    }
}

extension CloudflareContracts22.Accounts.Logpush.Transformers: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logpush.Transformers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "logpush/transformers"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushTransformerResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushTransformerResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logpush.Transformers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "logpush/transformers"
        HTTP.Body.json(CloudflareContracts22.Accounts.Logpush.Transformers.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushTransformerResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushTransformerResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logpush.Transformers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "logpush/transformers"
        \.transformerId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushTransformerResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushTransformerResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logpush.Transformers.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "logpush/transformers"
        \.transformerId
        HTTP.Body.json(CloudflareContracts22.Accounts.Logpush.Transformers.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushTransformerResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushTransformerResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logpush.Transformers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "logpush/transformers"
        \.transformerId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushTransformerDeleteResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushTransformerDeleteResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logpush.Transformers {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.Logpush.Transformers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var name: String
        public var description: String?

        public init(code: String, name: String, description: String? = nil) {
            self.code = code
            self.name = name
            self.description = description
        }
    }
}

extension CloudflareContracts22.Accounts.Logpush.Transformers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var code: String?
        public var description: String?

        public init(name: String, code: String? = nil, description: String? = nil) {
            self.name = name
            self.code = code
            self.description = description
        }
    }
}

extension CloudflareContracts22.Accounts.Logpush.Validate.Destination {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Exists: Exists.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts22.Accounts.Logpush.Validate.Destination.Exists.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.LogpushDestinationExistsResponse
        }
    }
}

extension CloudflareContracts22.Accounts.Logpush.Validate.Destination.Exists: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logpush.Validate.Destination.Exists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "logpush/validate/destination/exists"
        HTTP.Body.json(CloudflareContracts22.Accounts.Logpush.Validate.Destination.Exists.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushDestinationExistsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushDestinationExistsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logpush.Validate.Destination.Exists {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.Logpush.Validate.Destination.Exists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.destinationConf = destinationConf
        }
    }
}

extension CloudflareContracts22.Accounts.Logpush.Validate.Destination.Exists.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "destinationConf": "hidden"
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts22.Accounts.Logpush.Validate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Destination: Destination.Interface, Sendable {
        public protocol Interface {
            var exists: CloudflareContracts22.Accounts.Logpush.Validate.Destination.Exists { get }
            func create(accountId: String, _ request: CloudflareContracts22.Accounts.Logpush.Validate.Destination.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.LogpushValidateResponse
        }
    }
}

extension CloudflareContracts22.Accounts.Logpush.Validate.Destination: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logpush.Validate.Destination.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "logpush/validate/destination"
        HTTP.Body.json(CloudflareContracts22.Accounts.Logpush.Validate.Destination.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushValidateResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushValidateResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logpush.Validate.Destination {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.Logpush.Validate.Destination.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.destinationConf = destinationConf
        }
    }
}

extension CloudflareContracts22.Accounts.Logpush.Validate.Destination.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "destinationConf": "hidden"
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts22.Accounts.Logpush.Validate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Origin: Origin.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, _ request: CloudflareContracts22.Accounts.Logpush.Validate.Origin.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.LogpushValidateResponse
        }
    }
}

extension CloudflareContracts22.Accounts.Logpush.Validate.Origin: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logpush.Validate.Origin.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "logpush/validate/origin"
        HTTP.Body.json(CloudflareContracts22.Accounts.Logpush.Validate.Origin.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushValidateResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushValidateResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logpush.Validate.Origin {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.Logpush.Validate.Origin.Request {
    @Coded(keys: .snake)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var logpullOptions: String?

        public init(logpullOptions: String? = nil) {
            self.logpullOptions = logpullOptions
        }
    }
}
