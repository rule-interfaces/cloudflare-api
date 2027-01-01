public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_6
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

extension CloudflareContracts39.Zones.PageShield {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.ClientSideSecurityListZonePoliciesResponse
            func create(
                zoneId: String,
                _ request: CloudflareContracts39.Zones.PageShield.Policies.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.ClientSideSecurityGetZonePolicyResponse
            func get(zoneId: String, policyId: String) async throws(Cloudflare.Failure) -> Cloudflare.ClientSideSecurityGetZonePolicyResponse
            func replace(
                zoneId: String,
                policyId: String,
                _ request: CloudflareContracts39.Zones.PageShield.Policies.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.ClientSideSecurityGetZonePolicyResponse
            func delete(zoneId: String, policyId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts39.Zones.PageShield.Policies: HTTP.Interface {}

extension CloudflareContracts39.Zones.PageShield.Policies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "page_shield/policies"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ClientSideSecurityListZonePoliciesResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ClientSideSecurityListZonePoliciesResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.PageShield.Policies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "page_shield/policies"
        HTTP.Body.json(CloudflareContracts39.Zones.PageShield.Policies.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ClientSideSecurityGetZonePolicyResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ClientSideSecurityGetZonePolicyResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.PageShield.Policies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "page_shield/policies"
        \.policyId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ClientSideSecurityGetZonePolicyResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ClientSideSecurityGetZonePolicyResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.PageShield.Policies.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "page_shield/policies"
        \.policyId
        HTTP.Body.json(CloudflareContracts39.Zones.PageShield.Policies.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ClientSideSecurityGetZonePolicyResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ClientSideSecurityGetZonePolicyResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.PageShield.Policies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "page_shield/policies"
        \.policyId
    }
}

extension CloudflareContracts39.Zones.PageShield.Policies {
    public enum Request {}
}

extension CloudflareContracts39.Zones.PageShield.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var action: CloudflareContracts39.Zones.PageShield.Policies.Request.Create.Action
        public var description: String
        public var enabled: Bool
        public var expression: String
        public var value: String

        public init(action: CloudflareContracts39.Zones.PageShield.Policies.Request.Create.Action, description: String, enabled: Bool, expression: String, value: String) {
            self.action = action
            self.description = description
            self.enabled = enabled
            self.expression = expression
            self.value = value
        }
    }
}

extension CloudflareContracts39.Zones.PageShield.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var action: CloudflareContracts39.Zones.PageShield.Policies.Request.Replace.Action?
        public var description: String?
        public var enabled: Bool?
        public var expression: String?
        public var value: String?

        public init(
            action: CloudflareContracts39.Zones.PageShield.Policies.Request.Replace.Action? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            expression: String? = nil,
            value: String? = nil
        ) {
            self.action = action
            self.description = description
            self.enabled = enabled
            self.expression = expression
            self.value = value
        }
    }
}

extension CloudflareContracts39.Zones.PageShield.Policies.Request.Create.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "log": .log
            case "add_reporting_directives": .addReportingDirectives
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .log: "log"
        case .addReportingDirectives: "add_reporting_directives"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts39.Zones.PageShield.Policies.Request.Create {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case log
        case addReportingDirectives
        case other(String)
    }
}

extension CloudflareContracts39.Zones.PageShield.Policies.Request.Replace.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "log": .log
            case "add_reporting_directives": .addReportingDirectives
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .log: "log"
        case .addReportingDirectives: "add_reporting_directives"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts39.Zones.PageShield.Policies.Request.Replace {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case log
        case addReportingDirectives
        case other(String)
    }
}

extension CloudflareContracts39.Zones.PageShield {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scripts: Scripts.Interface, Sendable {
        public protocol Interface {
            func list(
                zoneId: String,
                _ query: CloudflareContracts39.Zones.PageShield.Scripts.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ClientSideSecurityListZoneScriptsResponse
            func get(zoneId: String, scriptId: String) async throws(Cloudflare.Failure) -> Cloudflare.ClientSideSecurityGetZoneScriptResponse
        }
    }
}

extension CloudflareContracts39.Zones.PageShield.Scripts: HTTP.Interface {}

extension CloudflareContracts39.Zones.PageShield.Scripts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "page_shield/scripts"
        HTTP.Query.form(CloudflareContracts39.Zones.PageShield.Scripts.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ClientSideSecurityListZoneScriptsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ClientSideSecurityListZoneScriptsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.PageShield.Scripts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "page_shield/scripts"
        \.scriptId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ClientSideSecurityGetZoneScriptResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ClientSideSecurityGetZoneScriptResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.PageShield.Scripts {
    public enum Request {}
}

extension CloudflareContracts39.Zones.PageShield.Scripts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var excludeUrls: String?
        public var urls: String?
        public var hosts: String?
        public var page: String?
        public var perPage: Int64?
        public var orderBy: CloudflareContracts39.Zones.PageShield.Scripts.Request.ListQuery.OrderBy?
        public var direction: CloudflareContracts39.Zones.PageShield.Scripts.Request.ListQuery.Direction?
        public var prioritizeMalicious: Bool?
        public var excludeCdnCgi: Bool?
        public var excludeDuplicates: Bool?
        public var status: String?
        public var pageUrl: String?
        public var export: String?

        public init(
            excludeUrls: String? = nil,
            urls: String? = nil,
            hosts: String? = nil,
            page: String? = nil,
            perPage: Int64? = nil,
            orderBy: CloudflareContracts39.Zones.PageShield.Scripts.Request.ListQuery.OrderBy? = nil,
            direction: CloudflareContracts39.Zones.PageShield.Scripts.Request.ListQuery.Direction? = nil,
            prioritizeMalicious: Bool? = nil,
            excludeCdnCgi: Bool? = nil,
            excludeDuplicates: Bool? = nil,
            status: String? = nil,
            pageUrl: String? = nil,
            export: String? = nil
        ) {
            self.excludeUrls = excludeUrls
            self.urls = urls
            self.hosts = hosts
            self.page = page
            self.perPage = perPage
            self.orderBy = orderBy
            self.direction = direction
            self.prioritizeMalicious = prioritizeMalicious
            self.excludeCdnCgi = excludeCdnCgi
            self.excludeDuplicates = excludeDuplicates
            self.status = status
            self.pageUrl = pageUrl
            self.export = export
        }
    }
}

extension CloudflareContracts39.Zones.PageShield.Scripts.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts39.Zones.PageShield.Scripts.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts39.Zones.PageShield.Scripts.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case firstSeenAt = "first_seen_at"
        case lastSeenAt = "last_seen_at"
    }
}

extension CloudflareContracts39.Zones.PageShield.Scripts.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
