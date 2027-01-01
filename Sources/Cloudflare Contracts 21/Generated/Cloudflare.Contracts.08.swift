public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_7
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

extension CloudflareContracts21.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Infrastructure: Infrastructure.Interface, Sendable {
        public protocol Interface {
            var targets: CloudflareContracts21.Accounts.Infrastructure.Targets { get }
        }
    }
}

extension CloudflareContracts21.Accounts.Infrastructure: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.Asn {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subnets: Subnets.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, asn: Int64) async throws(Cloudflare.Failure) -> CloudflareContracts21.Accounts.Intel.Asn.Subnets.Reply.List
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.Asn.Subnets: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.Asn.Subnets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "intel/asn"
        \.asn
        "subnets"
    }
}

extension CloudflareContracts21.Accounts.Intel.Asn.Subnets {
    public enum Reply {}
}

extension CloudflareContracts21.Accounts.Intel.Asn.Subnets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var asn: Int64?
        public var count: Double?
        public var ipCountTotal: Int64?
        public var page: Int64?
        public var perPage: Int64?
        public var subnets: [String]?

        public init(asn: Int64? = nil, count: Double? = nil, ipCountTotal: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil, subnets: [String]? = nil) {
            self.asn = asn
            self.count = count
            self.ipCountTotal = ipCountTotal
            self.page = page
            self.perPage = perPage
            self.subnets = subnets
        }
    }
}

extension CloudflareContracts21.Accounts.Intel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Asn: Asn.Interface, Sendable {
        public protocol Interface {
            var subnets: CloudflareContracts21.Accounts.Intel.Asn.Subnets { get }
            func get(accountId: String, asn: Int64) async throws(Cloudflare.Failure) -> Cloudflare.IntelAsnComponentsSchemasResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.Asn: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.Asn.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "intel/asn"
        \.asn
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IntelAsnComponentsSchemasResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IntelAsnComponentsSchemasResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IssueTypes: IssueTypes.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.IssueTypes.Reply.List
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.IssueTypes: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.IssueTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "intel/attack-surface-report/issue-types"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.IssueTypes.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.IssueTypes.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.IssueTypes {
    public enum Reply {}
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.IssueTypes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.IssueTypes.Reply.List.Success
        public var result: [String]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [String]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.IssueTypes.Reply.List.Success, result: [String]?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.IssueTypes.Reply.List.Success {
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

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.IssueTypes.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Class: Class.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterValueCountsResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "intel/attack-surface-report/issues/class"
        HTTP.Query.form(CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecurityCenterValueCountsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecurityCenterValueCountsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var dismissed: Bool?
        public var issueClass: [String]?
        public var issueType: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery.IssueType]?
        public var product: [String]?
        public var source: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery.Source]?
        public var severity: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery.Severity]?
        public var subject: [String]?
        @Named("issue_class~neq")
        public var issueClassNeq: [String]?
        @Named("issue_type~neq")
        public var issueTypeNeq: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery.IssueTypeNeq]?
        @Named("product~neq")
        public var productNeq: [String]?
        @Named("severity~neq")
        public var severityNeq: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery.SeverityNeq]?
        @Named("subject~neq")
        public var subjectNeq: [String]?

        public init(
            dismissed: Bool? = nil,
            issueClass: [String]? = nil,
            issueType: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery.IssueType]? = nil,
            product: [String]? = nil,
            source: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery.Source]? = nil,
            severity: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery.Severity]? = nil,
            subject: [String]? = nil,
            issueClassNeq: [String]? = nil,
            issueTypeNeq: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery.IssueTypeNeq]? = nil,
            productNeq: [String]? = nil,
            severityNeq: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery.SeverityNeq]? = nil,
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

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery.IssueType {
    public var description: String { rawValue }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery.Source {
    public var description: String { rawValue }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery.Severity {
    public var description: String { rawValue }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery.IssueTypeNeq {
    public var description: String { rawValue }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery.SeverityNeq {
    public var description: String { rawValue }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery {
    public enum IssueType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case complianceViolation = "compliance_violation"
        case emailSecurity = "email_security"
        case exposedInfrastructure = "exposed_infrastructure"
        case insecureConfiguration = "insecure_configuration"
        case weakAuthentication = "weak_authentication"
        case configurationSuggestion = "configuration_suggestion"
    }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery {
    public enum Source: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cloudflare
        case riskrecon
    }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery {
    public enum Severity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case low
        case moderate
        case critical
    }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery {
    public enum IssueTypeNeq: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case complianceViolation = "compliance_violation"
        case emailSecurity = "email_security"
        case exposedInfrastructure = "exposed_infrastructure"
        case insecureConfiguration = "insecure_configuration"
        case weakAuthentication = "weak_authentication"
        case configurationSuggestion = "configuration_suggestion"
    }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery {
    public enum SeverityNeq: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case low
        case moderate
        case critical
    }
}
