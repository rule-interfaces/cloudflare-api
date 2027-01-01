public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts10.Accounts.AbuseReports.Submitted {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Emails: Emails.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                reportId: String,
                _ query: CloudflareContracts10.Accounts.AbuseReports.Submitted.Emails.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AbuseReportsEmailListResponse
        }
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Submitted.Emails: HTTP.Interface {}

extension CloudflareContracts10.Accounts.AbuseReports.Submitted.Emails.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "abuse-reports/submitted"
        \.reportId
        "emails"
        HTTP.Query.form(CloudflareContracts10.Accounts.AbuseReports.Submitted.Emails.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AbuseReportsEmailListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AbuseReportsEmailListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Submitted.Emails {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.AbuseReports.Submitted.Emails.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts10.Accounts.AbuseReports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Submitted: Submitted.Interface, Sendable {
        public protocol Interface {
            var emails: CloudflareContracts10.Accounts.AbuseReports.Submitted.Emails { get }
            func get(
                accountId: String,
                _ query: CloudflareContracts10.Accounts.AbuseReports.Submitted.Request.GetAccountIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AbuseReportsSubmittedAbuseReportListResponse
            func get(accountId: String, reportId: String) async throws(Cloudflare.Failure) -> Cloudflare.AbuseReportsSubmittedAbuseReportDetailResponse
        }
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Submitted: HTTP.Interface {}

extension CloudflareContracts10.Accounts.AbuseReports.Submitted.GetAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "abuse-reports/submitted"
        HTTP.Query.form(CloudflareContracts10.Accounts.AbuseReports.Submitted.Request.GetAccountIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AbuseReportsSubmittedAbuseReportListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AbuseReportsSubmittedAbuseReportListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Submitted.GetAccountIdReportId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "abuse-reports/submitted"
        \.reportId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AbuseReportsSubmittedAbuseReportDetailResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AbuseReportsSubmittedAbuseReportDetailResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Submitted {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.AbuseReports.Submitted.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var sort: String?
        public var id: String?
        public var domain: [String]?
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: [CloudflareContracts10.Accounts.AbuseReports.Submitted.Request.GetAccountIdQuery.Status]?
        public var type: [CloudflareContracts10.Accounts.AbuseReports.Submitted.Request.GetAccountIdQuery.TypeValue]?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            sort: String? = nil,
            id: String? = nil,
            domain: [String]? = nil,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: [CloudflareContracts10.Accounts.AbuseReports.Submitted.Request.GetAccountIdQuery.Status]? = nil,
            type: [CloudflareContracts10.Accounts.AbuseReports.Submitted.Request.GetAccountIdQuery.TypeValue]? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.sort = sort
            self.id = id
            self.domain = domain
            self.createdBefore = createdBefore
            self.createdAfter = createdAfter
            self.status = status
            self.type = type
        }
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Submitted.Request.GetAccountIdQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts10.Accounts.AbuseReports.Submitted.Request.GetAccountIdQuery.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts10.Accounts.AbuseReports.Submitted.Request.GetAccountIdQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case submitted
        case accepted
        case denied
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Submitted.Request.GetAccountIdQuery {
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

extension CloudflareContracts10.Accounts.AbuseReports.Appeals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Eligibility: Eligibility.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, reportId: String) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.AbuseReports.Appeals.Eligibility.Reply.Get
        }
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Appeals.Eligibility: HTTP.Interface {}

extension CloudflareContracts10.Accounts.AbuseReports.Appeals.Eligibility.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "abuse-reports"
        \.reportId
        "appeals/eligibility"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.AbuseReports.Appeals.Eligibility.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.AbuseReports.Appeals.Eligibility.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Appeals.Eligibility {
    public enum Reply {}
}

extension CloudflareContracts10.Accounts.AbuseReports.Appeals.Eligibility.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var errors: [Cloudflare.AbuseReportsMessage]?
        public var messages: [Cloudflare.AbuseReportsMessage]?
        public var result: Cloudflare.AbuseReportsAppealEligibility?

        public init(success: Bool, errors: [Cloudflare.AbuseReportsMessage]? = nil, messages: [Cloudflare.AbuseReportsMessage]? = nil, result: Cloudflare.AbuseReportsAppealEligibility? = nil) {
            self.success = success
            self.errors = errors
            self.messages = messages
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.AbuseReports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Appeals: Appeals.Interface, Sendable {
        public protocol Interface {
            var eligibility: CloudflareContracts10.Accounts.AbuseReports.Appeals.Eligibility { get }
        }
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Appeals: HTTP.Interface {}

extension CloudflareContracts10.Accounts.AbuseReports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Emails: Emails.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                reportId: String,
                _ query: CloudflareContracts10.Accounts.AbuseReports.Emails.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.AbuseReports.Emails.Reply.Get
        }
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Emails: HTTP.Interface {}

extension CloudflareContracts10.Accounts.AbuseReports.Emails.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/abuse-reports/submitted/{}")
        "client/v4/accounts"
        \.accountId
        "abuse-reports"
        \.reportId
        "emails"
        HTTP.Query.form(CloudflareContracts10.Accounts.AbuseReports.Emails.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.AbuseReports.Emails.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.AbuseReports.Emails.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Emails {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.AbuseReports.Emails.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Emails {
    public enum Reply {}
}

extension CloudflareContracts10.Accounts.AbuseReports.Emails.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var errors: [Cloudflare.AbuseReportsMessage]?
        public var messages: [Cloudflare.AbuseReportsMessage]?
        public var result: Cloudflare.Result2?
        public var resultInfo: Cloudflare.ResultInfo2?

        public init(
            success: Bool,
            errors: [Cloudflare.AbuseReportsMessage]? = nil,
            messages: [Cloudflare.AbuseReportsMessage]? = nil,
            result: Cloudflare.Result2? = nil,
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

extension CloudflareContracts10.Accounts.AbuseReports.Mitigations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Appeal: Appeal.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                reportId: String,
                _ request: CloudflareContracts10.Accounts.AbuseReports.Mitigations.Appeal.Request.Create
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Cloudflare.AbuseReportsMitigationAppealResult>
        }
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Mitigations.Appeal: HTTP.Interface {}

extension CloudflareContracts10.Accounts.AbuseReports.Mitigations.Appeal.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "abuse-reports"
        \.reportId
        "mitigations/appeal"
        HTTP.Body.json(CloudflareContracts10.Accounts.AbuseReports.Mitigations.Appeal.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Cloudflare.AbuseReportsMitigationAppealResult.Codec>>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Cloudflare.AbuseReportsMitigationAppealResult.coder)), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Mitigations.Appeal {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.AbuseReports.Mitigations.Appeal.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var appeals: [Cloudflare.AbuseReportsMitigationAppeal]?
        public var data: Cloudflare.AbuseReportsDMCACounterNotice?
        public var explanation: String?
        public var type: CloudflareContracts10.Accounts.AbuseReports.Mitigations.Appeal.Request.Create.TypeValue?

        public init(
            appeals: [Cloudflare.AbuseReportsMitigationAppeal]? = nil,
            data: Cloudflare.AbuseReportsDMCACounterNotice? = nil,
            explanation: String? = nil,
            type: CloudflareContracts10.Accounts.AbuseReports.Mitigations.Appeal.Request.Create.TypeValue? = nil
        ) {
            self.appeals = appeals
            self.data = data
            self.explanation = explanation
            self.type = type
        }
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Mitigations.Appeal.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "counter_notice": .counterNotice
            case "content_removed": .contentRemoved
            case "misclassified": .misclassified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .counterNotice: "counter_notice"
        case .contentRemoved: "content_removed"
        case .misclassified: "misclassified"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Mitigations.Appeal.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case counterNotice
        case contentRemoved
        case misclassified
        case other(String)
    }
}

extension CloudflareContracts10.Accounts.AbuseReports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mitigations: Mitigations.Interface, Sendable {
        public protocol Interface {
            var appeal: CloudflareContracts10.Accounts.AbuseReports.Mitigations.Appeal { get }
            func get(
                accountId: String,
                reportId: String,
                _ query: CloudflareContracts10.Accounts.AbuseReports.Mitigations.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.AbuseReports.Mitigations.Reply.Get
        }
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Mitigations: HTTP.Interface {}

extension CloudflareContracts10.Accounts.AbuseReports.Mitigations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/abuse-reports/submitted/{}")
        "client/v4/accounts"
        \.accountId
        "abuse-reports"
        \.reportId
        "mitigations"
        HTTP.Query.form(CloudflareContracts10.Accounts.AbuseReports.Mitigations.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.AbuseReports.Mitigations.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.AbuseReports.Mitigations.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Mitigations {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.AbuseReports.Mitigations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var sort: CloudflareContracts10.Accounts.AbuseReports.Mitigations.Request.GetQuery.Sort?
        public var type: String?
        public var effectiveBefore: String?
        public var effectiveAfter: String?
        public var status: CloudflareContracts10.Accounts.AbuseReports.Mitigations.Request.GetQuery.Status?
        public var entityType: CloudflareContracts10.Accounts.AbuseReports.Mitigations.Request.GetQuery.EntityType?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            sort: CloudflareContracts10.Accounts.AbuseReports.Mitigations.Request.GetQuery.Sort? = nil,
            type: String? = nil,
            effectiveBefore: String? = nil,
            effectiveAfter: String? = nil,
            status: CloudflareContracts10.Accounts.AbuseReports.Mitigations.Request.GetQuery.Status? = nil,
            entityType: CloudflareContracts10.Accounts.AbuseReports.Mitigations.Request.GetQuery.EntityType? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.sort = sort
            self.type = type
            self.effectiveBefore = effectiveBefore
            self.effectiveAfter = effectiveAfter
            self.status = status
            self.entityType = entityType
        }
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Mitigations {
    public enum Reply {}
}

extension CloudflareContracts10.Accounts.AbuseReports.Mitigations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var errors: [Cloudflare.AbuseReportsMessage]?
        public var messages: [Cloudflare.AbuseReportsMessage]?
        public var result: CloudflareContracts10.Accounts.AbuseReports.Mitigations.Reply.Get.Result?
        public var resultInfo: Cloudflare.ResultInfo2?

        public init(
            success: Bool,
            errors: [Cloudflare.AbuseReportsMessage]? = nil,
            messages: [Cloudflare.AbuseReportsMessage]? = nil,
            result: CloudflareContracts10.Accounts.AbuseReports.Mitigations.Reply.Get.Result? = nil,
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

extension CloudflareContracts10.Accounts.AbuseReports.Mitigations.Request.GetQuery.Sort {
    public var description: String { rawValue }
}

extension CloudflareContracts10.Accounts.AbuseReports.Mitigations.Request.GetQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts10.Accounts.AbuseReports.Mitigations.Request.GetQuery.EntityType {
    public var description: String { rawValue }
}

extension CloudflareContracts10.Accounts.AbuseReports.Mitigations.Request.GetQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case typeAsc = "type,asc"
        case typeDesc = "type,desc"
        case effectiveDateAsc = "effective_date,asc"
        case effectiveDateDesc = "effective_date,desc"
        case statusAsc = "status,asc"
        case statusDesc = "status,desc"
        case entityTypeAsc = "entity_type,asc"
        case entityTypeDesc = "entity_type,desc"
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Mitigations.Request.GetQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case active
        case inReview = "in_review"
        case cancelled
        case removed
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Mitigations.Request.GetQuery {
    public enum EntityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case urlPattern = "url_pattern"
        case account
        case zone
        case domain
        case workersScript = "workers_script"
        case customExpression = "custom_expression"
        case r2Bucket = "r2_bucket"
        case r2Object = "r2_object"
    }
}

extension CloudflareContracts10.Accounts.AbuseReports.Mitigations.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var mitigations: [Cloudflare.AbuseReportsMitigationListItem]

        public init(mitigations: [Cloudflare.AbuseReportsMitigationListItem]) {
            self.mitigations = mitigations
        }
    }
}
