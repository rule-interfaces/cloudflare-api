public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_5
public import Cloudflare_Types_9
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

extension CloudflareContracts35.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Addressing: Addressing.Interface, Sendable {
        public protocol Interface {
            var regionalHostnames: CloudflareContracts35.Zones.Addressing.RegionalHostnames { get }
        }
    }
}

extension CloudflareContracts35.Zones.Addressing: HTTP.Interface {}

extension CloudflareContracts35.Zones.AiAudit.Robots {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func create(zoneId: String, _ request: [String]) async throws(Cloudflare.Failure) -> CloudflareContracts35.Zones.AiAudit.Robots.Bulk.Reply.Create
        }
    }
}

extension CloudflareContracts35.Zones.AiAudit.Robots.Bulk: HTTP.Interface {}

extension CloudflareContracts35.Zones.AiAudit.Robots.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "ai-audit/robots/bulk"
        HTTP.Body.json([String].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Zones.AiAudit.Robots.Bulk.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Zones.AiAudit.Robots.Bulk.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.AiAudit.Robots.Bulk {
    public enum Reply {}
}

extension CloudflareContracts35.Zones.AiAudit.Robots.Bulk.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.AiAuditApiMessage]
        public var messages: [Cloudflare.AiAuditApiMessage]
        public var success: Bool
        public var result: [String: Cloudflare.AiAuditRobotsRules]?

        public init(errors: [Cloudflare.AiAuditApiMessage], messages: [Cloudflare.AiAuditApiMessage], success: Bool, result: [String: Cloudflare.AiAuditRobotsRules]? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts35.Zones.AiAudit {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Robots: Robots.Interface, Sendable {
        public protocol Interface {
            var bulk: CloudflareContracts35.Zones.AiAudit.Robots.Bulk { get }
            func get(zoneId: String, _ query: CloudflareContracts35.Zones.AiAudit.Robots.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts35.Zones.AiAudit.Robots.Reply.Get
        }
    }
}

extension CloudflareContracts35.Zones.AiAudit.Robots: HTTP.Interface {}

extension CloudflareContracts35.Zones.AiAudit.Robots.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "ai-audit/robots"
        HTTP.Query.form(CloudflareContracts35.Zones.AiAudit.Robots.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Zones.AiAudit.Robots.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Zones.AiAudit.Robots.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.AiAudit.Robots {
    public enum Request {}
}

extension CloudflareContracts35.Zones.AiAudit.Robots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var subdomain: String?

        public init(subdomain: String? = nil) {
            self.subdomain = subdomain
        }
    }
}

extension CloudflareContracts35.Zones.AiAudit.Robots {
    public enum Reply {}
}

extension CloudflareContracts35.Zones.AiAudit.Robots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.AiAuditApiMessage]
        public var messages: [Cloudflare.AiAuditApiMessage]
        public var success: Bool
        public var result: Cloudflare.AiAuditRobotsRules?

        public init(errors: [Cloudflare.AiAuditApiMessage], messages: [Cloudflare.AiAuditApiMessage], success: Bool, result: Cloudflare.AiAuditRobotsRules? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts35.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AiAudit: AiAudit.Interface, Sendable {
        public protocol Interface {
            var robots: CloudflareContracts35.Zones.AiAudit.Robots { get }
        }
    }
}

extension CloudflareContracts35.Zones.AiAudit: HTTP.Interface {}

extension CloudflareContracts35.Zones.AiSecurity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomTopics: CustomTopics.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseCustomTopics
            func replace(zoneId: String, _ request: CloudflareContracts35.Zones.AiSecurity.CustomTopics.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseCustomTopics
        }
    }
}

extension CloudflareContracts35.Zones.AiSecurity.CustomTopics: HTTP.Interface {}

extension CloudflareContracts35.Zones.AiSecurity.CustomTopics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "ai-security/custom-topics"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WadPublicResponseCustomTopics.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WadPublicResponseCustomTopics.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.AiSecurity.CustomTopics.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "ai-security/custom-topics"
        HTTP.Body.json(CloudflareContracts35.Zones.AiSecurity.CustomTopics.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WadPublicResponseCustomTopics.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WadPublicResponseCustomTopics.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.AiSecurity.CustomTopics {
    public enum Request {}
}

extension CloudflareContracts35.Zones.AiSecurity.CustomTopics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var topics: [Cloudflare.WadPublicCustomTopic]?

        public init(topics: [Cloudflare.WadPublicCustomTopic]? = nil) {
            self.topics = topics
        }
    }
}

extension CloudflareContracts35.Zones.AiSecurity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseSettings
            func replace(zoneId: String, _ request: CloudflareContracts35.Zones.AiSecurity.Settings.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseSettings
        }
    }
}

extension CloudflareContracts35.Zones.AiSecurity.Settings: HTTP.Interface {}

extension CloudflareContracts35.Zones.AiSecurity.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "ai-security/settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WadPublicResponseSettings.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WadPublicResponseSettings.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.AiSecurity.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "ai-security/settings"
        HTTP.Body.json(CloudflareContracts35.Zones.AiSecurity.Settings.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WadPublicResponseSettings.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WadPublicResponseSettings.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.AiSecurity.Settings {
    public enum Request {}
}

extension CloudflareContracts35.Zones.AiSecurity.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts35.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AiSecurity: AiSecurity.Interface, Sendable {
        public protocol Interface {
            var customTopics: CloudflareContracts35.Zones.AiSecurity.CustomTopics { get }
            var settings: CloudflareContracts35.Zones.AiSecurity.Settings { get }
        }
    }
}

extension CloudflareContracts35.Zones.AiSecurity: HTTP.Interface {}
