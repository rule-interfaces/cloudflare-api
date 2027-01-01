public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON

extension CloudflareContracts46.SecurityCenter.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TypeValue: TypeValue.Interface, Sendable {
        public protocol Interface {
            func list(
                accountOrZone: String,
                accountOrZoneId: String,
                _ query: CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterValueCountsResponse
        }
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.TypeValue: HTTP.Interface {}

extension CloudflareContracts46.SecurityCenter.Insights.TypeValue.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/security-center/insights/type", "client/v4/zones/{}/security-center/insights/type")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "security-center/insights/type"
        HTTP.Query.form(CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecurityCenterValueCountsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecurityCenterValueCountsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.TypeValue {
    public enum Request {}
}

extension CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var dismissed: Bool?
        public var issueClass: [String]?
        public var issueType: [CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery.IssueType]?
        public var product: [String]?
        public var source: [CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery.Source]?
        public var severity: [CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery.Severity]?
        public var subject: [String]?
        @Named("issue_class~neq")
        public var issueClassNeq: [String]?
        @Named("issue_type~neq")
        public var issueTypeNeq: [CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery.IssueTypeNeq]?
        @Named("product~neq")
        public var productNeq: [String]?
        @Named("severity~neq")
        public var severityNeq: [CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery.SeverityNeq]?
        @Named("subject~neq")
        public var subjectNeq: [String]?

        public init(
            dismissed: Bool? = nil,
            issueClass: [String]? = nil,
            issueType: [CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery.IssueType]? = nil,
            product: [String]? = nil,
            source: [CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery.Source]? = nil,
            severity: [CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery.Severity]? = nil,
            subject: [String]? = nil,
            issueClassNeq: [String]? = nil,
            issueTypeNeq: [CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery.IssueTypeNeq]? = nil,
            productNeq: [String]? = nil,
            severityNeq: [CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery.SeverityNeq]? = nil,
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

extension CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery.IssueType {
    public var description: String { rawValue }
}

extension CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery.Source {
    public var description: String { rawValue }
}

extension CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery.Severity {
    public var description: String { rawValue }
}

extension CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery.IssueTypeNeq {
    public var description: String { rawValue }
}

extension CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery.SeverityNeq {
    public var description: String { rawValue }
}

extension CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery {
    public enum IssueType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case complianceViolation = "compliance_violation"
        case emailSecurity = "email_security"
        case exposedInfrastructure = "exposed_infrastructure"
        case insecureConfiguration = "insecure_configuration"
        case weakAuthentication = "weak_authentication"
        case configurationSuggestion = "configuration_suggestion"
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery {
    public enum Source: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cloudflare
        case riskrecon
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery {
    public enum Severity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case low
        case moderate
        case critical
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery {
    public enum IssueTypeNeq: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case complianceViolation = "compliance_violation"
        case emailSecurity = "email_security"
        case exposedInfrastructure = "exposed_infrastructure"
        case insecureConfiguration = "insecure_configuration"
        case weakAuthentication = "weak_authentication"
        case configurationSuggestion = "configuration_suggestion"
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery {
    public enum SeverityNeq: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case low
        case moderate
        case critical
    }
}
