public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts42.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func get(
                zoneId: String,
                _ query: CloudflareContracts42.Zones.Tags.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts42.Zones.Tags.Reply.GetHeaders, Cloudflare.ResourceTaggingTaggedResourceResponseSingle>
            func replace(
                zoneId: String,
                _ headers: CloudflareContracts42.Zones.Tags.Request.ReplaceHeaders,
                _ request: Cloudflare.ResourceTaggingSetTagsRequestZoneLevel
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts42.Zones.Tags.Reply.ReplaceHeaders, Cloudflare.ResourceTaggingTaggedResourceResponseSingle>
            func delete(
                zoneId: String,
                _ query: CloudflareContracts42.Zones.Tags.Request.DeleteQuery,
                _ headers: CloudflareContracts42.Zones.Tags.Request.DeleteHeaders
            ) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts42.Zones.Tags: HTTP.Interface {}

extension CloudflareContracts42.Zones.Tags.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "tags"
        HTTP.Query.form(CloudflareContracts42.Zones.Tags.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts42.Zones.Tags.Reply.GetHeaders>, HTTP.Reply.JSON<Cloudflare.ResourceTaggingTaggedResourceResponseSingle.Codec>>,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts42.Zones.Tags.Reply.GetHeaders.self), HTTP.Reply.JSON(Cloudflare.ResourceTaggingTaggedResourceResponseSingle.coder)),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts42.Zones.Tags.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "tags"
        HTTP.Header.record(CloudflareContracts42.Zones.Tags.Request.ReplaceHeaders.self)
        HTTP.Body.json(Cloudflare.ResourceTaggingSetTagsRequestZoneLevel.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts42.Zones.Tags.Reply.ReplaceHeaders>,
                HTTP.Reply.JSON<Cloudflare.ResourceTaggingTaggedResourceResponseSingle.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts42.Zones.Tags.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(Cloudflare.ResourceTaggingTaggedResourceResponseSingle.coder)),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts42.Zones.Tags.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "tags"
        HTTP.Query.form(CloudflareContracts42.Zones.Tags.Request.DeleteQuery.self)
        HTTP.Header.record(CloudflareContracts42.Zones.Tags.Request.DeleteHeaders.self)
    }
}

extension CloudflareContracts42.Zones.Tags {
    public enum Request {}
}

extension CloudflareContracts42.Zones.Tags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var resourceId: String
        public var resourceType: CloudflareContracts42.Zones.Tags.Request.GetQuery.ResourceType
        public var accessApplicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(resourceId: String, resourceType: CloudflareContracts42.Zones.Tags.Request.GetQuery.ResourceType, accessApplicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.accessApplicationId = accessApplicationId
        }
    }
}

extension CloudflareContracts42.Zones.Tags.Request {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension CloudflareContracts42.Zones.Tags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var resourceId: String
        public var resourceType: CloudflareContracts42.Zones.Tags.Request.DeleteQuery.ResourceType
        public var accessApplicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(resourceId: String, resourceType: CloudflareContracts42.Zones.Tags.Request.DeleteQuery.ResourceType, accessApplicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.accessApplicationId = accessApplicationId
        }
    }
}

extension CloudflareContracts42.Zones.Tags.Request {
    public struct DeleteHeaders: Hashable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension CloudflareContracts42.Zones.Tags {
    public enum Reply {}
}

extension CloudflareContracts42.Zones.Tags.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts42.Zones.Tags.Reply {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts42.Zones.Tags.Request.GetQuery.ResourceType {
    public var description: String { rawValue }
}

extension CloudflareContracts42.Zones.Tags.Request.GetQuery {
    public enum ResourceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessApplicationPolicy = "access_application_policy"
        case apiGatewayOperation = "api_gateway_operation"
        case customCertificate = "custom_certificate"
        case customHostname = "custom_hostname"
        case dnsRecord = "dns_record"
        case healthcheck
        case loadBalancer = "load_balancer"
        case managedClientCertificate = "managed_client_certificate"
        case workerRoute = "worker_route"
        case zone
        case zoneRuleset = "zone_ruleset"
    }
}

extension CloudflareContracts42.Zones.Tags.Reply.GetHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts42.Zones.Tags.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts42.Zones.Tags.Request.ReplaceHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts42.Zones.Tags.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension CloudflareContracts42.Zones.Tags.Reply.ReplaceHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts42.Zones.Tags.Reply.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts42.Zones.Tags.Request.DeleteQuery.ResourceType {
    public var description: String { rawValue }
}

extension CloudflareContracts42.Zones.Tags.Request.DeleteQuery {
    public enum ResourceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessApplicationPolicy = "access_application_policy"
        case apiGatewayOperation = "api_gateway_operation"
        case customCertificate = "custom_certificate"
        case customHostname = "custom_hostname"
        case dnsRecord = "dns_record"
        case healthcheck
        case loadBalancer = "load_balancer"
        case managedClientCertificate = "managed_client_certificate"
        case workerRoute = "worker_route"
        case zone
        case zoneRuleset = "zone_ruleset"
    }
}

extension CloudflareContracts42.Zones.Tags.Request.DeleteHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts42.Zones.Tags.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            func replace(
                zoneId: String,
                configId: String,
                _ request: CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Reply.Replace
            func update(
                zoneId: String,
                configId: String,
                _ request: CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Reply.Update
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Credentials: HTTP.Interface {}

extension CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "token_validation/config"
        \.configId
        "credentials"
        HTTP.Body.json(CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "token_validation/config"
        \.configId
        "credentials"
        HTTP.Body.json(CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Credentials {
    public enum Request {}
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var keys: [Cloudflare.ApiShieldCredentialsJWTKeyRequest]

        public init(keys: [Cloudflare.ApiShieldCredentialsJWTKeyRequest]) {
            self.keys = keys
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var keys: [Cloudflare.ApiShieldCredentialsJWTKeyPatchRequest]

        public init(keys: [Cloudflare.ApiShieldCredentialsJWTKeyPatchRequest]) {
            self.keys = keys
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Credentials {
    public enum Reply {}
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Reply.Replace.Success
        public var result: Cloudflare.ApiShieldCredentials

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldCredentials) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Reply.Replace.Success,
            result: Cloudflare.ApiShieldCredentials
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Reply.Update.Success
        public var result: Cloudflare.ApiShieldCredentials

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldCredentials) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Reply.Update.Success,
            result: Cloudflare.ApiShieldCredentials
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Reply.Replace.Success {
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

extension CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Reply.Update.Success {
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

extension CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
