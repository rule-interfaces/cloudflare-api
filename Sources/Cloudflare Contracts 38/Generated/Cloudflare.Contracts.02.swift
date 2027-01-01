public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import Coder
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

extension CloudflareContracts38.Zones.Firewall {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccessRules: AccessRules.Interface, Sendable {
        public protocol Interface {
            var rules: CloudflareContracts38.Zones.Firewall.AccessRules.Rules { get }
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules: HTTP.Interface {}

extension CloudflareContracts38.Zones.Firewall {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lockdowns: Lockdowns.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String, _ query: CloudflareContracts38.Zones.Firewall.Lockdowns.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.FirewallZonelockdownResponseCollection
            func create(zoneId: String, _ request: CloudflareContracts38.Zones.Firewall.Lockdowns.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.FirewallZonelockdownResponseSingle
            func get(zoneId: String, lockDownsId: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallZonelockdownResponseSingle
            func replace(
                zoneId: String,
                lockDownsId: String,
                _ request: CloudflareContracts38.Zones.Firewall.Lockdowns.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallZonelockdownResponseSingle
            func delete(zoneId: String, lockDownsId: String) async throws(Cloudflare.Failure) -> CloudflareContracts38.Zones.Firewall.Lockdowns.Reply.Delete
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Lockdowns: HTTP.Interface {}

extension CloudflareContracts38.Zones.Firewall.Lockdowns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "firewall/lockdowns"
        HTTP.Query.form(CloudflareContracts38.Zones.Firewall.Lockdowns.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallZonelockdownResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallZonelockdownResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.Lockdowns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "firewall/lockdowns"
        HTTP.Body.json(CloudflareContracts38.Zones.Firewall.Lockdowns.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallZonelockdownResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallZonelockdownResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.Lockdowns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "firewall/lockdowns"
        \.lockDownsId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallZonelockdownResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallZonelockdownResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.Lockdowns.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "firewall/lockdowns"
        \.lockDownsId
        HTTP.Body.json(CloudflareContracts38.Zones.Firewall.Lockdowns.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallZonelockdownResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallZonelockdownResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.Lockdowns.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "firewall/lockdowns"
        \.lockDownsId
    }
}

extension CloudflareContracts38.Zones.Firewall.Lockdowns {
    public enum Request {}
}

extension CloudflareContracts38.Zones.Firewall.Lockdowns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var description: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ip: String?
        public var priority: Int64?
        public var uriSearch: String?
        public var ipRangeSearch: String?
        public var perPage: Int64?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var descriptionSearch: String?
        public var ipSearch: String?

        public init(
            page: Int64? = nil,
            description: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ip: String? = nil,
            priority: Int64? = nil,
            uriSearch: String? = nil,
            ipRangeSearch: String? = nil,
            perPage: Int64? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            descriptionSearch: String? = nil,
            ipSearch: String? = nil
        ) {
            self.page = page
            self.description = description
            self.modifiedOn = modifiedOn
            self.ip = ip
            self.priority = priority
            self.uriSearch = uriSearch
            self.ipRangeSearch = ipRangeSearch
            self.perPage = perPage
            self.createdOn = createdOn
            self.descriptionSearch = descriptionSearch
            self.ipSearch = ipSearch
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Lockdowns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var configurations: [CloudflareContracts38.Zones.Firewall.Lockdowns.Request.Create.Configurations]
        public var urls: [String]
        public var description: String?
        public var paused: Bool?
        public var priority: Int64?

        public init(
            configurations: [CloudflareContracts38.Zones.Firewall.Lockdowns.Request.Create.Configurations],
            urls: [String],
            description: String? = nil,
            paused: Bool? = nil,
            priority: Int64? = nil
        ) {
            self.configurations = configurations
            self.urls = urls
            self.description = description
            self.paused = paused
            self.priority = priority
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Lockdowns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var configurations: [CloudflareContracts38.Zones.Firewall.Lockdowns.Request.Replace.Configurations]
        public var urls: [String]

        public init(configurations: [CloudflareContracts38.Zones.Firewall.Lockdowns.Request.Replace.Configurations], urls: [String]) {
            self.configurations = configurations
            self.urls = urls
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Lockdowns {
    public enum Reply {}
}

extension CloudflareContracts38.Zones.Firewall.Lockdowns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts38.Zones.Firewall.Lockdowns.Reply.Delete.Result?

        public init(result: CloudflareContracts38.Zones.Firewall.Lockdowns.Reply.Delete.Result? = nil) {
            self.result = result
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Lockdowns.Request.Create.Configurations {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .firewallSchemasIpConfiguration(try Cloudflare.FirewallSchemasIpConfiguration.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .firewallSchemasCidrConfiguration(try Cloudflare.FirewallSchemasCidrConfiguration.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .firewallSchemasIpConfiguration(let value): try Cloudflare.FirewallSchemasIpConfiguration.coder.json(value)
                case .firewallSchemasCidrConfiguration(let value): try Cloudflare.FirewallSchemasCidrConfiguration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts38.Zones.Firewall.Lockdowns.Request.Create {
    public enum Configurations: Hashable, Sendable, JSON.Coded {
        indirect case firewallSchemasIpConfiguration(Cloudflare.FirewallSchemasIpConfiguration)
        indirect case firewallSchemasCidrConfiguration(Cloudflare.FirewallSchemasCidrConfiguration)
        case other(JSON)
    }
}

extension CloudflareContracts38.Zones.Firewall.Lockdowns.Request.Replace.Configurations {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .firewallSchemasIpConfiguration(try Cloudflare.FirewallSchemasIpConfiguration.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .firewallSchemasCidrConfiguration(try Cloudflare.FirewallSchemasCidrConfiguration.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .firewallSchemasIpConfiguration(let value): try Cloudflare.FirewallSchemasIpConfiguration.coder.json(value)
                case .firewallSchemasCidrConfiguration(let value): try Cloudflare.FirewallSchemasCidrConfiguration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts38.Zones.Firewall.Lockdowns.Request.Replace {
    public enum Configurations: Hashable, Sendable, JSON.Coded {
        indirect case firewallSchemasIpConfiguration(Cloudflare.FirewallSchemasIpConfiguration)
        indirect case firewallSchemasCidrConfiguration(Cloudflare.FirewallSchemasCidrConfiguration)
        case other(JSON)
    }
}

extension CloudflareContracts38.Zones.Firewall.Lockdowns.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.PayloadLogging {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Key: Key.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallPayloadLoggingKeyResponseSingle
            func replace(
                zoneId: String,
                _ request: CloudflareContracts38.Zones.Firewall.PayloadLogging.Key.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallPayloadLoggingKeyResponseSingle
            func delete(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallPayloadLoggingKeyResponseSingle
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.PayloadLogging.Key: HTTP.Interface {}

extension CloudflareContracts38.Zones.Firewall.PayloadLogging.Key.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "firewall/payload_logging/key"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallPayloadLoggingKeyResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallPayloadLoggingKeyResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.PayloadLogging.Key.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "firewall/payload_logging/key"
        HTTP.Body.json(CloudflareContracts38.Zones.Firewall.PayloadLogging.Key.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallPayloadLoggingKeyResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallPayloadLoggingKeyResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.PayloadLogging.Key.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "firewall/payload_logging/key"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallPayloadLoggingKeyResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallPayloadLoggingKeyResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.PayloadLogging.Key {
    public enum Request {}
}

extension CloudflareContracts38.Zones.Firewall.PayloadLogging.Key.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var publicKey: String

        public init(publicKey: String) {
            self.publicKey = publicKey
        }
    }
}
