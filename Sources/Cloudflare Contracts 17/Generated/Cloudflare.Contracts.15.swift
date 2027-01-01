public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_4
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
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Export.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostureExportJobResponse
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Export: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Export.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "data-security/posture/remediations/jobs/export"
        HTTP.Body.json(CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Export.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureExportJobResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureExportJobResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Export {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Export.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var integrationId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var maxUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var minUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var orders: [Cloudflare.PostureRemediationJobsExportOrderFilterRequest]?
        public var search: String?
        public var status: [CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Export.Request.Create.Status]?

        public init(
            integrationId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            maxUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            minUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            orders: [Cloudflare.PostureRemediationJobsExportOrderFilterRequest]? = nil,
            search: String? = nil,
            status: [CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Export.Request.Create.Status]? = nil
        ) {
            self.integrationId = integrationId
            self.maxUpdatedAt = maxUpdatedAt
            self.minUpdatedAt = minUpdatedAt
            self.orders = orders
            self.search = search
            self.status = status
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Export.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "processing": .processing
            case "completed": .completed
            case "failed": .failed
            case "validating": .validating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .processing: "processing"
        case .completed: "completed"
        case .failed: "failed"
        case .validating: "validating"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Export.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case processing
        case completed
        case failed
        case validating
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            var export: CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Export { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.PosturePaginatedRemediationJobList
            func create(
                accountId: String,
                _ request: CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostureCreateRemediationJobResponse
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "data-security/posture/remediations/jobs"
        HTTP.Query.form(CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PosturePaginatedRemediationJobList.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PosturePaginatedRemediationJobList.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "data-security/posture/remediations/jobs"
        HTTP.Body.json(CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureCreateRemediationJobResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureCreateRemediationJobResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var page: Int64?
        public var perPage: Int64?
        public var search: String?
        public var minUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var maxUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.ListQuery.Status?
        public var triggeredByActor: Cloudflare.Joined<CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.ListQuery.TriggeredByActor>?
        public var integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var order: CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.ListQuery.Order?
        public var direction: CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.ListQuery.Direction?

        public init(
            cursor: String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            search: String? = nil,
            minUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            maxUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.ListQuery.Status? = nil,
            triggeredByActor: Cloudflare.Joined<CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.ListQuery.TriggeredByActor>? = nil,
            integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            order: CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.ListQuery.Direction? = nil
        ) {
            self.cursor = cursor
            self.page = page
            self.perPage = perPage
            self.search = search
            self.minUpdatedAt = minUpdatedAt
            self.maxUpdatedAt = maxUpdatedAt
            self.status = status
            self.triggeredByActor = triggeredByActor
            self.integrationId = integrationId
            self.order = order
            self.direction = direction
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var findingInstanceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var remediationTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(findingInstanceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], remediationTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.findingInstanceIds = findingInstanceIds
            self.remediationTypeId = remediationTypeId
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.ListQuery.TriggeredByActor {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case processing
        case completed
        case failed
        case validating
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.ListQuery {
    public enum TriggeredByActor: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case user
        case accountToken = "account_token"
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case afflictionDate = "affliction_date"
        case integrationName = "integration_name"
        case status
        case lastUpdatedAt = "last_updated_at"
        case assetName = "asset_name"
        case findingTypeName = "finding_type_name"
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Remediations: Remediations.Interface, Sendable {
        public protocol Interface {
            var jobs: CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs { get }
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evaluate: Evaluate.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Reply.Create
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "data-security/posture/webhooks/evaluate"
        HTTP.Body.json(CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var authenticationType: CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Request.Create.AuthenticationType
        public var destinationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var headers: [Cloudflare.PostureWebhookHeaderInput]?
        public var signingSecret: String?

        public init(
            authenticationType: CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Request.Create.AuthenticationType,
            destinationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            headers: [Cloudflare.PostureWebhookHeaderInput]? = nil,
            signingSecret: String? = nil
        ) {
            self.authenticationType = authenticationType
            self.destinationUrl = destinationUrl
            self.headers = headers
            self.signingSecret = signingSecret
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate {
    public enum Reply {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Reply.Create.Errors]
        public var messages: [CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Reply.Create.Messages]
        public var success: Bool
        public var result: Cloudflare.PostureEvaluateNewWebhookResponse?

        public init(
            errors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Reply.Create.Errors],
            messages: [CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Reply.Create.Messages],
            success: Bool,
            result: Cloudflare.PostureEvaluateNewWebhookResponse? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Request.Create.AuthenticationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Basic Auth": .basicAuth
            case "None": .none
            case "Bearer Auth": .bearerAuth
            case "Static Headers": .staticHeaders
            case "HMAC-Signing": .hmacSigning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basicAuth: "Basic Auth"
        case .none: "None"
        case .bearerAuth: "Bearer Auth"
        case .staticHeaders: "Static Headers"
        case .hmacSigning: "HMAC-Signing"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Request.Create {
    public enum AuthenticationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicAuth
        case none
        case bearerAuth
        case staticHeaders
        case hmacSigning
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "authenticationType": authenticationType as Any,
                "destinationUrl": destinationUrl as Any,
                "headers": headers as Any,
                "signingSecret": signingSecret.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Jobs.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostureCreateWebhookJobsResponse
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Jobs: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Jobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "data-security/posture/webhooks/jobs"
        HTTP.Body.json(CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Jobs.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostureCreateWebhookJobsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostureCreateWebhookJobsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Jobs {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Jobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var findingInstanceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var webhookIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(findingInstanceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], webhookIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.findingInstanceIds = findingInstanceIds
            self.webhookIds = webhookIds
        }
    }
}
