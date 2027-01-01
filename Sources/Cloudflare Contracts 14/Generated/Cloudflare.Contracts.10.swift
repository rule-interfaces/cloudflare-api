public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_6
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activate: Activate.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, targetId: String) async throws(Cloudflare.Failure) -> Cloudflare.Errors5
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.Activate: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.Activate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "browser-rendering/devtools/browser"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "json/activate"
        \.targetId
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Close: Close.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, targetId: String) async throws(Cloudflare.Failure) -> Cloudflare.Errors5
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.Close: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.Close.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "browser-rendering/devtools/browser"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "json/close"
        \.targetId
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.List.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> [Cloudflare.BrapiGetDevtoolsJsonBrowserRenderingDeprecatedReply]
            func get(
                accountId: String,
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                targetId: String
            ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiGetDevtoolsJsonBrowserRenderingDeprecatedReply
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.List: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.List.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "browser-rendering/devtools/browser"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "json/list"
        HTTP.Query.form(CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.List.Request.ListQuery.self)
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.List.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "browser-rendering/devtools/browser"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "json/list"
        \.targetId
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.List {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.List.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("liveViewUrlExpiresInMs")
        public var liveViewUrlExpiresInMs: Int64?

        public init(liveViewUrlExpiresInMs: Int64? = nil) {
            self.liveViewUrlExpiresInMs = liveViewUrlExpiresInMs
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct New: New.Interface, Sendable {
        public protocol Interface {
            func replace(
                accountId: String,
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.New.Request.ReplaceQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiGetDevtoolsJsonBrowserRenderingDeprecatedReply
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.New: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.New.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "browser-rendering/devtools/browser"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "json/new"
        HTTP.Query.form(CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.New.Request.ReplaceQuery.self)
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.New {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.New.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("liveViewUrlExpiresInMs")
        public var liveViewUrlExpiresInMs: Int64?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, liveViewUrlExpiresInMs: Int64? = nil) {
            self.url = url
            self.liveViewUrlExpiresInMs = liveViewUrlExpiresInMs
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProtocolValue: ProtocolValue.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.BrapiGetDevtoolsJsonProtocolBrowserRenderingDeprecatedReply
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.ProtocolValue: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.ProtocolValue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "browser-rendering/devtools/browser"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "json/protocol"
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Version: Version.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.BrapiGetDevtoolsJsonVersionBrowserRenderingDeprecatedReply
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.Version: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.Version.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "browser-rendering/devtools/browser"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "json/version"
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Json: Json.Interface, Sendable {
        public protocol Interface {
            var activate: CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.Activate { get }
            var close: CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.Close { get }
            var list: CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.List { get }
            var new: CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.New { get }
            var protocolValue: CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.ProtocolValue { get }
            var version: CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.Version { get }
            func listSessionId(
                accountId: String,
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.Request.ListSessionIdQuery
            ) async throws(Cloudflare.Failure) -> [Cloudflare.BrapiGetDevtoolsJsonBrowserRenderingDeprecatedReply]
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.ListSessionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "browser-rendering/devtools/browser"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "json"
        HTTP.Query.form(CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.Request.ListSessionIdQuery.self)
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListSessionIdQuery: Hashable, Sendable, Form.Coded {
        @Named("liveViewUrlExpiresInMs")
        public var liveViewUrlExpiresInMs: Int64?

        public init(liveViewUrlExpiresInMs: Int64? = nil) {
            self.liveViewUrlExpiresInMs = liveViewUrlExpiresInMs
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Browser: Browser.Interface, Sendable {
        public protocol Interface {
            var json: CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json { get }
            func create(
                accountId: String,
                _ query: CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Request.CreateQuery,
                _ request: CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostDevtoolsAcquireBrowserRenderingDeprecatedReply
            func delete(
                accountId: String,
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiDeleteDevtoolsBrowserDeleteBrowserRenderingDeprecatedReply
            func liveView(
                accountId: String,
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Request.LiveView
            ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostDevtoolsLiveViewBrowserRenderingDeprecatedReply
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "browser-rendering/devtools/browser"
        HTTP.Query.form(CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Request.CreateQuery.self)
        HTTP.Body.json(CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Request.Create.self)
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "browser-rendering/devtools/browser"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.LiveView: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "browser-rendering/devtools/browser"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "live_view"
        HTTP.Body.json(CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Request.LiveView.self)
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var keepAlive: Int64?
        public var lab: Bool?
        public var targets: Bool?
        @Named("liveViewUrlExpiresInMs")
        public var liveViewUrlExpiresInMs: Int64?
        public var recording: Bool?

        public init(keepAlive: Int64? = nil, lab: Bool? = nil, targets: Bool? = nil, liveViewUrlExpiresInMs: Int64? = nil, recording: Bool? = nil) {
            self.keepAlive = keepAlive
            self.lab = lab
            self.targets = targets
            self.liveViewUrlExpiresInMs = liveViewUrlExpiresInMs
            self.recording = recording
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var guardrails: Cloudflare.Guardrails2?

        public init(guardrails: Cloudflare.Guardrails2? = nil) {
            self.guardrails = guardrails
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveView: Hashable, Sendable, JSON.Coded {
        @Named("expiresInMs")
        public var expiresInMs: Int64?
        public var guardrails: Cloudflare.Guardrails3?
        public var mode: CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Request.LiveView.Mode?
        @Named("targetId")
        public var targetId: String?

        public init(
            expiresInMs: Int64? = nil,
            guardrails: Cloudflare.Guardrails3? = nil,
            mode: CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Request.LiveView.Mode? = nil,
            targetId: String? = nil
        ) {
            self.expiresInMs = expiresInMs
            self.guardrails = guardrails
            self.mode = mode
            self.targetId = targetId
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Request.LiveView.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "devtools": .devtools
            case "tab": .tab
            case "full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .devtools: "devtools"
        case .tab: "tab"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Request.LiveView {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case devtools
        case tab
        case full
        case other(String)
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Session: Session.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts14.Accounts.BrowserRendering.Devtools.Session.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> [Cloudflare.BrapiGetDevtoolsSessionListBrowserRenderingDeprecatedReply]
            func get(
                accountId: String,
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiGetDevtoolsSessionDetailsBrowserRenderingDeprecatedReply?
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Session: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Session.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "browser-rendering/devtools/session"
        HTTP.Query.form(CloudflareContracts14.Accounts.BrowserRendering.Devtools.Session.Request.ListQuery.self)
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Session.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "browser-rendering/devtools/session"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Session {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools.Session.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Devtools: Devtools.Interface, Sendable {
        public protocol Interface {
            var browser: CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser { get }
            var session: CloudflareContracts14.Accounts.BrowserRendering.Devtools.Session { get }
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Devtools: HTTP.Interface {}
