public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import Coder
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReferenceId: ReferenceId.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, referenceId: String) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.ReferenceId.Reply.Get
        }
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.ReferenceId: HTTP.Interface {}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.ReferenceId.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "zt_risk_scoring/integrations/reference_id"
        \.referenceId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.ReferenceId.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.ReferenceId.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.ReferenceId {
    public enum Reply {}
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.ReferenceId.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.ReferenceId.Reply.Get.Success
        public var result: Cloudflare.DlpRiskScoreIntegration?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpRiskScoreIntegration? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.ReferenceId.Reply.Get.Success,
            result: Cloudflare.DlpRiskScoreIntegration?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.ReferenceId.Reply.Get.Success {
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

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.ReferenceId.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integrations: Integrations.Interface, Sendable {
        public protocol Interface {
            var referenceId: CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.ReferenceId { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Create
            func get(accountId: String, integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Get
            func replace(
                accountId: String,
                integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Replace
            func delete(
                accountId: String,
                integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Delete
        }
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations: HTTP.Interface {}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "zt_risk_scoring/integrations"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "zt_risk_scoring/integrations"
        HTTP.Body.json(CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "zt_risk_scoring/integrations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "zt_risk_scoring/integrations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "zt_risk_scoring/integrations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let integrationType: CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Request.Create.IntegrationType
        public var tenantUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var referenceId: String?

        public init(tenantUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>, referenceId: String? = nil) {
            self.tenantUrl = tenantUrl
            self.referenceId = referenceId
            self.integrationType = .okta
        }

        private init(
            integrationType: CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Request.Create.IntegrationType,
            tenantUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            referenceId: String?
        ) {
            self.integrationType = integrationType
            self.tenantUrl = tenantUrl
            self.referenceId = referenceId
        }
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var tenantUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var referenceId: String?

        public init(active: Bool, tenantUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>, referenceId: String? = nil) {
            self.active = active
            self.tenantUrl = tenantUrl
            self.referenceId = referenceId
        }
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations {
    public enum Reply {}
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.List.Success
        public var result: [Cloudflare.DlpRiskScoreIntegration]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.DlpRiskScoreIntegration]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.List.Success,
            result: [Cloudflare.DlpRiskScoreIntegration]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Create.Success
        public var result: Cloudflare.DlpRiskScoreIntegration?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpRiskScoreIntegration? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Create.Success,
            result: Cloudflare.DlpRiskScoreIntegration?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Get.Success
        public var result: Cloudflare.DlpRiskScoreIntegration?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpRiskScoreIntegration? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Get.Success,
            result: Cloudflare.DlpRiskScoreIntegration?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Replace.Success
        public var result: Cloudflare.DlpRiskScoreIntegration?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpRiskScoreIntegration? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Replace.Success,
            result: Cloudflare.DlpRiskScoreIntegration?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Delete.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Delete.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.List.Success {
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

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Request.Create.IntegrationType {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Request.Create {
    public enum IntegrationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case okta = "Okta"
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Create.Success {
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

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Get.Success {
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

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Replace.Success {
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

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Delete.Success {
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

extension CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
