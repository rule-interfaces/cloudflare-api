public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_8
public import Coder
import Form_IETF_RFC_4122
import Form_IETF_RFC_4648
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
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostureExportJobResponse
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "data-security/posture/findings/export"
        HTTP.Body.json(CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureExportJobResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureExportJobResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ignored: Bool?
        public var integrationId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var maxAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var minAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var orders: [Cloudflare.PostureFindingExportOrderFilterRequest]?
        public var product: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export.Request.Create.Product?
        public var search: String?
        public var severities: [CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export.Request.Create.Severities]?
        public var vendors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export.Request.Create.Vendors]?

        public init(
            ignored: Bool? = nil,
            integrationId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            maxAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            minAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            orders: [Cloudflare.PostureFindingExportOrderFilterRequest]? = nil,
            product: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export.Request.Create.Product? = nil,
            search: String? = nil,
            severities: [CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export.Request.Create.Severities]? = nil,
            vendors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export.Request.Create.Vendors]? = nil
        ) {
            self.ignored = ignored
            self.integrationId = integrationId
            self.maxAfflictionDate = maxAfflictionDate
            self.minAfflictionDate = minAfflictionDate
            self.orders = orders
            self.product = product
            self.search = search
            self.severities = severities
            self.vendors = vendors
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export.Request.Create.Product {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SaaS": .saaS
            case "Cloud": .cloud
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .saaS: "SaaS"
        case .cloud: "Cloud"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export.Request.Create.Severities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CRITICAL": .critical
            case "HIGH": .high
            case "MEDIUM": .medium
            case "LOW": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "CRITICAL"
        case .high: "HIGH"
        case .medium: "MEDIUM"
        case .low: "LOW"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export.Request.Create.Vendors {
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

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export.Request.Create {
    public enum Product: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case saaS
        case cloud
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export.Request.Create {
    public enum Severities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export.Request.Create {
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

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ignore: Ignore.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Ignore.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostureFindingResponse
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Ignore: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Ignore.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "data-security/posture/findings/ignore"
        HTTP.Body.json(CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Ignore.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureFindingResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureFindingResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Ignore {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Ignore.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var checks: [String]

        public init(checks: [String]) {
            self.checks = checks
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unignore: Unignore.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Unignore.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostureFindingResponse
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Unignore: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Unignore.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "data-security/posture/findings/unignore"
        HTTP.Body.json(CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Unignore.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureFindingResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureFindingResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Unignore {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Unignore.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var checks: [String]

        public init(checks: [String]) {
            self.checks = checks
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Archive: Archive.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                findingId: IETF.RFC.`4648`.Base64.Bytes,
                _ request: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Archive.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostureFindingInstanceResponse
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Archive: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Archive.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "data-security/posture/findings"
        HTTP.Segment.form(IETF.RFC.`4648`.Base64.Bytes.self)
        "instances/archive"
        HTTP.Body.json(CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Archive.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureFindingInstanceResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureFindingInstanceResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Archive {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Archive.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var checkInstances: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(checkInstances: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.checkInstances = checkInstances
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unarchive: Unarchive.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                findingId: IETF.RFC.`4648`.Base64.Bytes,
                _ request: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Unarchive.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostureFindingInstanceResponse
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Unarchive: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Unarchive.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "data-security/posture/findings"
        HTTP.Segment.form(IETF.RFC.`4648`.Base64.Bytes.self)
        "instances/unarchive"
        HTTP.Body.json(CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Unarchive.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureFindingInstanceResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureFindingInstanceResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Unarchive {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Unarchive.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var checkInstances: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(checkInstances: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.checkInstances = checkInstances
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                storageNamespaceId: String,
                _ request: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Export.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostureExportJobResponse
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Export: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Export.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "data-security/posture/findings"
        \.storageNamespaceId
        "instances/export"
        HTTP.Body.json(CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Export.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureExportJobResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureExportJobResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Export {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Export.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var archived: Bool?
        public var maxAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var minAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var orders: [Cloudflare.PostureFindingInstanceExportOrderFilterRequest]?
        public var search: String?

        public init(
            archived: Bool? = nil,
            maxAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            minAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            orders: [Cloudflare.PostureFindingInstanceExportOrderFilterRequest]? = nil,
            search: String? = nil
        ) {
            self.archived = archived
            self.maxAfflictionDate = maxAfflictionDate
            self.minAfflictionDate = minAfflictionDate
            self.orders = orders
            self.search = search
        }
    }
}
