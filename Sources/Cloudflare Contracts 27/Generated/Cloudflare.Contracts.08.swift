public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_4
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

extension CloudflareContracts27.Accounts.SecurityCenter.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Class: Class.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterValueCountsResponse
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Class: HTTP.Interface {}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "security-center/insights/class"
        HTTP.Query.form(CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecurityCenterValueCountsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecurityCenterValueCountsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Class {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var dismissed: Bool?
        public var issueClass: [String]?
        public var issueType: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery.IssueType]?
        public var product: [String]?
        public var source: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery.Source]?
        public var severity: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery.Severity]?
        public var subject: [String]?
        @Named("issue_class~neq")
        public var issueClassNeq: [String]?
        @Named("issue_type~neq")
        public var issueTypeNeq: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery.IssueTypeNeq]?
        @Named("product~neq")
        public var productNeq: [String]?
        @Named("severity~neq")
        public var severityNeq: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery.SeverityNeq]?
        @Named("subject~neq")
        public var subjectNeq: [String]?

        public init(
            dismissed: Bool? = nil,
            issueClass: [String]? = nil,
            issueType: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery.IssueType]? = nil,
            product: [String]? = nil,
            source: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery.Source]? = nil,
            severity: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery.Severity]? = nil,
            subject: [String]? = nil,
            issueClassNeq: [String]? = nil,
            issueTypeNeq: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery.IssueTypeNeq]? = nil,
            productNeq: [String]? = nil,
            severityNeq: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery.SeverityNeq]? = nil,
            subjectNeq: [String]? = nil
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
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery.IssueType {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery.Source {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery.Severity {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery.IssueTypeNeq {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery.SeverityNeq {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery {
    public enum IssueType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case complianceViolation = "compliance_violation"
        case emailSecurity = "email_security"
        case exposedInfrastructure = "exposed_infrastructure"
        case insecureConfiguration = "insecure_configuration"
        case weakAuthentication = "weak_authentication"
        case configurationSuggestion = "configuration_suggestion"
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery {
    public enum Source: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cloudflare
        case riskrecon
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery {
    public enum Severity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case low
        case moderate
        case critical
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery {
    public enum IssueTypeNeq: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case complianceViolation = "compliance_violation"
        case emailSecurity = "email_security"
        case exposedInfrastructure = "exposed_infrastructure"
        case insecureConfiguration = "insecure_configuration"
        case weakAuthentication = "weak_authentication"
        case configurationSuggestion = "configuration_suggestion"
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery {
    public enum SeverityNeq: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case low
        case moderate
        case critical
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PartnerCount: PartnerCount.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts27.Accounts.SecurityCenter.Insights.PartnerCount.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterPartnerInsightCountResponse
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.PartnerCount: HTTP.Interface {}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.PartnerCount.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "security-center/insights/partner-count"
        HTTP.Query.form(CloudflareContracts27.Accounts.SecurityCenter.Insights.PartnerCount.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecurityCenterPartnerInsightCountResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecurityCenterPartnerInsightCountResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.PartnerCount {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.PartnerCount.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public let source: CloudflareContracts27.Accounts.SecurityCenter.Insights.PartnerCount.Request.GetQuery.Source

        public init() {
            self.source = .riskrecon
        }

        private init(source: CloudflareContracts27.Accounts.SecurityCenter.Insights.PartnerCount.Request.GetQuery.Source) {
            self.source = source
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.PartnerCount.Request.GetQuery.Source {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.PartnerCount.Request.GetQuery {
    public enum Source: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case riskrecon
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scans: Scans.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Reply.Get
            func create(
                accountId: String,
                _ request: Cloudflare.SecurityCenterNewScanRequest
            ) async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Reply.Create
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans: HTTP.Interface {}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "security-center/insights/scans"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "security-center/insights/scans"
        HTTP.Body.json(Cloudflare.SecurityCenterNewScanRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans {
    public enum Reply {}
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Reply.Get.Success
        public var result: Cloudflare.SecurityCenterScansListResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.SecurityCenterScansListResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Reply.Get.Success,
            result: Cloudflare.SecurityCenterScansListResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Reply.Create.Success
        public var result: Cloudflare.SecurityCenterNewScanResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.SecurityCenterNewScanResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Reply.Create.Success,
            result: Cloudflare.SecurityCenterNewScanResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Reply.Get.Success {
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

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Reply.Create.Success {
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

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
