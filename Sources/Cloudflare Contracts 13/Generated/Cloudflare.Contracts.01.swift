public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_9
public import Coder
public import Email
import Email_Form
import Email_JSON
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts13.Accounts.Alerting.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AvailableAlerts: AvailableAlerts.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AaaAlertsResponseCollection
        }
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.AvailableAlerts: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Alerting.V3.AvailableAlerts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "alerting/v3/available_alerts"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaAlertsResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaAlertsResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Destinations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Eligible: Eligible.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AaaSchemasResponseCollection
        }
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Destinations.Eligible: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Alerting.V3.Destinations.Eligible.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "alerting/v3/destinations/eligible"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaSchemasResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaSchemasResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Destinations.Pagerduty {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connect: Connect.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AaaSensitiveIdResponse
            func get(accountId: String, tokenId: String) async throws(Cloudflare.Failure) -> Cloudflare.AaaIdResponse
        }
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Destinations.Pagerduty.Connect: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Alerting.V3.Destinations.Pagerduty.Connect.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "alerting/v3/destinations/pagerduty/connect"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaSensitiveIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaSensitiveIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Destinations.Pagerduty.Connect.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "alerting/v3/destinations/pagerduty/connect"
        \.tokenId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Destinations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pagerduty: Pagerduty.Interface, Sendable {
        public protocol Interface {
            var connect: CloudflareContracts13.Accounts.Alerting.V3.Destinations.Pagerduty.Connect { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AaaComponentsSchemasResponseCollection
            func delete(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AaaApiResponseCommon2
        }
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Destinations.Pagerduty: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Alerting.V3.Destinations.Pagerduty.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "alerting/v3/destinations/pagerduty"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaComponentsSchemasResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaComponentsSchemasResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Destinations.Pagerduty.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "alerting/v3/destinations/pagerduty"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaApiResponseCommon2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaApiResponseCommon2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Destinations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AaaWebhooksComponentsSchemasResponseCollection
            func create(accountId: String, _ request: CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AaaIdResponse
            func get(accountId: String, webhookId: String) async throws(Cloudflare.Failure) -> Cloudflare.AaaSchemasSingleResponse
            func replace(
                accountId: String,
                webhookId: String,
                _ request: CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AaaIdResponse
            func delete(accountId: String, webhookId: String) async throws(Cloudflare.Failure) -> Cloudflare.AaaApiResponseCommon2
        }
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "alerting/v3/destinations/webhooks"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaWebhooksComponentsSchemasResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaWebhooksComponentsSchemasResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "alerting/v3/destinations/webhooks"
        HTTP.Body.json(CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "alerting/v3/destinations/webhooks"
        \.webhookId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaSchemasSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaSchemasSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "alerting/v3/destinations/webhooks"
        \.webhookId
        HTTP.Body.json(CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "alerting/v3/destinations/webhooks"
        \.webhookId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaApiResponseCommon2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaApiResponseCommon2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var url: String
        public var headers: [Cloudflare.AaaWebhookHeaderCreateRequest]?
        public var secret: String?

        public init(name: String, url: String, headers: [Cloudflare.AaaWebhookHeaderCreateRequest]? = nil, secret: String? = nil) {
            self.name = name
            self.url = url
            self.headers = headers
            self.secret = secret
        }
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var headers: [Cloudflare.AaaWebhookHeaderUpdateRequest]?

        public init(name: String, headers: [Cloudflare.AaaWebhookHeaderUpdateRequest]? = nil) {
            self.name = name
            self.headers = headers
        }
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "name": name as Any,
                "url": url as Any,
                "headers": headers as Any,
                "secret": secret.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Destinations: Destinations.Interface, Sendable {
        public protocol Interface {
            var eligible: CloudflareContracts13.Accounts.Alerting.V3.Destinations.Eligible { get }
            var pagerduty: CloudflareContracts13.Accounts.Alerting.V3.Destinations.Pagerduty { get }
            var webhooks: CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks { get }
        }
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Destinations: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Alerting.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts13.Accounts.Alerting.V3.History.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AaaHistoryComponentsSchemasResponseCollection
        }
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.History: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Alerting.V3.History.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "alerting/v3/history"
        HTTP.Query.form(CloudflareContracts13.Accounts.Alerting.V3.History.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaHistoryComponentsSchemasResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaHistoryComponentsSchemasResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.History {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Alerting.V3.History.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var page: Int64?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(perPage: Int64? = nil, before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, page: Int64? = nil, since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.perPage = perPage
            self.before = before
            self.page = page
            self.since = since
        }
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unsubscribe: Unsubscribe.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                policyId: String,
                _ query: CloudflareContracts13.Accounts.Alerting.V3.Policies.Email.Unsubscribe.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AaaUnsubscribeEmailSingleResponse
            func create(
                accountId: String,
                policyId: String,
                _ query: CloudflareContracts13.Accounts.Alerting.V3.Policies.Email.Unsubscribe.Request.CreateQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AaaUnsubscribeEmailPostSingleResponse
        }
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies.Email.Unsubscribe: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies.Email.Unsubscribe.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "alerting/v3/policies"
        \.policyId
        "email/unsubscribe"
        HTTP.Query.form(CloudflareContracts13.Accounts.Alerting.V3.Policies.Email.Unsubscribe.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaUnsubscribeEmailSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaUnsubscribeEmailSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies.Email.Unsubscribe.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "alerting/v3/policies"
        \.policyId
        "email/unsubscribe"
        HTTP.Query.form(CloudflareContracts13.Accounts.Alerting.V3.Policies.Email.Unsubscribe.Request.CreateQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaUnsubscribeEmailPostSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaUnsubscribeEmailPostSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies.Email.Unsubscribe {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies.Email.Unsubscribe.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var token: String

        public init(email: Coder::Coder.Text<Email::Email.Address>, token: String) {
            self.email = email
            self.token = token
        }
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies.Email.Unsubscribe.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var token: String

        public init(email: Coder::Coder.Text<Email::Email.Address>, token: String) {
            self.email = email
            self.token = token
        }
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies.Email.Unsubscribe.Request.GetQuery: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "email": email as Any,
                "token": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies.Email.Unsubscribe.Request.CreateQuery: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "email": email as Any,
                "token": "hidden",
            ],
            displayStyle: .struct
        )
    }
}
