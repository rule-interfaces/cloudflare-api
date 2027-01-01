public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_14
public import Cloudflare_Types_3
public import Cloudflare_Types_7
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

extension CloudflareContracts19.Accounts.Diagnostics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EndpointHealthchecks: EndpointHealthchecks.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicTransitEndpointHealthCheckResponseCollection
            func create(
                accountId: String,
                _ request: CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicTransitEndpointHealthCheckResponseSingle
            func get(accountId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicTransitEndpointHealthCheckResponseSingle
            func replace(
                accountId: String,
                id: String,
                _ request: CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicTransitEndpointHealthCheckResponseSingle
            func delete(accountId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicTransitApiResponseCommon
        }
    }
}

extension CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "diagnostics/endpoint-healthchecks"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicTransitEndpointHealthCheckResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicTransitEndpointHealthCheckResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "diagnostics/endpoint-healthchecks"
        HTTP.Body.json(CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicTransitEndpointHealthCheckResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicTransitEndpointHealthCheckResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "diagnostics/endpoint-healthchecks"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicTransitEndpointHealthCheckResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicTransitEndpointHealthCheckResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "diagnostics/endpoint-healthchecks"
        \.id
        HTTP.Body.json(CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicTransitEndpointHealthCheckResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicTransitEndpointHealthCheckResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "diagnostics/endpoint-healthchecks"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicTransitApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicTransitApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let checkType: CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Request.Create.CheckType
        public var endpoint: String
        public var name: String?

        public init(endpoint: String, name: String? = nil) {
            self.endpoint = endpoint
            self.name = name
            self.checkType = .icmp
        }

        private init(checkType: CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Request.Create.CheckType, endpoint: String, name: String?) {
            self.checkType = checkType
            self.endpoint = endpoint
            self.name = name
        }
    }
}

extension CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public let checkType: CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Request.Replace.CheckType
        public var endpoint: String
        public var name: String?

        public init(endpoint: String, name: String? = nil) {
            self.endpoint = endpoint
            self.name = name
            self.checkType = .icmp
        }

        private init(checkType: CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Request.Replace.CheckType, endpoint: String, name: String?) {
            self.checkType = checkType
            self.endpoint = endpoint
            self.name = name
        }
    }
}

extension CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Request.Create.CheckType {
    public var description: String { rawValue }
}

extension CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Request.Create {
    public enum CheckType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case icmp
    }
}

extension CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Request.Replace.CheckType {
    public var description: String { rawValue }
}

extension CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Request.Replace {
    public enum CheckType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case icmp
    }
}

extension CloudflareContracts19.Accounts.Diagnostics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Traceroute: Traceroute.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts19.Accounts.Diagnostics.Traceroute.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicTransitTracerouteResponseCollection
        }
    }
}

extension CloudflareContracts19.Accounts.Diagnostics.Traceroute: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Diagnostics.Traceroute.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "diagnostics/traceroute"
        HTTP.Body.json(CloudflareContracts19.Accounts.Diagnostics.Traceroute.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicTransitTracerouteResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicTransitTracerouteResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Diagnostics.Traceroute {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.Diagnostics.Traceroute.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var targets: [String]
        public var colos: [String]?
        public var options: Cloudflare.MagicTransitOptions?

        public init(targets: [String], colos: [String]? = nil, options: Cloudflare.MagicTransitOptions? = nil) {
            self.targets = targets
            self.colos = colos
            self.options = options
        }
    }
}

extension CloudflareContracts19.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Diagnostics: Diagnostics.Interface, Sendable {
        public protocol Interface {
            var endpointHealthchecks: CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks { get }
            var traceroute: CloudflareContracts19.Accounts.Diagnostics.Traceroute { get }
        }
    }
}

extension CloudflareContracts19.Accounts.Diagnostics: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Dls.RegionalServices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PrefixBindings: PrefixBindings.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.DlsPrefixBindingPaginatedListResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.DlsPrefixBindingResponse
            func get(accountId: String, bindingId: String) async throws(Cloudflare.Failure) -> Cloudflare.DlsPrefixBindingResponse
            func update(
                accountId: String,
                bindingId: String,
                _ request: CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.DlsPrefixBindingResponse
            func delete(accountId: String, bindingId: String) async throws(Cloudflare.Failure) -> Cloudflare.DlsGoodResponse
        }
    }
}

extension CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dls/regional_services/prefix_bindings"
        HTTP.Query.form(CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DlsPrefixBindingPaginatedListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DlsPrefixBindingPaginatedListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "dls/regional_services/prefix_bindings"
        HTTP.Body.json(CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DlsPrefixBindingResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DlsPrefixBindingResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dls/regional_services/prefix_bindings"
        \.bindingId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DlsPrefixBindingResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DlsPrefixBindingResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "dls/regional_services/prefix_bindings"
        \.bindingId
        HTTP.Body.json(CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DlsPrefixBindingResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DlsPrefixBindingResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "dls/regional_services/prefix_bindings"
        \.bindingId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DlsGoodResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DlsGoodResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Request {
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

extension CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cidr: String
        public var prefixId: String
        public var regionKey: String

        public init(cidr: String, prefixId: String, regionKey: String) {
            self.cidr = cidr
            self.prefixId = prefixId
            self.regionKey = regionKey
        }
    }
}

extension CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var regionKey: String

        public init(regionKey: String) {
            self.regionKey = regionKey
        }
    }
}
