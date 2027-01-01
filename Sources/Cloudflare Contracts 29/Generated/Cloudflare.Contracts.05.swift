public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts29.Accounts.Urlscanner.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: [CloudflareContracts29.Accounts.Urlscanner.V2.Bulk.Request.CreateBody]
            ) async throws(Cloudflare.Failure) -> [CloudflareContracts29.Accounts.Urlscanner.V2.Bulk.Reply.Create]
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Bulk: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "urlscanner/v2/bulk"
        HTTP.Body.json([CloudflareContracts29.Accounts.Urlscanner.V2.Bulk.Request.CreateBody].self)
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Bulk {
    public enum Request {}
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBody: Hashable, Sendable, JSON.Coded {
        public var url: String
        @Named("agentReadiness")
        public var agentReadiness: Bool?
        @Named("customHeaders")
        public var customHeaders: [String: String]?
        public var customagent: String?
        public var referer: String?
        @Named("screenshotsResolutions")
        public var screenshotsResolutions: [CloudflareContracts29.Accounts.Urlscanner.V2.Bulk.Request.CreateBody.ScreenshotsResolutions]?
        public var visibility: CloudflareContracts29.Accounts.Urlscanner.V2.Bulk.Request.CreateBody.Visibility?

        public init(
            url: String,
            agentReadiness: Bool? = nil,
            customHeaders: [String: String]? = nil,
            customagent: String? = nil,
            referer: String? = nil,
            screenshotsResolutions: [CloudflareContracts29.Accounts.Urlscanner.V2.Bulk.Request.CreateBody.ScreenshotsResolutions]? = nil,
            visibility: CloudflareContracts29.Accounts.Urlscanner.V2.Bulk.Request.CreateBody.Visibility? = nil
        ) {
            self.url = url
            self.agentReadiness = agentReadiness
            self.customHeaders = customHeaders
            self.customagent = customagent
            self.referer = referer
            self.screenshotsResolutions = screenshotsResolutions
            self.visibility = visibility
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Bulk {
    public enum Reply {}
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Bulk.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var api: String
        public var result: String
        public var url: String
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var visibility: CloudflareContracts29.Accounts.Urlscanner.V2.Bulk.Reply.Create.Visibility
        public var options: Cloudflare.Options3?

        public init(
            api: String,
            result: String,
            url: String,
            uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            visibility: CloudflareContracts29.Accounts.Urlscanner.V2.Bulk.Reply.Create.Visibility,
            options: Cloudflare.Options3? = nil
        ) {
            self.api = api
            self.result = result
            self.url = url
            self.uuid = uuid
            self.visibility = visibility
            self.options = options
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Bulk.Request.CreateBody.ScreenshotsResolutions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "desktop": .desktop
            case "mobile": .mobile
            case "tablet": .tablet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .desktop: "desktop"
        case .mobile: "mobile"
        case .tablet: "tablet"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Bulk.Request.CreateBody.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Public": .`public`
            case "Unlisted": .unlisted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "Public"
        case .unlisted: "Unlisted"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Bulk.Request.CreateBody {
    public enum ScreenshotsResolutions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case desktop
        case mobile
        case tablet
        case other(String)
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Bulk.Request.CreateBody {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case unlisted
        case other(String)
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Bulk.Reply.Create.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "unlisted": .unlisted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .unlisted: "unlisted"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Bulk.Reply.Create {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case unlisted
        case other(String)
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dom: Dom.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> String
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Dom: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Dom.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "urlscanner/v2/dom"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Har: Har.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.Har
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Har: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Har.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "urlscanner/v2/har"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Responses: Responses.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, responseId: String) async throws(Cloudflare.Failure) -> String
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Responses: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Responses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "urlscanner/v2/responses"
        \.responseId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Cloudflare.Failure.refusal)
    }
}
