public import Cloudflare_Namespace
public import Cloudflare_Types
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
    public struct FindingTypes: FindingTypes.Interface, Sendable {
        public protocol Interface {
            var validate: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Validate { get }
            var remediationTypes: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.RemediationTypes { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.PosturePaginatedFindingTypeList
            func create(
                accountId: String,
                _ request: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostureCustomFindingTypeSingleResponse
            func get(accountId: String, findingTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.PostureFindingTypeResponse
            func replace(
                accountId: String,
                findingTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostureCustomFindingTypeSingleResponse
            func delete(accountId: String, findingTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "data-security/posture/finding_types"
        HTTP.Query.form(CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PosturePaginatedFindingTypeList.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PosturePaginatedFindingTypeList.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "data-security/posture/finding_types"
        HTTP.Body.json(CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureCustomFindingTypeSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureCustomFindingTypeSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "data-security/posture/finding_types"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureFindingTypeResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureFindingTypeResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "data-security/posture/finding_types"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureCustomFindingTypeSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureCustomFindingTypeSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "data-security/posture/finding_types"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var vendors: Cloudflare.Joined<CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Vendors>?
        public var types: Cloudflare.Joined<CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Types>?
        public var origins: Cloudflare.Joined<CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Origins>?
        public var severities: Cloudflare.Joined<CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Severities>?
        public var search: String?
        public var quarantined: Bool?
        public var minUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var maxUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var order: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Order?
        public var direction: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Direction?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            vendors: Cloudflare.Joined<CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Vendors>? = nil,
            types: Cloudflare.Joined<CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Types>? = nil,
            origins: Cloudflare.Joined<CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Origins>? = nil,
            severities: Cloudflare.Joined<CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Severities>? = nil,
            search: String? = nil,
            quarantined: Bool? = nil,
            minUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            maxUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            order: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Direction? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.vendors = vendors
            self.types = types
            self.origins = origins
            self.severities = severities
            self.search = search
            self.quarantined = quarantined
            self.minUpdatedAt = minUpdatedAt
            self.maxUpdatedAt = maxUpdatedAt
            self.order = order
            self.direction = direction
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var appliesToAllIntegrations: Bool
        public var assetClass: String
        public var assetVendor: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.Create.AssetVendor
        public var description: String
        public var expression: String
        public var name: String
        public var severity: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.Create.Severity
        public var integrationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            appliesToAllIntegrations: Bool,
            assetClass: String,
            assetVendor: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.Create.AssetVendor,
            description: String,
            expression: String,
            name: String,
            severity: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.Create.Severity,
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

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var appliesToAllIntegrations: Bool
        public var description: String?
        public var integrationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var name: String?
        public var severity: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.Replace.Severity?

        public init(
            appliesToAllIntegrations: Bool,
            description: String? = nil,
            integrationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            name: String? = nil,
            severity: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.Replace.Severity? = nil
        ) {
            self.appliesToAllIntegrations = appliesToAllIntegrations
            self.description = description
            self.integrationIds = integrationIds
            self.name = name
            self.severity = severity
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Vendors {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Types {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Origins {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Severities {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery {
    public enum Vendors: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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
        case openai = "OPENAI"
        case salesforce = "SALESFORCE"
        case servicenow = "SERVICENOW"
        case slack = "SLACK"
        case zoom = "ZOOM"
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery {
    public enum Types: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case content = "Content"
        case posture = "Posture"
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery {
    public enum Origins: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case custom
        case system
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery {
    public enum Severities: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
        case matchCount = "match_count"
        case name
        case vendor
        case type
        case origin
        case severity
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.Create.AssetVendor {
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

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.Create.Severity {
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

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.Create {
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

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.Create {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.Replace.Severity {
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

extension CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.Replace {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case other(String)
    }
}
