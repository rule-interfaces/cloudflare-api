public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_5
public import Cloudflare_Types_9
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
public import JSON
public import JSON_Macros

extension CloudflareContracts38.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hostnames: Hostnames.Interface, Sendable {
        public protocol Interface {
            var settings: CloudflareContracts38.Zones.Hostnames.Settings { get }
        }
    }
}

extension CloudflareContracts38.Zones.Hostnames: HTTP.Interface {}

extension CloudflareContracts38.Zones.Images.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Flows: Flows.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.GetFlowsGetReply
            func replace(zoneId: String, _ request: CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.GetFlowsGetReply
        }
    }
}

extension CloudflareContracts38.Zones.Images.V1.Flows: HTTP.Interface {}

extension CloudflareContracts38.Zones.Images.V1.Flows.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "images/v1/flows"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.GetFlowsGetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.GetFlowsGetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Images.V1.Flows.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "images/v1/flows"
        HTTP.Body.json(CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.GetFlowsGetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.GetFlowsGetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Images.V1.Flows {
    public enum Request {}
}

extension CloudflareContracts38.Zones.Images.V1.Flows.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var flows: [CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows]
        public var version: Int64
        public var etag: String?

        public init(flows: [CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows], version: Int64, etag: String? = nil) {
            self.flows = flows
            self.version = version
            self.etag = etag
        }
    }
}

extension CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows.Provider.ProviderValue {
    public var description: String { rawValue }
}

extension CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows.Provider.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows.Provider {
    public enum ProviderValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fastly
    }
}

extension CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows.Provider {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case provider
    }
}

extension CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows.Custom.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows.Custom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("fastly") && json["type"] == .string("provider") {
                    return .provider(try CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows.Provider.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("custom") { return .custom(try CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows.Custom.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .provider(let value): try CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows.Provider.coder.json(value)
                case .custom(let value): try CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows.Custom.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Provider: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public let provider: CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows.Provider.ProviderValue
        public let type: CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows.Provider.TypeValue
        public var version: Int64

        public init(enabled: Bool, version: Int64) {
            self.enabled = enabled
            self.version = version
            self.provider = .fastly
            self.type = .provider
        }

        private init(
            enabled: Bool,
            provider: CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows.Provider.ProviderValue,
            type: CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows.Provider.TypeValue,
            version: Int64
        ) {
            self.enabled = enabled
            self.provider = provider
            self.type = type
            self.version = version
        }
    }
}

extension CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var name: String
        public var transformations: [Cloudflare.Transformations]
        public var trigger: Cloudflare.Trigger2
        public let type: CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows.Custom.TypeValue

        public init(enabled: Bool, name: String, transformations: [Cloudflare.Transformations], trigger: Cloudflare.Trigger2) {
            self.enabled = enabled
            self.name = name
            self.transformations = transformations
            self.trigger = trigger
            self.type = .custom
        }

        private init(
            enabled: Bool,
            name: String,
            transformations: [Cloudflare.Transformations],
            trigger: Cloudflare.Trigger2,
            type: CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows.Custom.TypeValue
        ) {
            self.enabled = enabled
            self.name = name
            self.transformations = transformations
            self.trigger = trigger
            self.type = type
        }
    }
}

extension CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace {
    public enum Flows: Hashable, Sendable, JSON.Coded {
        indirect case provider(CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows.Provider)
        indirect case custom(CloudflareContracts38.Zones.Images.V1.Flows.Request.Replace.Flows.Custom)
        case other(JSON)
    }
}

extension CloudflareContracts38.Zones.Images {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var flows: CloudflareContracts38.Zones.Images.V1.Flows { get }
        }
    }
}

extension CloudflareContracts38.Zones.Images.V1: HTTP.Interface {}

extension CloudflareContracts38.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Images: Images.Interface, Sendable {
        public protocol Interface {
            var v1: CloudflareContracts38.Zones.Images.V1 { get }
        }
    }
}

extension CloudflareContracts38.Zones.Images: HTTP.Interface {}

extension CloudflareContracts38.Zones.Intel.Sinkholes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ingresses: Ingresses.Interface, Sendable {
        public protocol Interface {
            func create(
                zoneId: String,
                sinkholeId: String,
                _ request: CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Request.Create
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Reply.CreateHeaders, Cloudflare.IntelSinkholesIngressSingleResponse>
            func get(zoneId: String, sinkholeId: String, ingressId: String) async throws(Cloudflare.Failure) -> Cloudflare.IntelSinkholesIngressSingleResponse
            func replace(
                zoneId: String,
                sinkholeId: String,
                ingressId: String,
                _ request: CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.IntelSinkholesApiResponseSingleEmpty
            func delete(zoneId: String, sinkholeId: String, ingressId: String) async throws(Cloudflare.Failure) -> Cloudflare.IntelSinkholesApiResponseSingleEmpty
        }
    }
}

extension CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses: HTTP.Interface {}

extension CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "intel/sinkholes"
        \.sinkholeId
        "ingresses"
        HTTP.Body.json(CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Cloudflare.IntelSinkholesIngressSingleResponse.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Reply.CreateHeaders.self), HTTP.Reply.JSON(Cloudflare.IntelSinkholesIngressSingleResponse.coder)),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "intel/sinkholes"
        \.sinkholeId
        "ingresses"
        \.ingressId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IntelSinkholesIngressSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IntelSinkholesIngressSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "intel/sinkholes"
        \.sinkholeId
        "ingresses"
        \.ingressId
        HTTP.Body.json(CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IntelSinkholesApiResponseSingleEmpty.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IntelSinkholesApiResponseSingleEmpty.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "intel/sinkholes"
        \.sinkholeId
        "ingresses"
        \.ingressId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IntelSinkholesApiResponseSingleEmpty.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IntelSinkholesApiResponseSingleEmpty.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses {
    public enum Request {}
}

extension CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cidr: String

        public init(cidr: String) {
            self.cidr = cidr
        }
    }
}

extension CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var cidr: String

        public init(cidr: String) {
            self.cidr = cidr
        }
    }
}

extension CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses {
    public enum Reply {}
}

extension CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
