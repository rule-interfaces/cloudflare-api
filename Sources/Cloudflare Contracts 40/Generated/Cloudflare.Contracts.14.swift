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

extension CloudflareContracts40.Zones.SecurityCenter.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Classification: Classification.Interface, Sendable {
        public protocol Interface {
            func update(
                zoneId: String,
                issueId: String,
                _ request: CloudflareContracts40.Zones.SecurityCenter.Insights.Classification.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterApiResponseSingle
        }
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Classification: HTTP.Interface {}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Classification.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "security-center/insights"
        \.issueId
        "classification"
        HTTP.Body.json(CloudflareContracts40.Zones.SecurityCenter.Insights.Classification.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecurityCenterApiResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecurityCenterApiResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Classification {
    public enum Request {}
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Classification.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var classification: CloudflareContracts40.Zones.SecurityCenter.Insights.Classification.Request.Update.Classification?
        public var rationale: String?

        public init(classification: CloudflareContracts40.Zones.SecurityCenter.Insights.Classification.Request.Update.Classification? = nil, rationale: String? = nil) {
            self.classification = classification
            self.rationale = rationale
        }
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Classification.Request.Update.Classification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "false_positive": .falsePositive
            case "accept_risk": .acceptRisk
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .falsePositive: "false_positive"
        case .acceptRisk: "accept_risk"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Classification.Request.Update {
    public enum Classification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case falsePositive
        case acceptRisk
        case other
        case otherValue(String)
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dismiss: Dismiss.Interface, Sendable {
        public protocol Interface {
            func replace(
                zoneId: String,
                issueId: String,
                _ request: CloudflareContracts40.Zones.SecurityCenter.Insights.Dismiss.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterApiResponseSingle
        }
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Dismiss: HTTP.Interface {}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Dismiss.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "security-center/insights"
        \.issueId
        "dismiss"
        HTTP.Body.json(CloudflareContracts40.Zones.SecurityCenter.Insights.Dismiss.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecurityCenterApiResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecurityCenterApiResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Dismiss {
    public enum Request {}
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Dismiss.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var dismiss: Bool?

        public init(dismiss: Bool? = nil) {
            self.dismiss = dismiss
        }
    }
}

extension CloudflareContracts40.Zones.SecurityCenter {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Insights: Insights.Interface, Sendable {
        public protocol Interface {
            var auditLog: CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog { get }
            var `class`: CloudflareContracts40.Zones.SecurityCenter.Insights.Class { get }
            var partnerCount: CloudflareContracts40.Zones.SecurityCenter.Insights.PartnerCount { get }
            var scans: CloudflareContracts40.Zones.SecurityCenter.Insights.Scans { get }
            var severity: CloudflareContracts40.Zones.SecurityCenter.Insights.Severity { get }
            var typeValue: CloudflareContracts40.Zones.SecurityCenter.Insights.TypeValue { get }
            var classification: CloudflareContracts40.Zones.SecurityCenter.Insights.Classification { get }
            var dismiss: CloudflareContracts40.Zones.SecurityCenter.Insights.Dismiss { get }
            func get(
                zoneId: String,
                _ query: CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SecurityCenter.Insights.Reply.Get
        }
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights: HTTP.Interface {}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "security-center/insights"
        HTTP.Query.form(CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts40.Zones.SecurityCenter.Insights.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts40.Zones.SecurityCenter.Insights.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights {
    public enum Request {}
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var dismissed: Bool?
        public var issueClass: [String]?
        public var issueType: [CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery.IssueType]?
        public var product: [String]?
        public var source: [CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery.Source]?
        public var severity: [CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery.Severity]?
        public var subject: [String]?
        @Named("issue_class~neq")
        public var issueClassNeq: [String]?
        @Named("issue_type~neq")
        public var issueTypeNeq: [CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery.IssueTypeNeq]?
        @Named("product~neq")
        public var productNeq: [String]?
        @Named("severity~neq")
        public var severityNeq: [CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery.SeverityNeq]?
        @Named("subject~neq")
        public var subjectNeq: [String]?
        public var page: Int64?
        public var perPage: Int64?

        public init(
            dismissed: Bool? = nil,
            issueClass: [String]? = nil,
            issueType: [CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery.IssueType]? = nil,
            product: [String]? = nil,
            source: [CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery.Source]? = nil,
            severity: [CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery.Severity]? = nil,
            subject: [String]? = nil,
            issueClassNeq: [String]? = nil,
            issueTypeNeq: [CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery.IssueTypeNeq]? = nil,
            productNeq: [String]? = nil,
            severityNeq: [CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery.SeverityNeq]? = nil,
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

extension CloudflareContracts40.Zones.SecurityCenter.Insights {
    public enum Reply {}
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts40.Zones.SecurityCenter.Insights.Reply.Get.Success
        public var result: Cloudflare.Result38?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.Result38? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts40.Zones.SecurityCenter.Insights.Reply.Get.Success, result: Cloudflare.Result38?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery.IssueType {
    public var description: String { rawValue }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery.Source {
    public var description: String { rawValue }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery.Severity {
    public var description: String { rawValue }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery.IssueTypeNeq {
    public var description: String { rawValue }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery.SeverityNeq {
    public var description: String { rawValue }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery {
    public enum IssueType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case complianceViolation = "compliance_violation"
        case emailSecurity = "email_security"
        case exposedInfrastructure = "exposed_infrastructure"
        case insecureConfiguration = "insecure_configuration"
        case weakAuthentication = "weak_authentication"
        case configurationSuggestion = "configuration_suggestion"
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery {
    public enum Source: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cloudflare
        case riskrecon
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery {
    public enum Severity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case low
        case moderate
        case critical
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery {
    public enum IssueTypeNeq: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case complianceViolation = "compliance_violation"
        case emailSecurity = "email_security"
        case exposedInfrastructure = "exposed_infrastructure"
        case insecureConfiguration = "insecure_configuration"
        case weakAuthentication = "weak_authentication"
        case configurationSuggestion = "configuration_suggestion"
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery {
    public enum SeverityNeq: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case low
        case moderate
        case critical
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Reply.Get.Success {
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

extension CloudflareContracts40.Zones.SecurityCenter.Insights.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
