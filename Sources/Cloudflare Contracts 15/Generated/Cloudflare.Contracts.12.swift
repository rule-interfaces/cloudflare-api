public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts15.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BrowserRun: BrowserRun.Interface, Sendable {
        public protocol Interface {
            var accessibilityTree: CloudflareContracts15.Accounts.BrowserRun.AccessibilityTree { get }
            var batch: CloudflareContracts15.Accounts.BrowserRun.Batch { get }
            var content: CloudflareContracts15.Accounts.BrowserRun.Content { get }
            var crawl: CloudflareContracts15.Accounts.BrowserRun.Crawl { get }
            var devtools: CloudflareContracts15.Accounts.BrowserRun.Devtools { get }
            var json: CloudflareContracts15.Accounts.BrowserRun.Json { get }
            var links: CloudflareContracts15.Accounts.BrowserRun.Links { get }
            var markdown: CloudflareContracts15.Accounts.BrowserRun.Markdown { get }
            var pdf: CloudflareContracts15.Accounts.BrowserRun.Pdf { get }
            var recording: CloudflareContracts15.Accounts.BrowserRun.Recording { get }
            var scrape: CloudflareContracts15.Accounts.BrowserRun.Scrape { get }
            var screenshot: CloudflareContracts15.Accounts.BrowserRun.Screenshot { get }
            var script: CloudflareContracts15.Accounts.BrowserRun.Script { get }
            var snapshot: CloudflareContracts15.Accounts.BrowserRun.Snapshot { get }
        }
    }
}

extension CloudflareContracts15.Accounts.BrowserRun: HTTP.Interface {}

extension CloudflareContracts15.Accounts.Browser {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watermarks: Watermarks.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts15.Accounts.Browser.Watermarks.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.ListWatermarksDeprecatedReply
            func create(accountId: String, _ request: CloudflareContracts15.Accounts.Browser.Watermarks.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.CreateWatermarkDeprecatedReply
            func get(
                accountId: String,
                watermarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts15.Accounts.Browser.Watermarks.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.CreateWatermarkDeprecatedReply
            func replace(
                accountId: String,
                watermarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts15.Accounts.Browser.Watermarks.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CreateWatermarkDeprecatedReply
            func delete(accountId: String, watermarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.DeleteWatermarkDeprecatedReply
        }
    }
}

extension CloudflareContracts15.Accounts.Browser.Watermarks: HTTP.Interface {}

extension CloudflareContracts15.Accounts.Browser.Watermarks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "browser/watermarks"
        HTTP.Query.form(CloudflareContracts15.Accounts.Browser.Watermarks.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ListWatermarksDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ListWatermarksDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Browser.Watermarks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "browser/watermarks"
        HTTP.Body.multipart(CloudflareContracts15.Accounts.Browser.Watermarks.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CreateWatermarkDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CreateWatermarkDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Browser.Watermarks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "browser/watermarks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(CloudflareContracts15.Accounts.Browser.Watermarks.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CreateWatermarkDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CreateWatermarkDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Browser.Watermarks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "browser/watermarks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.multipart(CloudflareContracts15.Accounts.Browser.Watermarks.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CreateWatermarkDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CreateWatermarkDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Browser.Watermarks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "browser/watermarks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteWatermarkDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteWatermarkDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Browser.Watermarks {
    public enum Request {}
}

extension CloudflareContracts15.Accounts.Browser.Watermarks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var includeLogo: CloudflareContracts15.Accounts.Browser.Watermarks.Request.ListQuery.IncludeLogo?

        public init(includeLogo: CloudflareContracts15.Accounts.Browser.Watermarks.Request.ListQuery.IncludeLogo? = nil) {
            self.includeLogo = includeLogo
        }
    }
}

extension CloudflareContracts15.Accounts.Browser.Watermarks.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var metadata: Cloudflare.Encoded<CloudflareContracts15.Accounts.Browser.Watermarks.Request.Create.Values.Metadata>
        public var logo: HTTP.Body.Multipart.File?

        public init(metadata: Cloudflare.Encoded<CloudflareContracts15.Accounts.Browser.Watermarks.Request.Create.Values.Metadata>, logo: HTTP.Body.Multipart.File? = nil) {
            self.metadata = metadata
            self.logo = logo
        }
    }
}

extension CloudflareContracts15.Accounts.Browser.Watermarks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeLogo: CloudflareContracts15.Accounts.Browser.Watermarks.Request.GetQuery.IncludeLogo?

        public init(includeLogo: CloudflareContracts15.Accounts.Browser.Watermarks.Request.GetQuery.IncludeLogo? = nil) {
            self.includeLogo = includeLogo
        }
    }
}

extension CloudflareContracts15.Accounts.Browser.Watermarks.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var metadata: Cloudflare.Encoded<CloudflareContracts15.Accounts.Browser.Watermarks.Request.Replace.Values.Metadata>
        public var logo: HTTP.Body.Multipart.File?

        public init(metadata: Cloudflare.Encoded<CloudflareContracts15.Accounts.Browser.Watermarks.Request.Replace.Values.Metadata>, logo: HTTP.Body.Multipart.File? = nil) {
            self.metadata = metadata
            self.logo = logo
        }
    }
}

extension CloudflareContracts15.Accounts.Browser.Watermarks.Request.ListQuery.IncludeLogo {
    public var description: String { rawValue }
}

extension CloudflareContracts15.Accounts.Browser.Watermarks.Request.ListQuery {
    public enum IncludeLogo: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts15.Accounts.Browser.Watermarks.Request.Create.Values {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var opacity: Int64
        public var rotation: Int64
        public var text: String?

        public init(name: String, opacity: Int64, rotation: Int64, text: String? = nil) {
            self.name = name
            self.opacity = opacity
            self.rotation = rotation
            self.text = text
        }
    }
}

extension CloudflareContracts15.Accounts.Browser.Watermarks.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(metadata: values.metadata, logo: files["logo"]?.first)
    }

    public var values: Values { .init(metadata: metadata) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["logo"] = logo.map { [$0] }
        return parts
    }

    public static var contentTypes: [String: String] { ["metadata": "application/json"] }
}

extension CloudflareContracts15.Accounts.Browser.Watermarks.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var metadata: Cloudflare.Encoded<CloudflareContracts15.Accounts.Browser.Watermarks.Request.Create.Values.Metadata>

        public init(metadata: Cloudflare.Encoded<CloudflareContracts15.Accounts.Browser.Watermarks.Request.Create.Values.Metadata>) {
            self.metadata = metadata
        }
    }
}

extension CloudflareContracts15.Accounts.Browser.Watermarks.Request.GetQuery.IncludeLogo {
    public var description: String { rawValue }
}

extension CloudflareContracts15.Accounts.Browser.Watermarks.Request.GetQuery {
    public enum IncludeLogo: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts15.Accounts.Browser.Watermarks.Request.Replace.Values {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var opacity: Int64
        public var rotation: Int64
        public var text: String?

        public init(name: String, opacity: Int64, rotation: Int64, text: String? = nil) {
            self.name = name
            self.opacity = opacity
            self.rotation = rotation
            self.text = text
        }
    }
}

extension CloudflareContracts15.Accounts.Browser.Watermarks.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(metadata: values.metadata, logo: files["logo"]?.first)
    }

    public var values: Values { .init(metadata: metadata) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["logo"] = logo.map { [$0] }
        return parts
    }

    public static var contentTypes: [String: String] { ["metadata": "application/json"] }
}

extension CloudflareContracts15.Accounts.Browser.Watermarks.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var metadata: Cloudflare.Encoded<CloudflareContracts15.Accounts.Browser.Watermarks.Request.Replace.Values.Metadata>

        public init(metadata: Cloudflare.Encoded<CloudflareContracts15.Accounts.Browser.Watermarks.Request.Replace.Values.Metadata>) {
            self.metadata = metadata
        }
    }
}

extension CloudflareContracts15.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Browser: Browser.Interface, Sendable {
        public protocol Interface {
            var watermarks: CloudflareContracts15.Accounts.Browser.Watermarks { get }
        }
    }
}

extension CloudflareContracts15.Accounts.Browser: HTTP.Interface {}

extension CloudflareContracts15.Accounts.Builds.Account {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Limits: Limits.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Account.Limits.Reply.Get
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Account.Limits: HTTP.Interface {}

extension CloudflareContracts15.Accounts.Builds.Account.Limits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "builds/account/limits"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Account.Limits.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Account.Limits.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Account.Limits {
    public enum Reply {}
}

extension CloudflareContracts15.Accounts.Builds.Account.Limits.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsGetAccountLimitResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsGetAccountLimitResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Account: Account.Interface, Sendable {
        public protocol Interface {
            var limits: CloudflareContracts15.Accounts.Builds.Account.Limits { get }
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Account: HTTP.Interface {}

extension CloudflareContracts15.Accounts.Builds.Builds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Latest: Latest.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts15.Accounts.Builds.Builds.Latest.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Builds.Latest.Reply.Get
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Builds.Latest: HTTP.Interface {}

extension CloudflareContracts15.Accounts.Builds.Builds.Latest.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "builds/builds/latest"
        HTTP.Query.form(CloudflareContracts15.Accounts.Builds.Builds.Latest.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Builds.Latest.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Builds.Latest.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Builds.Latest {
    public enum Request {}
}

extension CloudflareContracts15.Accounts.Builds.Builds.Latest.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var externalScriptIds: String

        public init(externalScriptIds: String) {
            self.externalScriptIds = externalScriptIds
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Builds.Latest {
    public enum Reply {}
}

extension CloudflareContracts15.Accounts.Builds.Builds.Latest.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsLatestBuildsResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsLatestBuildsResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Builds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            func replace(accountId: String, buildUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Builds.Cancel.Reply.Replace
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Builds.Cancel: HTTP.Interface {}

extension CloudflareContracts15.Accounts.Builds.Builds.Cancel.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "builds/builds"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "cancel"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Builds.Cancel.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Builds.Cancel.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Builds.Cancel {
    public enum Reply {}
}

extension CloudflareContracts15.Accounts.Builds.Builds.Cancel.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsCanceledBuildResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsCanceledBuildResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Builds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                buildUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts15.Accounts.Builds.Builds.Logs.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Builds.Logs.Reply.Get
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Builds.Logs: HTTP.Interface {}

extension CloudflareContracts15.Accounts.Builds.Builds.Logs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "builds/builds"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "logs"
        HTTP.Query.form(CloudflareContracts15.Accounts.Builds.Builds.Logs.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Builds.Logs.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Builds.Logs.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Builds.Logs {
    public enum Request {}
}

extension CloudflareContracts15.Accounts.Builds.Builds.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?

        public init(cursor: String? = nil) {
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Builds.Logs {
    public enum Reply {}
}

extension CloudflareContracts15.Accounts.Builds.Builds.Logs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsBuildLogsResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsBuildLogsResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}
