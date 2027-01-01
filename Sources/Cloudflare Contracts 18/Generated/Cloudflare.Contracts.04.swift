public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts18.Accounts.Devices.Policy {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FallbackDomains: FallbackDomains.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request.ListAccountIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesFallbackDomainResponseCollection
            func replace(
                accountId: String,
                _ request: [CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request.ReplaceAccountIdRequestBody]
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesFallbackDomainResponseCollection
            func delete(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request.DeleteAccountIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesFallbackDomainResponseCollection
            func list(
                accountId: String,
                policyId: String,
                _ query: CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request.ListAccountIdPolicyIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesFallbackDomainResponseCollection
            func replace(
                accountId: String,
                policyId: String,
                _ request: [CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request.ReplaceAccountIdPolicyIdBody]
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesFallbackDomainResponseCollection
            func delete(
                accountId: String,
                policyId: String,
                _ query: CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request.DeleteAccountIdPolicyIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesFallbackDomainResponseCollection
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.ListAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/policy/fallback_domains"
        HTTP.Query.form(CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request.ListAccountIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesFallbackDomainResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesFallbackDomainResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.ReplaceAccountIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "devices/policy/fallback_domains"
        HTTP.Body.json([CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request.ReplaceAccountIdRequestBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesFallbackDomainResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesFallbackDomainResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.DeleteAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "devices/policy/fallback_domains"
        HTTP.Query.form(CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request.DeleteAccountIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesFallbackDomainResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesFallbackDomainResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.ListAccountIdPolicyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/policy"
        \.policyId
        "fallback_domains"
        HTTP.Query.form(CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request.ListAccountIdPolicyIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesFallbackDomainResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesFallbackDomainResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.ReplaceAccountIdPolicyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "devices/policy"
        \.policyId
        "fallback_domains"
        HTTP.Body.json([CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request.ReplaceAccountIdPolicyIdBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesFallbackDomainResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesFallbackDomainResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.DeleteAccountIdPolicyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "devices/policy"
        \.policyId
        "fallback_domains"
        HTTP.Query.form(CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request.DeleteAccountIdPolicyIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesFallbackDomainResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesFallbackDomainResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceAccountIdRequestBody: Hashable, Sendable, JSON.Coded {
        public var suffix: String
        public var description: String?
        public var dnsServer: [String]?

        public init(suffix: String, description: String? = nil, dnsServer: [String]? = nil) {
            self.suffix = suffix
            self.description = description
            self.dnsServer = dnsServer
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var resetDefaults: Bool?

        public init(resetDefaults: Bool? = nil) {
            self.resetDefaults = resetDefaults
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListAccountIdPolicyIdQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceAccountIdPolicyIdBody: Hashable, Sendable, JSON.Coded {
        public var suffix: String
        public var description: String?
        public var dnsServer: [String]?

        public init(suffix: String, description: String? = nil, dnsServer: [String]? = nil) {
            self.suffix = suffix
            self.description = description
            self.dnsServer = dnsServer
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteAccountIdPolicyIdQuery: Hashable, Sendable, Form.Coded {
        public var resetDefaults: Bool?

        public init(resetDefaults: Bool? = nil) {
            self.resetDefaults = resetDefaults
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Include: Include.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Devices.Policy.Include.Request.ListAccountIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSplitTunnelIncludeResponseCollection
            func replace(
                accountId: String,
                _ request: [Cloudflare.TeamsDevicesSplitTunnelIncludeRequest]
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSplitTunnelIncludeResponseCollection
            func list(
                accountId: String,
                policyId: String,
                _ query: CloudflareContracts18.Accounts.Devices.Policy.Include.Request.ListAccountIdPolicyIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSplitTunnelIncludeResponseCollection
            func replace(
                accountId: String,
                policyId: String,
                _ request: [Cloudflare.TeamsDevicesSplitTunnelIncludeRequest]
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSplitTunnelIncludeResponseCollection
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Include: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.Policy.Include.ListAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/policy/include"
        HTTP.Query.form(CloudflareContracts18.Accounts.Devices.Policy.Include.Request.ListAccountIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesSplitTunnelIncludeResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesSplitTunnelIncludeResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Include.ReplaceAccountIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "devices/policy/include"
        HTTP.Body.json([Cloudflare.TeamsDevicesSplitTunnelIncludeRequest].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesSplitTunnelIncludeResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesSplitTunnelIncludeResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Include.ListAccountIdPolicyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/policy"
        \.policyId
        "include"
        HTTP.Query.form(CloudflareContracts18.Accounts.Devices.Policy.Include.Request.ListAccountIdPolicyIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesSplitTunnelIncludeResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesSplitTunnelIncludeResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Include.ReplaceAccountIdPolicyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "devices/policy"
        \.policyId
        "include"
        HTTP.Body.json([Cloudflare.TeamsDevicesSplitTunnelIncludeRequest].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesSplitTunnelIncludeResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesSplitTunnelIncludeResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Include {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Devices.Policy.Include.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Include.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListAccountIdPolicyIdQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}
