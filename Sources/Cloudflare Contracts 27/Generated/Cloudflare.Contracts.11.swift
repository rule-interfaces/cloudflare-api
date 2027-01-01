public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_7
public import Cloudflare_Types_8
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts27.Accounts.SecurityCenter {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Insights: Insights.Interface, Sendable {
        public protocol Interface {
            var auditLog: CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog { get }
            var `class`: CloudflareContracts27.Accounts.SecurityCenter.Insights.Class { get }
            var partnerCount: CloudflareContracts27.Accounts.SecurityCenter.Insights.PartnerCount { get }
            var scans: CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans { get }
            var severity: CloudflareContracts27.Accounts.SecurityCenter.Insights.Severity { get }
            var typeValue: CloudflareContracts27.Accounts.SecurityCenter.Insights.TypeValue { get }
            var classification: CloudflareContracts27.Accounts.SecurityCenter.Insights.Classification { get }
            var context: CloudflareContracts27.Accounts.SecurityCenter.Insights.Context { get }
            var dismiss: CloudflareContracts27.Accounts.SecurityCenter.Insights.Dismiss { get }
            func get(
                accountId: String,
                _ query: CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.SecurityCenter.Insights.Reply.Get
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights: HTTP.Interface {}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "security-center/insights"
        HTTP.Query.form(CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts27.Accounts.SecurityCenter.Insights.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts27.Accounts.SecurityCenter.Insights.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var dismissed: Bool?
        public var issueClass: [String]?
        public var issueType: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery.IssueType]?
        public var product: [String]?
        public var source: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery.Source]?
        public var severity: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery.Severity]?
        public var subject: [String]?
        @Named("issue_class~neq")
        public var issueClassNeq: [String]?
        @Named("issue_type~neq")
        public var issueTypeNeq: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery.IssueTypeNeq]?
        @Named("product~neq")
        public var productNeq: [String]?
        @Named("severity~neq")
        public var severityNeq: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery.SeverityNeq]?
        @Named("subject~neq")
        public var subjectNeq: [String]?
        public var page: Int64?
        public var perPage: Int64?

        public init(
            dismissed: Bool? = nil,
            issueClass: [String]? = nil,
            issueType: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery.IssueType]? = nil,
            product: [String]? = nil,
            source: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery.Source]? = nil,
            severity: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery.Severity]? = nil,
            subject: [String]? = nil,
            issueClassNeq: [String]? = nil,
            issueTypeNeq: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery.IssueTypeNeq]? = nil,
            productNeq: [String]? = nil,
            severityNeq: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery.SeverityNeq]? = nil,
            subjectNeq: [String]? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil
        ) {
            self.dismissed = dismissed
            self.issueClass = issueClass
            self.issueType = issueType
            self.product = product
            self.source = source
            self.severity = severity
            self.subject = subject
            self.issueClassNeq = issueClassNeq
            self.issueTypeNeq = issueTypeNeq
            self.productNeq = productNeq
            self.severityNeq = severityNeq
            self.subjectNeq = subjectNeq
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights {
    public enum Reply {}
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts27.Accounts.SecurityCenter.Insights.Reply.Get.Success
        public var result: Cloudflare.Result38?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.Result38? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts27.Accounts.SecurityCenter.Insights.Reply.Get.Success, result: Cloudflare.Result38?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery.IssueType {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery.Source {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery.Severity {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery.IssueTypeNeq {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery.SeverityNeq {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery {
    public enum IssueType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case complianceViolation = "compliance_violation"
        case emailSecurity = "email_security"
        case exposedInfrastructure = "exposed_infrastructure"
        case insecureConfiguration = "insecure_configuration"
        case weakAuthentication = "weak_authentication"
        case configurationSuggestion = "configuration_suggestion"
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery {
    public enum Source: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cloudflare
        case riskrecon
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery {
    public enum Severity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case low
        case moderate
        case critical
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery {
    public enum IssueTypeNeq: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case complianceViolation = "compliance_violation"
        case emailSecurity = "email_security"
        case exposedInfrastructure = "exposed_infrastructure"
        case insecureConfiguration = "insecure_configuration"
        case weakAuthentication = "weak_authentication"
        case configurationSuggestion = "configuration_suggestion"
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery {
    public enum SeverityNeq: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case low
        case moderate
        case critical
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Reply.Get.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Partners {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, partner: String) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterPartnerSettingsGetResponse
            func create(
                accountId: String,
                partner: String,
                _ request: CloudflareContracts27.Accounts.SecurityCenter.Partners.Settings.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterPartnerSettingsPostResponse
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Partners.Settings: HTTP.Interface {}

extension CloudflareContracts27.Accounts.SecurityCenter.Partners.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "security-center/partners"
        \.partner
        "settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecurityCenterPartnerSettingsGetResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecurityCenterPartnerSettingsGetResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Partners.Settings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "security-center/partners"
        \.partner
        "settings"
        HTTP.Body.json(CloudflareContracts27.Accounts.SecurityCenter.Partners.Settings.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecurityCenterPartnerSettingsPostResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecurityCenterPartnerSettingsPostResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Partners.Settings {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.SecurityCenter.Partners.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}
