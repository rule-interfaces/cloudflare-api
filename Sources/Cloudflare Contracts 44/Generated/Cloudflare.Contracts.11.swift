public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_9
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts44.Access.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ca: Ca.Interface, Sendable {
        public protocol Interface {
            func list(
                accountOrZone: String,
                accountOrZoneId: String,
                _ query: CloudflareContracts44.Access.Apps.Ca.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection5
            func get(accountOrZone: String, accountOrZoneId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse6
            func create(accountOrZone: String, accountOrZoneId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse6
            func delete(accountOrZone: String, accountOrZoneId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse2
        }
    }
}

extension CloudflareContracts44.Access.Apps.Ca: HTTP.Interface {}

extension CloudflareContracts44.Access.Apps.Ca.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/access/apps/ca", "client/v4/accounts/{}/access/apps/{}", "client/v4/zones/{}/access/apps/ca", "client/v4/zones/{}/access/apps/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/apps/ca"
        HTTP.Query.form(CloudflareContracts44.Access.Apps.Ca.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection5.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection5.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Apps.Ca.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/access/apps/{}/ca", "client/v4/zones/{}/access/apps/{}/ca")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/apps"
        \.appId
        "ca"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse6.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse6.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Apps.Ca.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/access/apps/{}/ca", "client/v4/zones/{}/access/apps/{}/ca")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/apps"
        \.appId
        "ca"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse6.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse6.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Apps.Ca.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/accounts/{}/access/apps/{}/ca", "client/v4/zones/{}/access/apps/{}/ca")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/apps"
        \.appId
        "ca"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessIdResponse2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessIdResponse2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Apps.Ca {
    public enum Request {}
}

extension CloudflareContracts44.Access.Apps.Ca.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts44.Access.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            func list(
                accountOrZone: String,
                accountOrZoneId: String,
                appId: String,
                _ query: CloudflareContracts44.Access.Apps.Policies.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection8
            func create(
                accountOrZone: String,
                accountOrZoneId: String,
                appId: String,
                _ request: Cloudflare.AccessAppPolicyWriteRequest
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse10
            func get(accountOrZone: String, accountOrZoneId: String, appId: String, policyId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse10
            func replace(
                accountOrZone: String,
                accountOrZoneId: String,
                appId: String,
                policyId: String,
                _ request: Cloudflare.AccessAppPolicyWriteRequest
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse10
            func delete(accountOrZone: String, accountOrZoneId: String, appId: String, policyId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse
        }
    }
}

extension CloudflareContracts44.Access.Apps.Policies: HTTP.Interface {}

extension CloudflareContracts44.Access.Apps.Policies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/access/apps/{}/policies", "client/v4/zones/{}/access/apps/{}/policies")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/apps"
        \.appId
        "policies"
        HTTP.Query.form(CloudflareContracts44.Access.Apps.Policies.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection8.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection8.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Apps.Policies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/access/apps/{}/policies", "client/v4/zones/{}/access/apps/{}/policies")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/apps"
        \.appId
        "policies"
        HTTP.Body.json(Cloudflare.AccessAppPolicyWriteRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse10.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse10.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Apps.Policies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/access/apps/{}/policies/{}", "client/v4/zones/{}/access/apps/{}/policies/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/apps"
        \.appId
        "policies"
        \.policyId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse10.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse10.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Apps.Policies.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/accounts/{}/access/apps/{}/policies/{}", "client/v4/zones/{}/access/apps/{}/policies/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/apps"
        \.appId
        "policies"
        \.policyId
        HTTP.Body.json(Cloudflare.AccessAppPolicyWriteRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse10.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse10.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Apps.Policies.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/accounts/{}/access/apps/{}/policies/{}", "client/v4/zones/{}/access/apps/{}/policies/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/apps"
        \.appId
        "policies"
        \.policyId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Apps.Policies {
    public enum Request {}
}

extension CloudflareContracts44.Access.Apps.Policies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts44.Access.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func replace(
                accountOrZone: String,
                accountOrZoneId: String,
                appId: String,
                _ request: CloudflareContracts44.Access.Apps.Settings.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponseUpdate
            func update(
                accountOrZone: String,
                accountOrZoneId: String,
                appId: String,
                _ request: CloudflareContracts44.Access.Apps.Settings.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponseUpdate
        }
    }
}

extension CloudflareContracts44.Access.Apps.Settings: HTTP.Interface {}

extension CloudflareContracts44.Access.Apps.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/accounts/{}/access/apps/{}/settings", "client/v4/zones/{}/access/apps/{}/settings")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/apps"
        \.appId
        "settings"
        HTTP.Body.json(CloudflareContracts44.Access.Apps.Settings.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponseUpdate.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponseUpdate.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Apps.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        HTTP.Segments.Except("client/v4/accounts/{}/access/apps/{}/settings", "client/v4/zones/{}/access/apps/{}/settings")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/apps"
        \.appId
        "settings"
        HTTP.Body.json(CloudflareContracts44.Access.Apps.Settings.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponseUpdate.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponseUpdate.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Apps.Settings {
    public enum Request {}
}

extension CloudflareContracts44.Access.Apps.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var allowIframe: Bool?
        public var skipInterstitial: Bool?

        public init(allowIframe: Bool? = nil, skipInterstitial: Bool? = nil) {
            self.allowIframe = allowIframe
            self.skipInterstitial = skipInterstitial
        }
    }
}

extension CloudflareContracts44.Access.Apps.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var allowIframe: Bool?
        public var skipInterstitial: Bool?

        public init(allowIframe: Bool? = nil, skipInterstitial: Bool? = nil) {
            self.allowIframe = allowIframe
            self.skipInterstitial = skipInterstitial
        }
    }
}
