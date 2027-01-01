public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
import Form_IETF_RFC_4648
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_4648
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_4648
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Instances: Instances.Interface, Sendable {
        public protocol Interface {
            var archive: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Archive { get }
            var unarchive: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Unarchive { get }
            var export: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Export { get }
            func list(
                accountId: String,
                findingId: IETF.RFC.`4648`.Base64.Bytes,
                _ query: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.PosturePaginatedFindingInstanceList
            func get(
                accountId: String,
                findingId: IETF.RFC.`4648`.Base64.Bytes,
                instanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostureFindingInstanceResponse
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "data-security/posture/findings"
        HTTP.Segment.form(IETF.RFC.`4648`.Base64.Bytes.self)
        "instances"
        HTTP.Query.form(CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PosturePaginatedFindingInstanceList.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PosturePaginatedFindingInstanceList.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "data-security/posture/findings"
        HTTP.Segment.form(IETF.RFC.`4648`.Base64.Bytes.self)
        "instances"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureFindingInstanceResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureFindingInstanceResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var archived: Bool?
        public var cursor: String?
        public var direction: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Request.ListQuery.Direction?
        public var maxAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var minAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var order: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Request.ListQuery.Order?
        public var page: Int64?
        public var perPage: Int64?
        public var search: String?
        public var remediationStatuses: Cloudflare.Joined<CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Request.ListQuery.RemediationStatuses>?
        public var findingInstanceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var assetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            archived: Bool? = nil,
            cursor: String? = nil,
            direction: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Request.ListQuery.Direction? = nil,
            maxAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            minAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            order: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Request.ListQuery.Order? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            search: String? = nil,
            remediationStatuses: Cloudflare.Joined<CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Request.ListQuery.RemediationStatuses>? = nil,
            findingInstanceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            assetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
        ) {
            self.archived = archived
            self.cursor = cursor
            self.direction = direction
            self.maxAfflictionDate = maxAfflictionDate
            self.minAfflictionDate = minAfflictionDate
            self.order = order
            self.page = page
            self.perPage = perPage
            self.search = search
            self.remediationStatuses = remediationStatuses
            self.findingInstanceIds = findingInstanceIds
            self.assetIds = assetIds
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Request.ListQuery.RemediationStatuses {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case afflictionDate = "affliction_date"
        case assetName = "asset.name"
        case remediationStatus = "remediation.status"
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Request.ListQuery {
    public enum RemediationStatuses: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case pending
        case processing
        case validating
        case completed
        case failed
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Findings: Findings.Interface, Sendable {
        public protocol Interface {
            var export: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export { get }
            var ignore: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Ignore { get }
            var unignore: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Unignore { get }
            var instances: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.PosturePaginatedFindingList
            func get(accountId: String, findingId: IETF.RFC.`4648`.Base64.Bytes) async throws(Cloudflare.Failure) -> Cloudflare.PostureFindingResponse
            func resetFindingSeverity(accountId: String, findingId: IETF.RFC.`4648`.Base64.Bytes) async throws(Cloudflare.Failure) -> Cloudflare.PostureFindingResponse
            func tuneFindingSeverity(
                accountId: String,
                findingId: IETF.RFC.`4648`.Base64.Bytes,
                _ request: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.TuneFindingSeverity
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostureFindingResponse
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "data-security/posture/findings"
        HTTP.Query.form(CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PosturePaginatedFindingList.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PosturePaginatedFindingList.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "data-security/posture/findings"
        HTTP.Segment.form(IETF.RFC.`4648`.Base64.Bytes.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureFindingResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureFindingResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.ResetFindingSeverity: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "data-security/posture/findings"
        HTTP.Segment.form(IETF.RFC.`4648`.Base64.Bytes.self)
        "reset_finding_severity"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureFindingResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureFindingResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.TuneFindingSeverity: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "data-security/posture/findings"
        HTTP.Segment.form(IETF.RFC.`4648`.Base64.Bytes.self)
        "tune_finding_severity"
        HTTP.Body.json(CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.TuneFindingSeverity.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureFindingResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureFindingResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var direction: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Direction?
        public var ignored: Bool?
        public var integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var maxAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var minAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var observation: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Observation?
        public var order: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Order?
        public var page: Int64?
        public var perPage: Int64?
        public var product: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Product?
        public var search: String?
        public var severity: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Severity?
        public var type: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.TypeValue?
        public var vendor: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Vendor?
        public var findingTypeIds: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            cursor: String? = nil,
            direction: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Direction? = nil,
            ignored: Bool? = nil,
            integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            maxAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            minAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            observation: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Observation? = nil,
            order: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Order? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            product: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Product? = nil,
            search: String? = nil,
            severity: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Severity? = nil,
            type: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.TypeValue? = nil,
            vendor: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Vendor? = nil,
            findingTypeIds: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.cursor = cursor
            self.direction = direction
            self.ignored = ignored
            self.integrationId = integrationId
            self.maxAfflictionDate = maxAfflictionDate
            self.minAfflictionDate = minAfflictionDate
            self.observation = observation
            self.order = order
            self.page = page
            self.perPage = perPage
            self.product = product
            self.search = search
            self.severity = severity
            self.type = type
            self.vendor = vendor
            self.findingTypeIds = findingTypeIds
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TuneFindingSeverity: Hashable, Sendable, JSON.Coded {
        public var newSeverity: Int64

        public init(newSeverity: Int64) {
            self.newSeverity = newSeverity
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Observation {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Product {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Severity {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Vendor {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery {
    public enum Observation: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case activity = "Activity"
        case insight = "Insight"
        case issue = "Issue"
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case findingName = "finding.name"
        case instanceCount = "instance_count"
        case integrationName = "integration.name"
        case latestAfflictionDate = "latest_affliction_date"
        case severity
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery {
    public enum Product: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cloud = "Cloud"
        case saas = "Saas"
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery {
    public enum Severity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case critical = "Critical"
        case high = "High"
        case medium = "Medium"
        case low = "Low"
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case content = "Content"
        case posture = "Posture"
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery {
    public enum Vendor: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case anthropic = "ANTHROPIC"
        case aws = "AWS"
        case bitbucket = "BITBUCKET"
        case box = "BOX"
        case confluence = "CONFLUENCE"
        case dropbox = "DROPBOX"
        case github = "GITHUB"
        case googleCloudPlatform = "GOOGLE_CLOUD_PLATFORM"
        case googleWorkspace = "GOOGLE_WORKSPACE"
        case jira = "JIRA"
        case microsoft = "MICROSOFT"
        case microsoftInternal = "MICROSOFT_INTERNAL"
        case openai = "OPENAI"
        case salesforce = "SALESFORCE"
        case servicenow = "SERVICENOW"
        case slack = "SLACK"
        case zoom = "ZOOM"
    }
}
