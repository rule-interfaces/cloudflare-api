public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension CloudflareContracts29.Accounts.Urlscanner.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Screenshots: Screenshots.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, file: String, _ query: CloudflareContracts29.Accounts.Urlscanner.V2.Screenshots.Request.GetQuery) async throws(Cloudflare.Failure) -> [Byte]
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Screenshots: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Screenshots.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "urlscanner/v2/screenshots"
        \.file
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "image/png"))
        HTTP.Query.form(CloudflareContracts29.Accounts.Urlscanner.V2.Screenshots.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "image", subtype: "png"), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Screenshots {
    public enum Request {}
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Screenshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var resolution: CloudflareContracts29.Accounts.Urlscanner.V2.Screenshots.Request.GetQuery.Resolution?

        public init(resolution: CloudflareContracts29.Accounts.Urlscanner.V2.Screenshots.Request.GetQuery.Resolution? = nil) {
            self.resolution = resolution
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Screenshots.Request.GetQuery.Resolution {
    public var description: String { rawValue }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Screenshots.Request.GetQuery {
    public enum Resolution: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desktop
        case mobile
        case tablet
    }
}

extension CloudflareContracts29.Accounts.Urlscanner {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var bulk: CloudflareContracts29.Accounts.Urlscanner.V2.Bulk { get }
            var dom: CloudflareContracts29.Accounts.Urlscanner.V2.Dom { get }
            var har: CloudflareContracts29.Accounts.Urlscanner.V2.Har { get }
            var responses: CloudflareContracts29.Accounts.Urlscanner.V2.Responses { get }
            var result: CloudflareContracts29.Accounts.Urlscanner.V2.Result { get }
            var scan: CloudflareContracts29.Accounts.Urlscanner.V2.Scan { get }
            var search: CloudflareContracts29.Accounts.Urlscanner.V2.Search { get }
            var screenshots: CloudflareContracts29.Accounts.Urlscanner.V2.Screenshots { get }
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2: HTTP.Interface {}

extension CloudflareContracts29.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Urlscanner: Urlscanner.Interface, Sendable {
        public protocol Interface {
            var response: CloudflareContracts29.Accounts.Urlscanner.Response { get }
            var scan: CloudflareContracts29.Accounts.Urlscanner.Scan { get }
            var v2: CloudflareContracts29.Accounts.Urlscanner.V2 { get }
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner: HTTP.Interface {}
