public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_11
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

extension CloudflareContracts21.Accounts.Intel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sinkholes: Sinkholes.Interface, Sendable {
        public protocol Interface {
            var ingresses: CloudflareContracts21.Accounts.Intel.Sinkholes.Ingresses { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.IntelSinkholesSinkholeCollectionResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts21.Accounts.Intel.Sinkholes.Request.Create
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts21.Accounts.Intel.Sinkholes.Reply.CreateHeaders, Cloudflare.IntelSinkholesSinkholeSingleResponse>
            func get(accountId: String, sinkholeId: String) async throws(Cloudflare.Failure) -> Cloudflare.IntelSinkholesSinkholeSingleResponse
            func replace(
                accountId: String,
                sinkholeId: String,
                _ request: CloudflareContracts21.Accounts.Intel.Sinkholes.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.IntelSinkholesApiResponseSingleEmpty
            func delete(accountId: String, sinkholeId: String) async throws(Cloudflare.Failure) -> Cloudflare.IntelSinkholesApiResponseSingleEmpty
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.Sinkholes: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.Sinkholes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "intel/sinkholes"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IntelSinkholesSinkholeCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IntelSinkholesSinkholeCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.Sinkholes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "intel/sinkholes"
        HTTP.Body.json(CloudflareContracts21.Accounts.Intel.Sinkholes.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts21.Accounts.Intel.Sinkholes.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Cloudflare.IntelSinkholesSinkholeSingleResponse.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts21.Accounts.Intel.Sinkholes.Reply.CreateHeaders.self), HTTP.Reply.JSON(Cloudflare.IntelSinkholesSinkholeSingleResponse.coder)),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts21.Accounts.Intel.Sinkholes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "intel/sinkholes"
        \.sinkholeId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IntelSinkholesSinkholeSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IntelSinkholesSinkholeSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.Sinkholes.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "intel/sinkholes"
        \.sinkholeId
        HTTP.Body.json(CloudflareContracts21.Accounts.Intel.Sinkholes.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IntelSinkholesApiResponseSingleEmpty.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IntelSinkholesApiResponseSingleEmpty.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.Sinkholes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "intel/sinkholes"
        \.sinkholeId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IntelSinkholesApiResponseSingleEmpty.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IntelSinkholesApiResponseSingleEmpty.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.Sinkholes {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Intel.Sinkholes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var r2Bucket: String?
        public var r2Id: String?
        public var r2Secret: String?

        public init(name: String, r2Bucket: String? = nil, r2Id: String? = nil, r2Secret: String? = nil) {
            self.name = name
            self.r2Bucket = r2Bucket
            self.r2Id = r2Id
            self.r2Secret = r2Secret
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.Sinkholes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var r2Bucket: String?
        public var r2Id: String?
        public var r2Secret: String?

        public init(name: String, r2Bucket: String? = nil, r2Id: String? = nil, r2Secret: String? = nil) {
            self.name = name
            self.r2Bucket = r2Bucket
            self.r2Id = r2Id
            self.r2Secret = r2Secret
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.Sinkholes {
    public enum Reply {}
}

extension CloudflareContracts21.Accounts.Intel.Sinkholes.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.Sinkholes.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts21.Accounts.Intel.Sinkholes.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension CloudflareContracts21.Accounts.Intel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Url: Url.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, _ query: CloudflareContracts21.Accounts.Intel.Url.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.IntelUrlIntelligenceSingleResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.Url: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.Url.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "intel/url"
        HTTP.Query.form(CloudflareContracts21.Accounts.Intel.Url.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IntelUrlIntelligenceSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IntelUrlIntelligenceSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.Url {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Intel.Url.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension CloudflareContracts21.Accounts.Intel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Whois: Whois.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, _ query: CloudflareContracts21.Accounts.Intel.Whois.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneWhoisSchemasSingleResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.Whois: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.Whois.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "intel/whois"
        HTTP.Query.form(CloudflareContracts21.Accounts.Intel.Whois.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CloudforceOneWhoisSchemasSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CloudforceOneWhoisSchemasSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.Whois {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Intel.Whois.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var domain: String?

        public init(domain: String? = nil) {
            self.domain = domain
        }
    }
}

extension CloudflareContracts21.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Intel: Intel.Interface, Sendable {
        public protocol Interface {
            var asn: CloudflareContracts21.Accounts.Intel.Asn { get }
            var attackSurfaceReport: CloudflareContracts21.Accounts.Intel.AttackSurfaceReport { get }
            var dns: CloudflareContracts21.Accounts.Intel.Dns { get }
            var domain: CloudflareContracts21.Accounts.Intel.Domain { get }
            var domainHistory: CloudflareContracts21.Accounts.Intel.DomainHistory { get }
            var indicatorFeeds: CloudflareContracts21.Accounts.Intel.IndicatorFeeds { get }
            var ip: CloudflareContracts21.Accounts.Intel.Ip { get }
            var ipLists: CloudflareContracts21.Accounts.Intel.IpLists { get }
            var miscategorization: CloudflareContracts21.Accounts.Intel.Miscategorization { get }
            var sinkholes: CloudflareContracts21.Accounts.Intel.Sinkholes { get }
            var url: CloudflareContracts21.Accounts.Intel.Url { get }
            var whois: CloudflareContracts21.Accounts.Intel.Whois { get }
        }
    }
}

extension CloudflareContracts21.Accounts.Intel: HTTP.Interface {}
