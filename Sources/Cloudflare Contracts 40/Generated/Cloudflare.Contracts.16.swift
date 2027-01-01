public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_14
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

extension CloudflareContracts40.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecurityCenter: SecurityCenter.Interface, Sendable {
        public protocol Interface {
            var insights: CloudflareContracts40.Zones.SecurityCenter.Insights { get }
            var partners: CloudflareContracts40.Zones.SecurityCenter.Partners { get }
            var securitytxt: CloudflareContracts40.Zones.SecurityCenter.Securitytxt { get }
        }
    }
}

extension CloudflareContracts40.Zones.SecurityCenter: HTTP.Interface {}

extension CloudflareContracts40.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SessionIdentifier: SessionIdentifier.Interface, Sendable {
        public protocol Interface {
            func get(
                zoneId: String
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts40.Zones.SessionIdentifier.Reply.GetHeaders, Cloudflare.ApiShieldSessionIdentifierResponse>
            func replace(
                zoneId: String,
                _ headers: CloudflareContracts40.Zones.SessionIdentifier.Request.ReplaceHeaders,
                _ request: CloudflareContracts40.Zones.SessionIdentifier.Request.Replace
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts40.Zones.SessionIdentifier.Reply.ReplaceHeaders, Cloudflare.ApiShieldSessionIdentifierResponse>
            func delete(
                zoneId: String,
                _ headers: CloudflareContracts40.Zones.SessionIdentifier.Request.DeleteHeaders
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts40.Zones.SessionIdentifier.Reply.DeleteHeaders, Cloudflare.ApiShieldSessionIdentifierResponse>
        }
    }
}

extension CloudflareContracts40.Zones.SessionIdentifier: HTTP.Interface {}

extension CloudflareContracts40.Zones.SessionIdentifier.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "session_identifier"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts40.Zones.SessionIdentifier.Reply.GetHeaders>,
                HTTP.Reply.JSON<Cloudflare.ApiShieldSessionIdentifierResponse.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts40.Zones.SessionIdentifier.Reply.GetHeaders.self), HTTP.Reply.JSON(Cloudflare.ApiShieldSessionIdentifierResponse.coder)),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts40.Zones.SessionIdentifier.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "session_identifier"
        HTTP.Header.record(CloudflareContracts40.Zones.SessionIdentifier.Request.ReplaceHeaders.self)
        HTTP.Body.json(CloudflareContracts40.Zones.SessionIdentifier.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts40.Zones.SessionIdentifier.Reply.ReplaceHeaders>,
                HTTP.Reply.JSON<Cloudflare.ApiShieldSessionIdentifierResponse.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts40.Zones.SessionIdentifier.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(Cloudflare.ApiShieldSessionIdentifierResponse.coder)),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts40.Zones.SessionIdentifier.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "session_identifier"
        HTTP.Header.record(CloudflareContracts40.Zones.SessionIdentifier.Request.DeleteHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts40.Zones.SessionIdentifier.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<Cloudflare.ApiShieldSessionIdentifierResponse.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts40.Zones.SessionIdentifier.Reply.DeleteHeaders.self), HTTP.Reply.JSON(Cloudflare.ApiShieldSessionIdentifierResponse.coder)),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts40.Zones.SessionIdentifier {
    public enum Request {}
}

extension CloudflareContracts40.Zones.SessionIdentifier.Request {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var ifMatch: String?
        public var ifNoneMatch: String?

        public init(ifMatch: String? = nil, ifNoneMatch: String? = nil) {
            self.ifMatch = ifMatch
            self.ifNoneMatch = ifNoneMatch
        }
    }
}

extension CloudflareContracts40.Zones.SessionIdentifier.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var fields: [Cloudflare.ApiShieldSessionIdentifierField]

        public init(fields: [Cloudflare.ApiShieldSessionIdentifierField]) {
            self.fields = fields
        }
    }
}

extension CloudflareContracts40.Zones.SessionIdentifier.Request {
    public struct DeleteHeaders: Hashable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension CloudflareContracts40.Zones.SessionIdentifier {
    public enum Reply {}
}

extension CloudflareContracts40.Zones.SessionIdentifier.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts40.Zones.SessionIdentifier.Reply {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts40.Zones.SessionIdentifier.Reply {
    public struct DeleteHeaders: Hashable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts40.Zones.SessionIdentifier.Reply.GetHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts40.Zones.SessionIdentifier.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts40.Zones.SessionIdentifier.Request.ReplaceHeaders {
    public static var names: [String] { ["If-Match", "If-None-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch, ifNoneMatch: values.ifNoneMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch, ifNoneMatch: ifNoneMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts40.Zones.SessionIdentifier.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?
        @Named("If-None-Match")
        public var ifNoneMatch: String?

        public init(ifMatch: String? = nil, ifNoneMatch: String? = nil) {
            self.ifMatch = ifMatch
            self.ifNoneMatch = ifNoneMatch
        }
    }
}

extension CloudflareContracts40.Zones.SessionIdentifier.Reply.ReplaceHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts40.Zones.SessionIdentifier.Reply.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts40.Zones.SessionIdentifier.Request.DeleteHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts40.Zones.SessionIdentifier.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension CloudflareContracts40.Zones.SessionIdentifier.Reply.DeleteHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts40.Zones.SessionIdentifier.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}
