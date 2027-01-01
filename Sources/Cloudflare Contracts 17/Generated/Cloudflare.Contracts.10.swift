public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_8
public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts17.Accounts.DataSecurity.Posture {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            var export: CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Export { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.PosturePaginatedContentAssetList
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Content: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Content.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "data-security/posture/content"
        HTTP.Query.form(CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PosturePaginatedContentAssetList.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PosturePaginatedContentAssetList.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Content {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var direction: CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Request.ListQuery.Direction?
        public var dlpProfileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var maxAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var minAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var order: CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Request.ListQuery.Order?
        public var page: Int64?
        public var perPage: Int64?
        public var search: String?
        public var vendor: CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Request.ListQuery.Vendor?

        public init(
            direction: CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Request.ListQuery.Direction? = nil,
            dlpProfileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            maxAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            minAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            order: CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Request.ListQuery.Order? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            search: String? = nil,
            vendor: CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Request.ListQuery.Vendor? = nil
        ) {
            self.direction = direction
            self.dlpProfileId = dlpProfileId
            self.integrationId = integrationId
            self.maxAfflictionDate = maxAfflictionDate
            self.minAfflictionDate = minAfflictionDate
            self.order = order
            self.page = page
            self.perPage = perPage
            self.search = search
            self.vendor = vendor
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Request.ListQuery.Vendor {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case assetName = "asset_name"
        case dlpProfileCount = "dlp_profile_count"
        case integrationName = "integration_name"
        case latestAfflictionDate = "latest_affliction_date"
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Request.ListQuery {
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

extension CloudflareContracts17.Accounts.DataSecurity.Posture {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Exports: Exports.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts17.Accounts.DataSecurity.Posture.Exports.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.PosturePaginatedExportJobList
            func get(accountId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.PostureExportJobResponse
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Exports: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Exports.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "data-security/posture/exports"
        HTTP.Query.form(CloudflareContracts17.Accounts.DataSecurity.Posture.Exports.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PosturePaginatedExportJobList.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PosturePaginatedExportJobList.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Exports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "data-security/posture/exports"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureExportJobResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureExportJobResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Exports {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Exports.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var status: CloudflareContracts17.Accounts.DataSecurity.Posture.Exports.Request.ListQuery.Status?

        public init(page: Int64? = nil, perPage: Int64? = nil, status: CloudflareContracts17.Accounts.DataSecurity.Posture.Exports.Request.ListQuery.Status? = nil) {
            self.page = page
            self.perPage = perPage
            self.status = status
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Exports.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Exports.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending = "Pending"
        case success = "Success"
        case failure = "Failure"
        case rescheduled = "Rescheduled"
        case inProgress = "In-Progress"
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Validate.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostureValidateFindingTypeResponse
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Validate: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Validate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "data-security/posture/finding_types/validate"
        HTTP.Body.json(CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Validate.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureValidateFindingTypeResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureValidateFindingTypeResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Validate {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Validate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var appliesToAllIntegrations: Bool
        public var assetClass: String
        public var assetVendor: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Validate.Request.Create.AssetVendor
        public var description: String
        public var expression: String
        public var name: String
        public var severity: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Validate.Request.Create.Severity
        public var integrationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            appliesToAllIntegrations: Bool,
            assetClass: String,
            assetVendor: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Validate.Request.Create.AssetVendor,
            description: String,
            expression: String,
            name: String,
            severity: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Validate.Request.Create.Severity,
            integrationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
        ) {
            self.appliesToAllIntegrations = appliesToAllIntegrations
            self.assetClass = assetClass
            self.assetVendor = assetVendor
            self.description = description
            self.expression = expression
            self.name = name
            self.severity = severity
            self.integrationIds = integrationIds
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Validate.Request.Create.AssetVendor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANTHROPIC": .anthropic
            case "AWS": .aws
            case "BITBUCKET": .bitbucket
            case "BOX": .box
            case "CONFLUENCE": .confluence
            case "DROPBOX": .dropbox
            case "GITHUB": .github
            case "GOOGLE_CLOUD_PLATFORM": .googleCloudPlatform
            case "GOOGLE_WORKSPACE": .googleWorkspace
            case "JIRA": .jira
            case "MICROSOFT": .microsoft
            case "OPENAI": .openai
            case "SALESFORCE": .salesforce
            case "SERVICENOW": .servicenow
            case "SLACK": .slack
            case "ZOOM": .zoom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anthropic: "ANTHROPIC"
        case .aws: "AWS"
        case .bitbucket: "BITBUCKET"
        case .box: "BOX"
        case .confluence: "CONFLUENCE"
        case .dropbox: "DROPBOX"
        case .github: "GITHUB"
        case .googleCloudPlatform: "GOOGLE_CLOUD_PLATFORM"
        case .googleWorkspace: "GOOGLE_WORKSPACE"
        case .jira: "JIRA"
        case .microsoft: "MICROSOFT"
        case .openai: "OPENAI"
        case .salesforce: "SALESFORCE"
        case .servicenow: "SERVICENOW"
        case .slack: "SLACK"
        case .zoom: "ZOOM"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Validate.Request.Create.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Critical": .critical
            case "High": .high
            case "Medium": .medium
            case "Low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "Critical"
        case .high: "High"
        case .medium: "Medium"
        case .low: "Low"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Validate.Request.Create {
    public enum AssetVendor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anthropic
        case aws
        case bitbucket
        case box
        case confluence
        case dropbox
        case github
        case googleCloudPlatform
        case googleWorkspace
        case jira
        case microsoft
        case openai
        case salesforce
        case servicenow
        case slack
        case zoom
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Validate.Request.Create {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RemediationTypes: RemediationTypes.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                findingTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.RemediationTypes.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.PosturePaginatedRemediationTypeList
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.RemediationTypes: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.RemediationTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "data-security/posture/finding_types"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "remediation_types"
        HTTP.Query.form(CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.RemediationTypes.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PosturePaginatedRemediationTypeList.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PosturePaginatedRemediationTypeList.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.RemediationTypes {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.RemediationTypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var cursor: String?
        public var page: Int64?
        public var perPage: Int64?

        public init(integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, cursor: String? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.integrationId = integrationId
            self.cursor = cursor
            self.page = page
            self.perPage = perPage
        }
    }
}
