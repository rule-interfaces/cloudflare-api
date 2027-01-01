public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_9
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts10.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AbuseReports: AbuseReports.Interface, Sendable {
        public protocol Interface {
            var submitted: CloudflareContracts10.Accounts.AbuseReports.Submitted { get }
            var appeals: CloudflareContracts10.Accounts.AbuseReports.Appeals { get }
            var emails: CloudflareContracts10.Accounts.AbuseReports.Emails { get }
            var mitigations: CloudflareContracts10.Accounts.AbuseReports.Mitigations { get }
            func get(
                accountId: String,
                _ query: CloudflareContracts10.Accounts.AbuseReports.Request.GetAccountIdQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.AbuseReports.Reply.GetAccountIdQuery
            func get(accountId: String, reportId: String) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.AbuseReports.Reply.GetAccountIdReportId
            func update(accountId: String, reportId: String, _ request: Cloudflare.AbuseReportsSubmitReportRequest) async throws(Cloudflare.Failure) -> Cloudflare.AbuseReportsSubmitReportResponse
        }
    }
}

extension CloudflareContracts10.Accounts.AbuseReports: HTTP.Interface {}

extension CloudflareContracts10.Accounts.AbuseReports.GetAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "abuse-reports"
        HTTP.Query.form(CloudflareContracts10.Accounts.AbuseReports.Request.GetAccountIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.AbuseReports.Reply.GetAccountIdQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.AbuseReports.Reply.GetAccountIdQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.GetAccountIdReportId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/abuse-reports/submitted")
        "client/v4/accounts"
        \.accountId
        "abuse-reports"
        \.reportId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.AbuseReports.Reply.GetAccountIdReportId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.AbuseReports.Reply.GetAccountIdReportId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "abuse-reports"
        \.reportId
        HTTP.Body.json(Cloudflare.AbuseReportsSubmitReportRequest.self)
    }
}

extension CloudflareContracts10.Accounts.AbuseReports {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.AbuseReports.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var sort: String?
        public var search: String?
        public var domain: String?
        public var createdBefore: String?
        public var createdAfter: String?
        public var status: CloudflareContracts10.Accounts.AbuseReports.Request.GetAccountIdQuery.Status?
        public var type: CloudflareContracts10.Accounts.AbuseReports.Request.GetAccountIdQuery.TypeValue?
        public var mitigationStatus: CloudflareContracts10.Accounts.AbuseReports.Request.GetAccountIdQuery.MitigationStatus?
        public var pendingNotice: Bool?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            sort: String? = nil,
            search: String? = nil,
            domain: String? = nil,
            createdBefore: String? = nil,
            createdAfter: String? = nil,
            status: CloudflareContracts10.Accounts.AbuseReports.Request.GetAccountIdQuery.Status? = nil,
            type: CloudflareContracts10.Accounts.AbuseReports.Request.GetAccountIdQuery.TypeValue? = nil,
            mitigationStatus: CloudflareContracts10.Accounts.AbuseReports.Request.GetAccountIdQuery.MitigationStatus? = nil,
            pendingNotice: Bool? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.sort = sort
            self.search = search
            self.domain = domain
            self.createdBefore = createdBefore
            self.createdAfter = createdAfter
            self.status = status
            self.type = type
            self.mitigationStatus = mitigationStatus
            self.pendingNotice = pendingNotice
        }
    }
}

extension CloudflareContracts10.Accounts.AbuseReports {
    public enum Reply {}
}

extension CloudflareContracts10.Accounts.AbuseReports.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdQuery: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var errors: [Cloudflare.AbuseReportsMessage]?
        public var messages: [Cloudflare.AbuseReportsMessage]?
        public var result: CloudflareContracts10.Accounts.AbuseReports.Reply.GetAccountIdQuery.Result?
        public var resultInfo: Cloudflare.ResultInfo2?

        public init(
            success: Bool,
            errors: [Cloudflare.AbuseReportsMessage]? = nil,
            messages: [Cloudflare.AbuseReportsMessage]? = nil,
            result: CloudflareContracts10.Accounts.AbuseReports.Reply.GetAccountIdQuery.Result? = nil,
            resultInfo: Cloudflare.ResultInfo2? = nil
        ) {
            self.success = success
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdReportId: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.AbuseReportsAbuseReport
        public var success: Bool
        public var errors: [Cloudflare.AbuseReportsErrorMessage]?
        public var messages: [Cloudflare.AbuseReportsMessage]?

        public init(result: Cloudflare.AbuseReportsAbuseReport, success: Bool, errors: [Cloudflare.AbuseReportsErrorMessage]? = nil, messages: [Cloudflare.AbuseReportsMessage]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Request.GetAccountIdQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts10.Accounts.AbuseReports.Request.GetAccountIdQuery.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts10.Accounts.AbuseReports.Request.GetAccountIdQuery.MitigationStatus {
    public var description: String { rawValue }
}

extension CloudflareContracts10.Accounts.AbuseReports.Request.GetAccountIdQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accepted
        case inReview = "in_review"
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Request.GetAccountIdQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case phish = "PHISH"
        case gen = "GEN"
        case threat = "THREAT"
        case dmca = "DMCA"
        case emer = "EMER"
        case tm = "TM"
        case regWho = "REG_WHO"
        case ncsei = "NCSEI"
        case network = "NETWORK"
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Request.GetAccountIdQuery {
    public enum MitigationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case active
        case inReview = "in_review"
        case cancelled
        case removed
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Reply.GetAccountIdQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var reports: [Cloudflare.AbuseReportsAbuseReport]

        public init(reports: [Cloudflare.AbuseReportsAbuseReport]) {
            self.reports = reports
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Content {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, scriptName: String) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Byte]?>
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Content.V2: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers.Scripts.Content.V2.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "content/v2"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.Octets>>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.Octets())), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            var v2: CloudflareContracts10.Accounts.Workers.Scripts.Content.V2 { get }
            func replace(
                accountId: String,
                scriptName: String,
                _ headers: CloudflareContracts10.Accounts.Workers.Scripts.Content.Request.ReplaceHeaders,
                _ request: CloudflareContracts10.Accounts.Workers.Scripts.Content.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersScriptResponseSingle
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Content: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers.Scripts.Content.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "content"
        HTTP.Header.record(CloudflareContracts10.Accounts.Workers.Scripts.Content.Request.ReplaceHeaders.self)
        HTTP.Body.multipart(CloudflareContracts10.Accounts.Workers.Scripts.Content.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersScriptResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersScriptResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Content {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Content.Request {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var cfWorkerBodyPart: String?
        public var cfWorkerMainModulePart: String?

        public init(cfWorkerBodyPart: String? = nil, cfWorkerMainModulePart: String? = nil) {
            self.cfWorkerBodyPart = cfWorkerBodyPart
            self.cfWorkerMainModulePart = cfWorkerMainModulePart
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Content.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var metadata: Cloudflare.Encoded<CloudflareContracts10.Accounts.Workers.Scripts.Content.Request.Replace.Values.Metadata>
        public var filesValue: [HTTP.Body.Multipart.File]

        public init(metadata: Cloudflare.Encoded<CloudflareContracts10.Accounts.Workers.Scripts.Content.Request.Replace.Values.Metadata>, filesValue: [HTTP.Body.Multipart.File] = []) {
            self.metadata = metadata
            self.filesValue = filesValue
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Content.Request.ReplaceHeaders {
    public static var names: [String] { ["CF-WORKER-BODY-PART", "CF-WORKER-MAIN-MODULE-PART"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfWorkerBodyPart: values.cfWorkerBodyPart, cfWorkerMainModulePart: values.cfWorkerMainModulePart)
    }

    public var values: Values { .init(cfWorkerBodyPart: cfWorkerBodyPart, cfWorkerMainModulePart: cfWorkerMainModulePart) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Content.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("CF-WORKER-BODY-PART")
        public var cfWorkerBodyPart: String?
        @Named("CF-WORKER-MAIN-MODULE-PART")
        public var cfWorkerMainModulePart: String?

        public init(cfWorkerBodyPart: String? = nil, cfWorkerMainModulePart: String? = nil) {
            self.cfWorkerBodyPart = cfWorkerBodyPart
            self.cfWorkerMainModulePart = cfWorkerMainModulePart
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Content.Request.Replace.Values {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var bodyPart: String?
        public var mainModule: String?

        public init(bodyPart: String? = nil, mainModule: String? = nil) {
            self.bodyPart = bodyPart
            self.mainModule = mainModule
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Content.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(metadata: values.metadata, filesValue: files["files"] ?? [])
    }

    public var values: Values { .init(metadata: metadata) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        if !filesValue.isEmpty { parts["files"] = filesValue }
        return parts
    }

    public static var contentTypes: [String: String] { ["metadata": "application/json"] }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Content.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var metadata: Cloudflare.Encoded<CloudflareContracts10.Accounts.Workers.Scripts.Content.Request.Replace.Values.Metadata>

        public init(metadata: Cloudflare.Encoded<CloudflareContracts10.Accounts.Workers.Scripts.Content.Request.Replace.Values.Metadata>) {
            self.metadata = metadata
        }
    }
}
