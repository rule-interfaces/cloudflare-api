public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts29.Accounts.Urlscanner {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Response: Response.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, responseId: String) async throws(Cloudflare.Failure) -> String
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Response: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Urlscanner.Response.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "urlscanner/response"
        \.responseId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Har: Har.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts29.Accounts.Urlscanner.Scan.Har.Reply.GetReply>
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Har: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Har.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "urlscanner/scan"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "har"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<CloudflareContracts29.Accounts.Urlscanner.Scan.Har.Reply.GetReply>>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), CloudflareContracts29.Accounts.Urlscanner.Scan.Har.Reply.GetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Har {
    public enum Reply {}
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Har.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Errors5]
        public var result: CloudflareContracts29.Accounts.Urlscanner.Scan.Har.Reply.Get.Result
        public var success: Bool

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Errors5], result: CloudflareContracts29.Accounts.Urlscanner.Scan.Har.Reply.Get.Result, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Har.Reply {
    public enum GetReply: Hashable, Sendable {
        case ok(CloudflareContracts29.Accounts.Urlscanner.Scan.Har.Reply.Get)
        case accepted(Cloudflare.UrlscannerGetScanReply)
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Har.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var har: Cloudflare.Har

        public init(har: Cloudflare.Har) {
            self.har = har
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Har.Reply.GetReply {
    static var coder: HTTP.Reply.Cases<CloudflareContracts29.Accounts.Urlscanner.Scan.Har.Reply.GetReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(CloudflareContracts29.Accounts.Urlscanner.Scan.Har.Reply.Get.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(Cloudflare.UrlscannerGetScanReply.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: CloudflareContracts29.Accounts.Urlscanner.Scan.Har.Reply.GetReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(CloudflareContracts29.Accounts.Urlscanner.Scan.Har.Reply.Get.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(Cloudflare.UrlscannerGetScanReply.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Screenshot: Screenshot.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot.Reply.GetReply>
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "urlscanner/scan"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "screenshot"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "image/png"))
        HTTP.Query.form(CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot.Reply.GetReply>>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot.Reply.GetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot {
    public enum Request {}
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var resolution: CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot.Request.GetQuery.Resolution?

        public init(resolution: CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot.Request.GetQuery.Resolution? = nil) {
            self.resolution = resolution
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot {
    public enum Reply {}
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot.Reply {
    public enum GetReply: Hashable, Sendable {
        case ok([Byte])
        case accepted(Cloudflare.UrlscannerGetScanReply)
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot.Request.GetQuery.Resolution {
    public var description: String { rawValue }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot.Request.GetQuery {
    public enum Resolution: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desktop
        case mobile
        case tablet
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot.Reply.GetReply {
    static var coder: HTTP.Reply.Cases<CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot.Reply.GetReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.Octets(type: "image", subtype: "png").parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(Cloudflare.UrlscannerGetScanReply.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot.Reply.GetReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.Octets(type: "image", subtype: "png").serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(Cloudflare.UrlscannerGetScanReply.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}
