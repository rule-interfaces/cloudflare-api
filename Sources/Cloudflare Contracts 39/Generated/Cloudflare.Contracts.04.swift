public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_6
public import Cloudflare_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts39.Zones.Observability.Tracing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZoneObservabilityTracingSettingsGetReply
            func update(
                zoneId: String,
                _ request: CloudflareContracts39.Zones.Observability.Tracing.Settings.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.ZoneObservabilityTracingSettingsGetReply
            func delete(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZoneObservabilityTracingSettingsGetReply
        }
    }
}

extension CloudflareContracts39.Zones.Observability.Tracing.Settings: HTTP.Interface {}

extension CloudflareContracts39.Zones.Observability.Tracing.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "observability/tracing/settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZoneObservabilityTracingSettingsGetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZoneObservabilityTracingSettingsGetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Observability.Tracing.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "observability/tracing/settings"
        HTTP.Body.json(CloudflareContracts39.Zones.Observability.Tracing.Settings.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZoneObservabilityTracingSettingsGetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZoneObservabilityTracingSettingsGetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Observability.Tracing.Settings.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "observability/tracing/settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZoneObservabilityTracingSettingsGetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZoneObservabilityTracingSettingsGetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Observability.Tracing.Settings {
    public enum Request {}
}

extension CloudflareContracts39.Zones.Observability.Tracing.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var destinations: [String]?
        public var enabled: Bool?
        public var forwardContext: Bool?
        public var persist: Bool?
        public var propagationPolicy: CloudflareContracts39.Zones.Observability.Tracing.Settings.Request.Update.PropagationPolicy?
        public var samplingRatio: Double?

        public init(
            destinations: [String]? = nil,
            enabled: Bool? = nil,
            forwardContext: Bool? = nil,
            persist: Bool? = nil,
            propagationPolicy: CloudflareContracts39.Zones.Observability.Tracing.Settings.Request.Update.PropagationPolicy? = nil,
            samplingRatio: Double? = nil
        ) {
            self.destinations = destinations
            self.enabled = enabled
            self.forwardContext = forwardContext
            self.persist = persist
            self.propagationPolicy = propagationPolicy
            self.samplingRatio = samplingRatio
        }
    }
}

extension CloudflareContracts39.Zones.Observability.Tracing.Settings.Request.Update.PropagationPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accept": .accept
            case "authenticated": .authenticated
            case "reject": .reject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accept: "accept"
        case .authenticated: "authenticated"
        case .reject: "reject"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts39.Zones.Observability.Tracing.Settings.Request.Update {
    public enum PropagationPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accept
        case authenticated
        case reject
        case other(String)
    }
}

extension CloudflareContracts39.Zones.Observability {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tracing: Tracing.Interface, Sendable {
        public protocol Interface {
            var rules: CloudflareContracts39.Zones.Observability.Tracing.Rules { get }
            var settings: CloudflareContracts39.Zones.Observability.Tracing.Settings { get }
        }
    }
}

extension CloudflareContracts39.Zones.Observability.Tracing: HTTP.Interface {}

extension CloudflareContracts39.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Observability: Observability.Interface, Sendable {
        public protocol Interface {
            var tracing: CloudflareContracts39.Zones.Observability.Tracing { get }
        }
    }
}

extension CloudflareContracts39.Zones.Observability: HTTP.Interface {}

extension CloudflareContracts39.Zones.Origin.CloudRegions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func replace(
                zoneId: String,
                _ request: [Cloudflare.CacheSettingsOriginCloudRegionV2Request]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Reply.Replace
            func delete(zoneId: String, _ request: [String]) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Reply.Delete
        }
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.Batch: HTTP.Interface {}

extension CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "origin/cloud_regions/batch"
        HTTP.Body.json([Cloudflare.CacheSettingsOriginCloudRegionV2Request].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "origin/cloud_regions/batch"
        HTTP.Body.json([String].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.Batch {
    public enum Reply {}
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Reply.Replace.Success
        public var result: Cloudflare.CacheSettingsOriginCloudRegionV2BatchResult?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.CacheSettingsOriginCloudRegionV2BatchResult? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Reply.Replace.Success,
            result: Cloudflare.CacheSettingsOriginCloudRegionV2BatchResult?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Reply.Delete.Success
        public var result: Cloudflare.CacheSettingsOriginCloudRegionV2BatchResult?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.CacheSettingsOriginCloudRegionV2BatchResult? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Reply.Delete.Success,
            result: Cloudflare.CacheSettingsOriginCloudRegionV2BatchResult?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Reply.Replace.Success {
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

extension CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Reply.Delete.Success {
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

extension CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SupportedRegions: SupportedRegions.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Origin.CloudRegions.SupportedRegions.Reply.Get
        }
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.SupportedRegions: HTTP.Interface {}

extension CloudflareContracts39.Zones.Origin.CloudRegions.SupportedRegions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "origin/cloud_regions/supported_regions"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts39.Zones.Origin.CloudRegions.SupportedRegions.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts39.Zones.Origin.CloudRegions.SupportedRegions.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.SupportedRegions {
    public enum Reply {}
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.SupportedRegions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts39.Zones.Origin.CloudRegions.SupportedRegions.Reply.Get.Success
        public var result: Cloudflare.CacheSettingsSupportedCloudRegionsResult?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.CacheSettingsSupportedCloudRegionsResult? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts39.Zones.Origin.CloudRegions.SupportedRegions.Reply.Get.Success,
            result: Cloudflare.CacheSettingsSupportedCloudRegionsResult?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.SupportedRegions.Reply.Get.Success {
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

extension CloudflareContracts39.Zones.Origin.CloudRegions.SupportedRegions.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
