public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON

extension CloudflareContracts28.Accounts.Tags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts28.Accounts.Tags.Keys.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.ResourceTaggingTagKeysResponseCollection
        }
    }
}

extension CloudflareContracts28.Accounts.Tags.Keys: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Tags.Keys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "tags/keys"
        HTTP.Query.form(CloudflareContracts28.Accounts.Tags.Keys.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceTaggingTagKeysResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceTaggingTagKeysResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Tags.Keys {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Tags.Keys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?

        public init(cursor: String? = nil) {
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts28.Accounts.Tags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts28.Accounts.Tags.Resources.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceTaggingTaggedResourceResponseCollection
        }
    }
}

extension CloudflareContracts28.Accounts.Tags.Resources: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Tags.Resources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "tags/resources"
        HTTP.Query.form(CloudflareContracts28.Accounts.Tags.Resources.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceTaggingTaggedResourceResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceTaggingTaggedResourceResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Tags.Resources {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Tags.Resources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var includeNavigation: Bool?
        public var type: [CloudflareContracts28.Accounts.Tags.Resources.Request.ListQuery.TypeValue]?
        public var name: String?
        public var id: [String]?
        public var caseInsensitive: Bool?
        public var tag: [String]?
        public var cursor: String?

        public init(
            includeNavigation: Bool? = nil,
            type: [CloudflareContracts28.Accounts.Tags.Resources.Request.ListQuery.TypeValue]? = nil,
            name: String? = nil,
            id: [String]? = nil,
            caseInsensitive: Bool? = nil,
            tag: [String]? = nil,
            cursor: String? = nil
        ) {
            self.includeNavigation = includeNavigation
            self.type = type
            self.name = name
            self.id = id
            self.caseInsensitive = caseInsensitive
            self.tag = tag
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts28.Accounts.Tags.Resources.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts28.Accounts.Tags.Resources.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessApplication = "access_application"
        case accessApplicationPolicy = "access_application_policy"
        case accessGroup = "access_group"
        case accessServiceToken = "access_service_token"
        case account
        case accountRuleset = "account_ruleset"
        case aiGateway = "ai_gateway"
        case aiSearchInstance = "ai_search_instance"
        case aiSearchNamespace = "ai_search_namespace"
        case alertingPolicy = "alerting_policy"
        case alertingWebhook = "alerting_webhook"
        case apiGatewayOperation = "api_gateway_operation"
        case appLibraryApplication = "app_library_application"
        case cloudflaredTunnel = "cloudflared_tunnel"
        case customCertificate = "custom_certificate"
        case customHostname = "custom_hostname"
        case cwsDeployment = "cws_deployment"
        case cwsPolicy = "cws_policy"
        case cwsPolicySet = "cws_policy_set"
        case cwsWorkload = "cws_workload"
        case d1Database = "d1_database"
        case device
        case dnsRecord = "dns_record"
        case durableObjectNamespace = "durable_object_namespace"
        case gatewayList = "gateway_list"
        case gatewayRule = "gateway_rule"
        case healthcheck
        case image
        case infrastructureTarget = "infrastructure_target"
        case kvNamespace = "kv_namespace"
        case loadBalancer = "load_balancer"
        case loadBalancerMonitor = "load_balancer_monitor"
        case loadBalancerPool = "load_balancer_pool"
        case managedClientCertificate = "managed_client_certificate"
        case namespaceWorker = "namespace_worker"
        case pagesProject = "pages_project"
        case queue
        case r2Bucket = "r2_bucket"
        case resourceShare = "resource_share"
        case streamLiveInput = "stream_live_input"
        case streamVideo = "stream_video"
        case vectorizeIndex = "vectorize_index"
        case worker
        case workerRoute = "worker_route"
        case workerVersion = "worker_version"
        case zone
        case zoneRuleset = "zone_ruleset"
    }
}

extension CloudflareContracts28.Accounts.Tags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Suggestions: Suggestions.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts28.Accounts.Tags.Suggestions.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceTaggingTagSuggestionsResponseCollection
        }
    }
}

extension CloudflareContracts28.Accounts.Tags.Suggestions: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Tags.Suggestions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "tags/suggestions"
        HTTP.Query.form(CloudflareContracts28.Accounts.Tags.Suggestions.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceTaggingTagSuggestionsResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceTaggingTagSuggestionsResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Tags.Suggestions {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Tags.Suggestions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var kind: CloudflareContracts28.Accounts.Tags.Suggestions.Request.ListQuery.Kind
        public var q: String
        public var key: String?
        public var perPage: Int64?
        public var cursor: String?

        public init(kind: CloudflareContracts28.Accounts.Tags.Suggestions.Request.ListQuery.Kind, q: String, key: String? = nil, perPage: Int64? = nil, cursor: String? = nil) {
            self.kind = kind
            self.q = q
            self.key = key
            self.perPage = perPage
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts28.Accounts.Tags.Suggestions.Request.ListQuery.Kind {
    public var description: String { rawValue }
}

extension CloudflareContracts28.Accounts.Tags.Suggestions.Request.ListQuery {
    public enum Kind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case key
        case value
    }
}

extension CloudflareContracts28.Accounts.Tags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts28.Accounts.Tags.Summary.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceTaggingTagKeySummaryResponseCollection
        }
    }
}

extension CloudflareContracts28.Accounts.Tags.Summary: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Tags.Summary.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "tags/summary"
        HTTP.Query.form(CloudflareContracts28.Accounts.Tags.Summary.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceTaggingTagKeySummaryResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceTaggingTagKeySummaryResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Tags.Summary {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Tags.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?

        public init(cursor: String? = nil) {
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts28.Accounts.Tags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Values: Values.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                tagKey: String,
                _ query: CloudflareContracts28.Accounts.Tags.Values.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceTaggingTagValuesResponseCollection
        }
    }
}

extension CloudflareContracts28.Accounts.Tags.Values: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Tags.Values.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "tags/values"
        \.tagKey
        HTTP.Query.form(CloudflareContracts28.Accounts.Tags.Values.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceTaggingTagValuesResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceTaggingTagValuesResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Tags.Values {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Tags.Values.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var type: CloudflareContracts28.Accounts.Tags.Values.Request.ListQuery.TypeValue?
        public var cursor: String?

        public init(type: CloudflareContracts28.Accounts.Tags.Values.Request.ListQuery.TypeValue? = nil, cursor: String? = nil) {
            self.type = type
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts28.Accounts.Tags.Values.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts28.Accounts.Tags.Values.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessApplication = "access_application"
        case accessApplicationPolicy = "access_application_policy"
        case accessGroup = "access_group"
        case accessServiceToken = "access_service_token"
        case account
        case accountRuleset = "account_ruleset"
        case aiGateway = "ai_gateway"
        case aiSearchInstance = "ai_search_instance"
        case aiSearchNamespace = "ai_search_namespace"
        case alertingPolicy = "alerting_policy"
        case alertingWebhook = "alerting_webhook"
        case apiGatewayOperation = "api_gateway_operation"
        case appLibraryApplication = "app_library_application"
        case cloudflaredTunnel = "cloudflared_tunnel"
        case customCertificate = "custom_certificate"
        case customHostname = "custom_hostname"
        case cwsDeployment = "cws_deployment"
        case cwsPolicy = "cws_policy"
        case cwsPolicySet = "cws_policy_set"
        case cwsWorkload = "cws_workload"
        case d1Database = "d1_database"
        case device
        case dnsRecord = "dns_record"
        case durableObjectNamespace = "durable_object_namespace"
        case gatewayList = "gateway_list"
        case gatewayRule = "gateway_rule"
        case healthcheck
        case image
        case infrastructureTarget = "infrastructure_target"
        case kvNamespace = "kv_namespace"
        case loadBalancer = "load_balancer"
        case loadBalancerMonitor = "load_balancer_monitor"
        case loadBalancerPool = "load_balancer_pool"
        case managedClientCertificate = "managed_client_certificate"
        case namespaceWorker = "namespace_worker"
        case pagesProject = "pages_project"
        case queue
        case r2Bucket = "r2_bucket"
        case resourceShare = "resource_share"
        case streamLiveInput = "stream_live_input"
        case streamVideo = "stream_video"
        case vectorizeIndex = "vectorize_index"
        case worker
        case workerRoute = "worker_route"
        case workerVersion = "worker_version"
        case zone
        case zoneRuleset = "zone_ruleset"
    }
}
