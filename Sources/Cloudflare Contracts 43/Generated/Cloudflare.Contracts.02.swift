public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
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
import JSON

extension CloudflareContracts43.Cws.Categories.Applications.Versions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Latest: Latest.Interface, Sendable {
        public protocol Interface {
            func get(
                applicationKey: String,
                _ headers: CloudflareContracts43.Cws.Categories.Applications.Versions.Latest.Request.GetHeaders
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts43.Cws.Categories.Applications.Versions.Latest.Reply.GetHeaders, Cloudflare.CwsResponseCategoryVersion>
        }
    }
}

extension CloudflareContracts43.Cws.Categories.Applications.Versions.Latest: HTTP.Interface {}

extension CloudflareContracts43.Cws.Categories.Applications.Versions.Latest.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/cws/categories/applications"
        \.applicationKey
        "versions/latest"
        HTTP.Header.record(CloudflareContracts43.Cws.Categories.Applications.Versions.Latest.Request.GetHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts43.Cws.Categories.Applications.Versions.Latest.Reply.GetHeaders>,
                HTTP.Reply.JSON<Cloudflare.CwsResponseCategoryVersion.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts43.Cws.Categories.Applications.Versions.Latest.Reply.GetHeaders.self), HTTP.Reply.JSON(Cloudflare.CwsResponseCategoryVersion.coder)),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts43.Cws.Categories.Applications.Versions.Latest {
    public enum Request {}
}

extension CloudflareContracts43.Cws.Categories.Applications.Versions.Latest.Request {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var ifNoneMatch: String?

        public init(ifNoneMatch: String? = nil) {
            self.ifNoneMatch = ifNoneMatch
        }
    }
}

extension CloudflareContracts43.Cws.Categories.Applications.Versions.Latest {
    public enum Reply {}
}

extension CloudflareContracts43.Cws.Categories.Applications.Versions.Latest.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var cacheControl: String?
        public var eTag: String?

        public init(cacheControl: String? = nil, eTag: String? = nil) {
            self.cacheControl = cacheControl
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts43.Cws.Categories.Applications.Versions.Latest.Request.GetHeaders {
    public static var names: [String] { ["If-None-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifNoneMatch: values.ifNoneMatch)
    }

    public var values: Values { .init(ifNoneMatch: ifNoneMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts43.Cws.Categories.Applications.Versions.Latest.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-None-Match")
        public var ifNoneMatch: String?

        public init(ifNoneMatch: String? = nil) {
            self.ifNoneMatch = ifNoneMatch
        }
    }
}

extension CloudflareContracts43.Cws.Categories.Applications.Versions.Latest.Reply.GetHeaders {
    public static var names: [String] { ["Cache-Control", "ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cacheControl: values.cacheControl, eTag: values.eTag)
    }

    public var values: Values { .init(cacheControl: cacheControl, eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts43.Cws.Categories.Applications.Versions.Latest.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Cache-Control")
        public var cacheControl: String?
        @Named("ETag")
        public var eTag: String?

        public init(cacheControl: String? = nil, eTag: String? = nil) {
            self.cacheControl = cacheControl
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts43.Cws.Categories.Applications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            var latest: CloudflareContracts43.Cws.Categories.Applications.Versions.Latest { get }
            func list(
                applicationKey: String,
                _ query: CloudflareContracts43.Cws.Categories.Applications.Versions.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseCategoryVersionSummary
            func get(
                applicationKey: String,
                versionTag: String
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts43.Cws.Categories.Applications.Versions.Reply.GetHeaders, Cloudflare.CwsResponseCategoryVersion>
        }
    }
}

extension CloudflareContracts43.Cws.Categories.Applications.Versions: HTTP.Interface {}

extension CloudflareContracts43.Cws.Categories.Applications.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/cws/categories/applications"
        \.applicationKey
        "versions"
        HTTP.Query.form(CloudflareContracts43.Cws.Categories.Applications.Versions.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsPageResponseCategoryVersionSummary.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsPageResponseCategoryVersionSummary.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Cws.Categories.Applications.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/cws/categories/applications/{}/versions/latest")
        "client/v4/cws/categories/applications"
        \.applicationKey
        "versions"
        \.versionTag
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts43.Cws.Categories.Applications.Versions.Reply.GetHeaders>,
                HTTP.Reply.JSON<Cloudflare.CwsResponseCategoryVersion.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts43.Cws.Categories.Applications.Versions.Reply.GetHeaders.self), HTTP.Reply.JSON(Cloudflare.CwsResponseCategoryVersion.coder)),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts43.Cws.Categories.Applications.Versions {
    public enum Request {}
}

extension CloudflareContracts43.Cws.Categories.Applications.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?

        public init(cursor: String? = nil, perPage: Int64? = nil) {
            self.cursor = cursor
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts43.Cws.Categories.Applications.Versions {
    public enum Reply {}
}

extension CloudflareContracts43.Cws.Categories.Applications.Versions.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var cacheControl: String?
        public var eTag: String?

        public init(cacheControl: String? = nil, eTag: String? = nil) {
            self.cacheControl = cacheControl
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts43.Cws.Categories.Applications.Versions.Reply.GetHeaders {
    public static var names: [String] { ["Cache-Control", "ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cacheControl: values.cacheControl, eTag: values.eTag)
    }

    public var values: Values { .init(cacheControl: cacheControl, eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts43.Cws.Categories.Applications.Versions.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Cache-Control")
        public var cacheControl: String?
        @Named("ETag")
        public var eTag: String?

        public init(cacheControl: String? = nil, eTag: String? = nil) {
            self.cacheControl = cacheControl
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts43.Cws.Categories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Applications: Applications.Interface, Sendable {
        public protocol Interface {
            var versions: CloudflareContracts43.Cws.Categories.Applications.Versions { get }
            func list(_ query: CloudflareContracts43.Cws.Categories.Applications.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseCategoryApplication
        }
    }
}

extension CloudflareContracts43.Cws.Categories.Applications: HTTP.Interface {}

extension CloudflareContracts43.Cws.Categories.Applications.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/cws/categories/applications"
        HTTP.Query.form(CloudflareContracts43.Cws.Categories.Applications.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsPageResponseCategoryApplication.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsPageResponseCategoryApplication.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Cws.Categories.Applications {
    public enum Request {}
}

extension CloudflareContracts43.Cws.Categories.Applications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?
        public var name: String?

        public init(cursor: String? = nil, perPage: Int64? = nil, name: String? = nil) {
            self.cursor = cursor
            self.perPage = perPage
            self.name = name
        }
    }
}

extension CloudflareContracts43.Cws.Categories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: CloudflareContracts43.Cws.Categories.Operations.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseCategoryName
        }
    }
}

extension CloudflareContracts43.Cws.Categories.Operations: HTTP.Interface {}

extension CloudflareContracts43.Cws.Categories.Operations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/cws/categories/operations"
        HTTP.Query.form(CloudflareContracts43.Cws.Categories.Operations.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsPageResponseCategoryName.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsPageResponseCategoryName.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Cws.Categories.Operations {
    public enum Request {}
}

extension CloudflareContracts43.Cws.Categories.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?
        public var application: String?
        public var api: String?
        public var name: String?
        public var variants: Bool?

        public init(cursor: String? = nil, perPage: Int64? = nil, application: String? = nil, api: String? = nil, name: String? = nil, variants: Bool? = nil) {
            self.cursor = cursor
            self.perPage = perPage
            self.application = application
            self.api = api
            self.name = name
            self.variants = variants
        }
    }
}
