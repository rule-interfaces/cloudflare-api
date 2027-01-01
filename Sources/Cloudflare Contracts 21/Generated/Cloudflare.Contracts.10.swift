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

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dismiss: Dismiss.Interface, Sendable {
        public protocol Interface {
            func replace(
                accountId: String,
                issueId: String,
                _ request: CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Dismiss.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterApiResponseSingle
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Dismiss: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Dismiss.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "intel/attack-surface-report/issues"
        \.issueId
        "dismiss"
        HTTP.Body.json(CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Dismiss.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecurityCenterApiResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecurityCenterApiResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Dismiss {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Dismiss.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var dismiss: Bool?

        public init(dismiss: Bool? = nil) {
            self.dismiss = dismiss
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issues: Issues.Interface, Sendable {
        public protocol Interface {
            var `class`: CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class { get }
            var severity: CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Severity { get }
            var typeValue: CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.TypeValue { get }
            var dismiss: CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Dismiss { get }
            func get(
                accountId: String,
                _ query: CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Reply.Get
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "intel/attack-surface-report/issues"
        HTTP.Query.form(CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var dismissed: Bool?
        public var issueClass: [String]?
        public var issueType: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery.IssueType]?
        public var product: [String]?
        public var source: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery.Source]?
        public var severity: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery.Severity]?
        public var subject: [String]?
        @Named("issue_class~neq")
        public var issueClassNeq: [String]?
        @Named("issue_type~neq")
        public var issueTypeNeq: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery.IssueTypeNeq]?
        @Named("product~neq")
        public var productNeq: [String]?
        @Named("severity~neq")
        public var severityNeq: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery.SeverityNeq]?
        @Named("subject~neq")
        public var subjectNeq: [String]?
        public var page: Int64?
        public var perPage: Int64?

        public init(
            dismissed: Bool? = nil,
            issueClass: [String]? = nil,
            issueType: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery.IssueType]? = nil,
            product: [String]? = nil,
            source: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery.Source]? = nil,
            severity: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery.Severity]? = nil,
            subject: [String]? = nil,
            issueClassNeq: [String]? = nil,
            issueTypeNeq: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery.IssueTypeNeq]? = nil,
            productNeq: [String]? = nil,
            severityNeq: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery.SeverityNeq]? = nil,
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

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues {
    public enum Reply {}
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Reply.Get.Success
        public var result: Cloudflare.Result38?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.Result38? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Reply.Get.Success,
            result: Cloudflare.Result38?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery.IssueType {
    public var description: String { rawValue }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery.Source {
    public var description: String { rawValue }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery.Severity {
    public var description: String { rawValue }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery.IssueTypeNeq {
    public var description: String { rawValue }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery.SeverityNeq {
    public var description: String { rawValue }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery {
    public enum IssueType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case complianceViolation = "compliance_violation"
        case emailSecurity = "email_security"
        case exposedInfrastructure = "exposed_infrastructure"
        case insecureConfiguration = "insecure_configuration"
        case weakAuthentication = "weak_authentication"
        case configurationSuggestion = "configuration_suggestion"
    }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery {
    public enum Source: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cloudflare
        case riskrecon
    }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery {
    public enum Severity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case low
        case moderate
        case critical
    }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery {
    public enum IssueTypeNeq: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case complianceViolation = "compliance_violation"
        case emailSecurity = "email_security"
        case exposedInfrastructure = "exposed_infrastructure"
        case insecureConfiguration = "insecure_configuration"
        case weakAuthentication = "weak_authentication"
        case configurationSuggestion = "configuration_suggestion"
    }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery {
    public enum SeverityNeq: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case low
        case moderate
        case critical
    }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Reply.Get.Success {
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

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
