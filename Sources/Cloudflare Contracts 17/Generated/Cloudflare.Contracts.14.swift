public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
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

extension CloudflareContracts17.Accounts.DataSecurity.Posture {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Create
            func get(accountId: String, policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Get
            func replace(
                accountId: String,
                policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Replace
            func delete(
                accountId: String,
                policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Delete
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "data-security/posture/policies"
        HTTP.Query.form(CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "data-security/posture/policies"
        HTTP.Body.json(CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "data-security/posture/policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "data-security/posture/policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "data-security/posture/policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?

        public init(cursor: String? = nil) {
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var actions: Cloudflare.PosturePolicyActionsInput
        public var appliesToAllIntegrations: Bool
        public var displayName: String
        public var enabled: Bool
        public var findingTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var description: String?
        public var integrationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            actions: Cloudflare.PosturePolicyActionsInput,
            appliesToAllIntegrations: Bool,
            displayName: String,
            enabled: Bool,
            findingTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            description: String? = nil,
            integrationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
        ) {
            self.actions = actions
            self.appliesToAllIntegrations = appliesToAllIntegrations
            self.displayName = displayName
            self.enabled = enabled
            self.findingTypeId = findingTypeId
            self.description = description
            self.integrationIds = integrationIds
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var actions: Cloudflare.PosturePolicyActionsInput
        public var appliesToAllIntegrations: Bool
        public var displayName: String
        public var enabled: Bool
        public var description: String?
        public var integrationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            actions: Cloudflare.PosturePolicyActionsInput,
            appliesToAllIntegrations: Bool,
            displayName: String,
            enabled: Bool,
            description: String? = nil,
            integrationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
        ) {
            self.actions = actions
            self.appliesToAllIntegrations = appliesToAllIntegrations
            self.displayName = displayName
            self.enabled = enabled
            self.description = description
            self.integrationIds = integrationIds
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies {
    public enum Reply {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.List.Errors]
        public var messages: [CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.List.Messages]
        public var resultInfo: Cloudflare.PostureResultInfo
        public var success: Bool
        public var result: [Cloudflare.PosturePolicyResponse]?

        public init(
            errors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.List.Errors],
            messages: [CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.List.Messages],
            resultInfo: Cloudflare.PostureResultInfo,
            success: Bool,
            result: [Cloudflare.PosturePolicyResponse]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Create.Errors]
        public var messages: [CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Create.Messages]
        public var success: Bool
        public var result: Cloudflare.PosturePolicyResponse?

        public init(
            errors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Create.Errors],
            messages: [CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Create.Messages],
            success: Bool,
            result: Cloudflare.PosturePolicyResponse? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Get.Errors]
        public var messages: [CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Get.Messages]
        public var success: Bool
        public var result: Cloudflare.PosturePolicyResponse?

        public init(
            errors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Get.Errors],
            messages: [CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Get.Messages],
            success: Bool,
            result: Cloudflare.PosturePolicyResponse? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Replace.Errors]
        public var messages: [CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Replace.Messages]
        public var success: Bool
        public var result: Cloudflare.PosturePolicyResponse?

        public init(
            errors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Replace.Errors],
            messages: [CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Replace.Messages],
            success: Bool,
            result: Cloudflare.PosturePolicyResponse? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Delete.Errors]
        public var messages: [CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Delete.Messages]
        public var success: Bool
        public var result: Cloudflare.PostureDeletePolicyResponse?

        public init(
            errors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Delete.Errors],
            messages: [CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Delete.Messages],
            success: Bool,
            result: Cloudflare.PostureDeletePolicyResponse? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.List {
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

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.List {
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

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Create {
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

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Create {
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

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Get {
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

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Get {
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

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Replace {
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

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Replace {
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

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Delete {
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

extension CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Delete {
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

extension CloudflareContracts17.Accounts.DataSecurity.Posture {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PolicyLogs: PolicyLogs.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts17.Accounts.DataSecurity.Posture.PolicyLogs.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.DataSecurity.Posture.PolicyLogs.Reply.List
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.PolicyLogs: HTTP.Interface {}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.PolicyLogs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "data-security/posture/policy_logs"
        HTTP.Query.form(CloudflareContracts17.Accounts.DataSecurity.Posture.PolicyLogs.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.DataSecurity.Posture.PolicyLogs.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.DataSecurity.Posture.PolicyLogs.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.PolicyLogs {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.PolicyLogs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var integrationId: String?
        public var policyName: String?
        public var page: Int64?
        public var perPage: Int64?

        public init(
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            integrationId: String? = nil,
            policyName: String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil
        ) {
            self.since = since
            self.until = until
            self.integrationId = integrationId
            self.policyName = policyName
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.PolicyLogs {
    public enum Reply {}
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.PolicyLogs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [CloudflareContracts17.Accounts.DataSecurity.Posture.PolicyLogs.Reply.List.Errors]
        public var messages: [CloudflareContracts17.Accounts.DataSecurity.Posture.PolicyLogs.Reply.List.Messages]
        public var resultInfo: Cloudflare.PostureResultInfo
        public var success: Bool
        public var result: [Cloudflare.PosturePolicyLogResponse]?

        public init(
            errors: [CloudflareContracts17.Accounts.DataSecurity.Posture.PolicyLogs.Reply.List.Errors],
            messages: [CloudflareContracts17.Accounts.DataSecurity.Posture.PolicyLogs.Reply.List.Messages],
            resultInfo: Cloudflare.PostureResultInfo,
            success: Bool,
            result: [Cloudflare.PosturePolicyLogResponse]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.DataSecurity.Posture.PolicyLogs.Reply.List {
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

extension CloudflareContracts17.Accounts.DataSecurity.Posture.PolicyLogs.Reply.List {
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
