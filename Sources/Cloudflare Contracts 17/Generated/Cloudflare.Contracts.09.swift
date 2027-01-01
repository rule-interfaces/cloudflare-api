public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_6
public import Cloudflare_Types_8
public import Coder
public import Form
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

extension CloudflareContracts17.Accounts.D1.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.D1InsightsSettingsResponse
            func replace(accountId: String, _ request: CloudflareContracts17.Accounts.D1.Insights.Settings.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.D1InsightsSettingsResponse
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Settings: HTTP.Interface {}

extension CloudflareContracts17.Accounts.D1.Insights.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "d1/insights/settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.D1InsightsSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.D1InsightsSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "d1/insights/settings"
        HTTP.Body.json(CloudflareContracts17.Accounts.D1.Insights.Settings.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.D1InsightsSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.D1InsightsSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Settings {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.D1.Insights.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var aiEnabled: Bool

        public init(aiEnabled: Bool) {
            self.aiEnabled = aiEnabled
        }
    }
}

extension CloudflareContracts17.Accounts.D1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Insights: Insights.Interface, Sendable {
        public protocol Interface {
            var databases: CloudflareContracts17.Accounts.D1.Insights.Databases { get }
            var queries: CloudflareContracts17.Accounts.D1.Insights.Queries { get }
            var recommendations: CloudflareContracts17.Accounts.D1.Insights.Recommendations { get }
            var settings: CloudflareContracts17.Accounts.D1.Insights.Settings { get }
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Insights: HTTP.Interface {}

extension CloudflareContracts17.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct D1: D1.Interface, Sendable {
        public protocol Interface {
            var database: CloudflareContracts17.Accounts.D1.Database { get }
            var insights: CloudflareContracts17.Accounts.D1.Insights { get }
        }
    }
}

extension CloudflareContracts17.Accounts.D1: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts17.Accounts.DataSecurity.Posture.Actions.Jobs.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostureCreateAssetRemediationJobsResponse
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Actions.Jobs: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Actions.Jobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "data-security/posture/actions/jobs"
        HTTP.Body.json(CloudflareContracts17.Accounts.DataSecurity.Posture.Actions.Jobs.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureCreateAssetRemediationJobsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureCreateAssetRemediationJobsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Actions.Jobs {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Actions.Jobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var actionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var assetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var parameters: JSON?

        public init(
            actionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            assetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            parameters: JSON? = nil
        ) {
            self.actionId = actionId
            self.assetIds = assetIds
            self.integrationId = integrationId
            self.parameters = parameters
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var jobs: CloudflareContracts17.Accounts.DataSecurity.Posture.Actions.Jobs { get }
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Actions: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ActionTypes: ActionTypes.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                assetClass: String,
                _ query: CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.ActionTypes.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostureAssetActionTypePaginatedListResponse
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.ActionTypes: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.ActionTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "data-security/posture/asset_schemas"
        \.assetClass
        "action_types"
        HTTP.Query.form(CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.ActionTypes.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureAssetActionTypePaginatedListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureAssetActionTypePaginatedListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.ActionTypes {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.ActionTypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?

        public init(cursor: String? = nil, perPage: Int64? = nil) {
            self.cursor = cursor
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AssetSchemas: AssetSchemas.Interface, Sendable {
        public protocol Interface {
            var actionTypes: CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.ActionTypes { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostureAssetSchemaListResponse
            func get(accountId: String, assetClass: String) async throws(Cloudflare.Failure) -> Cloudflare.PostureAssetSchemaResponse
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "data-security/posture/asset_schemas"
        HTTP.Query.form(CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureAssetSchemaListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureAssetSchemaListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "data-security/posture/asset_schemas"
        \.assetClass
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureAssetSchemaResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureAssetSchemaResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var vendor: CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.Request.ListQuery.Vendor?

        public init(vendor: CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.Request.ListQuery.Vendor? = nil) {
            self.vendor = vendor
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.Request.ListQuery.Vendor {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.Request.ListQuery {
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
        case openai = "OPENAI"
        case salesforce = "SALESFORCE"
        case servicenow = "SERVICENOW"
        case slack = "SLACK"
        case workday = "WORKDAY"
        case zoom = "ZOOM"
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Content {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Export.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostureExportJobResponse
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Export: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Export.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "data-security/posture/content/export"
        HTTP.Body.json(CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Export.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureExportJobResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureExportJobResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Export {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Export.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var dlpProfileInformation: [Cloudflare.PostureDLPProfile]
        public var dlpProfileId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var integrationId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var maxAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var minAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var orders: [Cloudflare.PostureContentOrder]?
        public var search: String?
        public var vendors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Export.Request.Create.Vendors]?

        public init(
            dlpProfileInformation: [Cloudflare.PostureDLPProfile],
            dlpProfileId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            integrationId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            maxAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            minAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            orders: [Cloudflare.PostureContentOrder]? = nil,
            search: String? = nil,
            vendors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Export.Request.Create.Vendors]? = nil
        ) {
            self.dlpProfileInformation = dlpProfileInformation
            self.dlpProfileId = dlpProfileId
            self.integrationId = integrationId
            self.maxAfflictionDate = maxAfflictionDate
            self.minAfflictionDate = minAfflictionDate
            self.orders = orders
            self.search = search
            self.vendors = vendors
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Export.Request.Create.Vendors {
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
            case "MICROSOFT_INTERNAL": .microsoftInternal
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
        case .microsoftInternal: "MICROSOFT_INTERNAL"
        case .openai: "OPENAI"
        case .salesforce: "SALESFORCE"
        case .servicenow: "SERVICENOW"
        case .slack: "SLACK"
        case .zoom: "ZOOM"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Export.Request.Create {
    public enum Vendors: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
        case microsoftInternal
        case openai
        case salesforce
        case servicenow
        case slack
        case zoom
        case other(String)
    }
}
