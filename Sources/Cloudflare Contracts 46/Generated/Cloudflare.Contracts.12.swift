public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Cloudflare_Types_8
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
import JSON

extension CloudflareContracts46 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func get(
                accountOrZone: String,
                accountOrZoneId: String,
                _ query: CloudflareContracts46.Tags.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts46.Tags.Reply.GetHeaders, Cloudflare.ResourceTaggingTaggedResourceResponseSingle>
            func replace(
                accountOrZone: String,
                accountOrZoneId: String,
                _ headers: CloudflareContracts46.Tags.Request.ReplaceHeaders,
                _ request: Cloudflare.ResourceTaggingSetTagsRequestAccountLevel
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts46.Tags.Reply.ReplaceHeaders, Cloudflare.ResourceTaggingTaggedResourceResponseSingle>
            func delete(
                accountOrZone: String,
                accountOrZoneId: String,
                _ query: CloudflareContracts46.Tags.Request.DeleteQuery,
                _ headers: CloudflareContracts46.Tags.Request.DeleteHeaders
            ) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts46.Tags: HTTP.Interface {}

extension CloudflareContracts46.Tags.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/tags",
            "client/v4/billing/rate_plans/{}",
            "client/v4/radar/annotations/{}",
            "client/v4/radar/bots/{}",
            "client/v4/radar/cves/{}",
            "client/v4/radar/datasets/{}",
            "client/v4/radar/geolocations/{}",
            "client/v4/radar/origins/{}",
            "client/v4/radar/tlds/{}",
            "client/v4/radar/traffic_anomalies/{}",
            "client/v4/user/invites/{}",
            "client/v4/user/memberships/{}",
            "client/v4/user/organizations/{}",
            "client/v4/user/subscriptions/{}",
            "client/v4/user/tokens/{}",
            "client/v4/zones/{}/tags"
        )
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "tags"
        HTTP.Query.form(CloudflareContracts46.Tags.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts46.Tags.Reply.GetHeaders>, HTTP.Reply.JSON<Cloudflare.ResourceTaggingTaggedResourceResponseSingle.Codec>>,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts46.Tags.Reply.GetHeaders.self), HTTP.Reply.JSON(Cloudflare.ResourceTaggingTaggedResourceResponseSingle.coder)),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts46.Tags.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/accounts/{}/tags", "client/v4/user/subscriptions/{}", "client/v4/user/tokens/{}", "client/v4/zones/{}/tags")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "tags"
        HTTP.Header.record(CloudflareContracts46.Tags.Request.ReplaceHeaders.self)
        HTTP.Body.json(Cloudflare.ResourceTaggingSetTagsRequestAccountLevel.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts46.Tags.Reply.ReplaceHeaders>, HTTP.Reply.JSON<Cloudflare.ResourceTaggingTaggedResourceResponseSingle.Codec>>,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts46.Tags.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(Cloudflare.ResourceTaggingTaggedResourceResponseSingle.coder)),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts46.Tags.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/accounts/{}/tags", "client/v4/user/organizations/{}", "client/v4/user/subscriptions/{}", "client/v4/user/tokens/{}", "client/v4/zones/{}/tags")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "tags"
        HTTP.Query.form(CloudflareContracts46.Tags.Request.DeleteQuery.self)
        HTTP.Header.record(CloudflareContracts46.Tags.Request.DeleteHeaders.self)
    }
}

extension CloudflareContracts46.Tags {
    public enum Request {}
}

extension CloudflareContracts46.Tags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var resourceId: String
        public var resourceType: CloudflareContracts46.Tags.Request.GetQuery.ResourceType
        public var workerId: String?

        public init(resourceId: String, resourceType: CloudflareContracts46.Tags.Request.GetQuery.ResourceType, workerId: String? = nil) {
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.workerId = workerId
        }
    }
}

extension CloudflareContracts46.Tags.Request {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension CloudflareContracts46.Tags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var resourceId: String
        public var resourceType: CloudflareContracts46.Tags.Request.DeleteQuery.ResourceType
        public var workerId: String?

        public init(resourceId: String, resourceType: CloudflareContracts46.Tags.Request.DeleteQuery.ResourceType, workerId: String? = nil) {
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.workerId = workerId
        }
    }
}

extension CloudflareContracts46.Tags.Request {
    public struct DeleteHeaders: Hashable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension CloudflareContracts46.Tags {
    public enum Reply {}
}

extension CloudflareContracts46.Tags.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts46.Tags.Reply {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts46.Tags.Request.GetQuery.ResourceType {
    public var description: String { rawValue }
}

extension CloudflareContracts46.Tags.Request.GetQuery {
    public enum ResourceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessApplication = "access_application"
        case accessGroup = "access_group"
        case accessServiceToken = "access_service_token"
        case account
        case accountRuleset = "account_ruleset"
        case aiGateway = "ai_gateway"
        case aiSearchInstance = "ai_search_instance"
        case aiSearchNamespace = "ai_search_namespace"
        case alertingPolicy = "alerting_policy"
        case alertingWebhook = "alerting_webhook"
        case appLibraryApplication = "app_library_application"
        case cloudflaredTunnel = "cloudflared_tunnel"
        case cwsDeployment = "cws_deployment"
        case cwsPolicy = "cws_policy"
        case cwsPolicySet = "cws_policy_set"
        case cwsWorkload = "cws_workload"
        case d1Database = "d1_database"
        case device
        case durableObjectNamespace = "durable_object_namespace"
        case gatewayList = "gateway_list"
        case gatewayRule = "gateway_rule"
        case image
        case infrastructureTarget = "infrastructure_target"
        case kvNamespace = "kv_namespace"
        case loadBalancerMonitor = "load_balancer_monitor"
        case loadBalancerPool = "load_balancer_pool"
        case namespaceWorker = "namespace_worker"
        case pagesProject = "pages_project"
        case queue
        case r2Bucket = "r2_bucket"
        case resourceShare = "resource_share"
        case streamLiveInput = "stream_live_input"
        case streamVideo = "stream_video"
        case vectorizeIndex = "vectorize_index"
        case worker
        case workerVersion = "worker_version"
    }
}

extension CloudflareContracts46.Tags.Reply.GetHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts46.Tags.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts46.Tags.Request.ReplaceHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts46.Tags.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension CloudflareContracts46.Tags.Reply.ReplaceHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts46.Tags.Reply.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts46.Tags.Request.DeleteQuery.ResourceType {
    public var description: String { rawValue }
}

extension CloudflareContracts46.Tags.Request.DeleteQuery {
    public enum ResourceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessApplication = "access_application"
        case accessGroup = "access_group"
        case accessServiceToken = "access_service_token"
        case account
        case accountRuleset = "account_ruleset"
        case aiGateway = "ai_gateway"
        case aiSearchInstance = "ai_search_instance"
        case aiSearchNamespace = "ai_search_namespace"
        case alertingPolicy = "alerting_policy"
        case alertingWebhook = "alerting_webhook"
        case appLibraryApplication = "app_library_application"
        case cloudflaredTunnel = "cloudflared_tunnel"
        case cwsDeployment = "cws_deployment"
        case cwsPolicy = "cws_policy"
        case cwsPolicySet = "cws_policy_set"
        case cwsWorkload = "cws_workload"
        case d1Database = "d1_database"
        case device
        case durableObjectNamespace = "durable_object_namespace"
        case gatewayList = "gateway_list"
        case gatewayRule = "gateway_rule"
        case image
        case infrastructureTarget = "infrastructure_target"
        case kvNamespace = "kv_namespace"
        case loadBalancerMonitor = "load_balancer_monitor"
        case loadBalancerPool = "load_balancer_pool"
        case namespaceWorker = "namespace_worker"
        case pagesProject = "pages_project"
        case queue
        case r2Bucket = "r2_bucket"
        case resourceShare = "resource_share"
        case streamLiveInput = "stream_live_input"
        case streamVideo = "stream_video"
        case vectorizeIndex = "vectorize_index"
        case worker
        case workerVersion = "worker_version"
    }
}

extension CloudflareContracts46.Tags.Request.DeleteHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts46.Tags.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}
