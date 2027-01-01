public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Coder
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CloudflareContracts22.Accounts.Logpush.Ownership {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts22.Accounts.Logpush.Ownership.Validate.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.LogpushValidateOwnershipResponse
        }
    }
}

extension CloudflareContracts22.Accounts.Logpush.Ownership.Validate: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logpush.Ownership.Validate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "logpush/ownership/validate"
        HTTP.Body.json(CloudflareContracts22.Accounts.Logpush.Ownership.Validate.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushValidateOwnershipResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushValidateOwnershipResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logpush.Ownership.Validate {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.Logpush.Ownership.Validate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var ownershipChallenge: String

        public init(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>, ownershipChallenge: String) {
            self.destinationConf = destinationConf
            self.ownershipChallenge = ownershipChallenge
        }
    }
}

extension CloudflareContracts22.Accounts.Logpush.Ownership.Validate.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "destinationConf": "hidden",
                "ownershipChallenge": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts22.Accounts.Logpush {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ownership: Ownership.Interface, Sendable {
        public protocol Interface {
            var validate: CloudflareContracts22.Accounts.Logpush.Ownership.Validate { get }
            func create(accountId: String, _ request: CloudflareContracts22.Accounts.Logpush.Ownership.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.LogpushGetOwnershipResponse
        }
    }
}

extension CloudflareContracts22.Accounts.Logpush.Ownership: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logpush.Ownership.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "logpush/ownership"
        HTTP.Body.json(CloudflareContracts22.Accounts.Logpush.Ownership.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushGetOwnershipResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushGetOwnershipResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logpush.Ownership {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.Logpush.Ownership.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.destinationConf = destinationConf
        }
    }
}

extension CloudflareContracts22.Accounts.Logpush.Ownership.Request.Create: Swift.CustomReflectable {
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

extension CloudflareContracts22.Accounts.Logpush.Transformers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts22.Accounts.Logpush.Transformers.Preview.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.LogpushTransformerPreviewResponse
        }
    }
}

extension CloudflareContracts22.Accounts.Logpush.Transformers.Preview: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logpush.Transformers.Preview.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "logpush/transformers/preview"
        HTTP.Body.json(CloudflareContracts22.Accounts.Logpush.Transformers.Preview.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushTransformerPreviewResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushTransformerPreviewResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logpush.Transformers.Preview {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.Logpush.Transformers.Preview.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var input: JSON
        public var sql: String

        public init(input: JSON, sql: String) {
            self.input = input
            self.sql = sql
        }
    }
}

extension CloudflareContracts22.Accounts.Logpush.Transformers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                transformerId: Int64,
                _ query: CloudflareContracts22.Accounts.Logpush.Transformers.Content.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.LogpushTransformerContentResponse
        }
    }
}

extension CloudflareContracts22.Accounts.Logpush.Transformers.Content: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logpush.Transformers.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "logpush/transformers"
        \.transformerId
        "content"
        HTTP.Query.form(CloudflareContracts22.Accounts.Logpush.Transformers.Content.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushTransformerContentResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushTransformerContentResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logpush.Transformers.Content {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.Logpush.Transformers.Content.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var versionId: Int64?

        public init(versionId: Int64? = nil) {
            self.versionId = versionId
        }
    }
}

extension CloudflareContracts22.Accounts.Logpush.Transformers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                transformerId: Int64,
                _ query: CloudflareContracts22.Accounts.Logpush.Transformers.Versions.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.LogpushTransformerVersionResponseCollection
        }
    }
}

extension CloudflareContracts22.Accounts.Logpush.Transformers.Versions: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logpush.Transformers.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "logpush/transformers"
        \.transformerId
        "versions"
        HTTP.Query.form(CloudflareContracts22.Accounts.Logpush.Transformers.Versions.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushTransformerVersionResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushTransformerVersionResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logpush.Transformers.Versions {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.Logpush.Transformers.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?

        public init(limit: Int64? = nil) {
            self.limit = limit
        }
    }
}
