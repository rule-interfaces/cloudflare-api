public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_6
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func update(
                zoneId: String,
                _ request: [Cloudflare.CacheSettingsOriginCloudRegionRequest]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Reply.Update
            func delete(zoneId: String, _ request: [String]) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Reply.Delete
        }
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch: HTTP.Interface {}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "cache/origin_cloud_regions/batch"
        HTTP.Body.json([Cloudflare.CacheSettingsOriginCloudRegionRequest].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "cache/origin_cloud_regions/batch"
        HTTP.Body.json([String].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch {
    public enum Reply {}
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Reply.Update.Success
        public var result: Cloudflare.CacheSettingsOriginCloudRegionBatchResult?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.CacheSettingsOriginCloudRegionBatchResult? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Reply.Update.Success,
            result: Cloudflare.CacheSettingsOriginCloudRegionBatchResult?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Reply.Delete.Success
        public var result: Cloudflare.CacheSettingsOriginCloudRegionBatchResult?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.CacheSettingsOriginCloudRegionBatchResult? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Reply.Delete.Success,
            result: Cloudflare.CacheSettingsOriginCloudRegionBatchResult?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Reply.Update.Success {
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

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Reply.Delete.Success {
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

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SupportedRegions: SupportedRegions.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.OriginCloudRegions.SupportedRegions.Reply.Get
        }
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.SupportedRegions: HTTP.Interface {}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.SupportedRegions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "cache/origin_cloud_regions/supported_regions"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.Cache.OriginCloudRegions.SupportedRegions.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.Cache.OriginCloudRegions.SupportedRegions.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.SupportedRegions {
    public enum Reply {}
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.SupportedRegions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts36.Zones.Cache.OriginCloudRegions.SupportedRegions.Reply.Get.Success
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
            success: CloudflareContracts36.Zones.Cache.OriginCloudRegions.SupportedRegions.Reply.Get.Success,
            result: Cloudflare.CacheSettingsSupportedCloudRegionsResult?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.SupportedRegions.Reply.Get.Success {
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

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.SupportedRegions.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.Cache {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OriginCloudRegions: OriginCloudRegions.Interface, Sendable {
        public protocol Interface {
            var batch: CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch { get }
            var supportedRegions: CloudflareContracts36.Zones.Cache.OriginCloudRegions.SupportedRegions { get }
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.GetZoneId
            func create(
                zoneId: String,
                _ request: CloudflareContracts36.Zones.Cache.OriginCloudRegions.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Create
            func update(
                zoneId: String,
                _ request: CloudflareContracts36.Zones.Cache.OriginCloudRegions.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Update
            func get(zoneId: String, originIp: String) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.GetZoneIdOriginIp
            func delete(zoneId: String, originIp: String) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Delete
        }
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions: HTTP.Interface {}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.GetZoneId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "cache/origin_cloud_regions"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.GetZoneId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.GetZoneId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "cache/origin_cloud_regions"
        HTTP.Body.json(CloudflareContracts36.Zones.Cache.OriginCloudRegions.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "cache/origin_cloud_regions"
        HTTP.Body.json(CloudflareContracts36.Zones.Cache.OriginCloudRegions.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.GetZoneIdOriginIp: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/zones/{}/cache/origin_cloud_regions/supported_regions")
        "client/v4/zones"
        \.zoneId
        "cache/origin_cloud_regions"
        \.originIp
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.GetZoneIdOriginIp.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.GetZoneIdOriginIp.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/zones/{}/cache/origin_cloud_regions/batch")
        "client/v4/zones"
        \.zoneId
        "cache/origin_cloud_regions"
        \.originIp
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions {
    public enum Request {}
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ip: String
        public var region: String
        public var vendor: CloudflareContracts36.Zones.Cache.OriginCloudRegions.Request.Create.Vendor

        public init(ip: String, region: String, vendor: CloudflareContracts36.Zones.Cache.OriginCloudRegions.Request.Create.Vendor) {
            self.ip = ip
            self.region = region
            self.vendor = vendor
        }
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var ip: String
        public var region: String
        public var vendor: CloudflareContracts36.Zones.Cache.OriginCloudRegions.Request.Update.Vendor

        public init(ip: String, region: String, vendor: CloudflareContracts36.Zones.Cache.OriginCloudRegions.Request.Update.Vendor) {
            self.ip = ip
            self.region = region
            self.vendor = vendor
        }
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions {
    public enum Reply {}
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetZoneId: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.GetZoneId.Success
        public var result: Cloudflare.CacheSettingsOriginCloudRegionsListResult?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.CacheSettingsOriginCloudRegionsListResult? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.GetZoneId.Success,
            result: Cloudflare.CacheSettingsOriginCloudRegionsListResult?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Create.Success
        public var result: Cloudflare.CacheSettingsOriginCloudRegionSingleResult?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.CacheSettingsOriginCloudRegionSingleResult? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Create.Success,
            result: Cloudflare.CacheSettingsOriginCloudRegionSingleResult?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Update.Success
        public var result: Cloudflare.CacheSettingsOriginCloudRegionsListResult?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.CacheSettingsOriginCloudRegionsListResult? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Update.Success,
            result: Cloudflare.CacheSettingsOriginCloudRegionsListResult?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetZoneIdOriginIp: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.GetZoneIdOriginIp.Success
        public var result: Cloudflare.CacheSettingsOriginCloudRegionSingleResult?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.CacheSettingsOriginCloudRegionSingleResult? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.GetZoneIdOriginIp.Success,
            result: Cloudflare.CacheSettingsOriginCloudRegionSingleResult?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Delete.Success
        public var result: Cloudflare.CacheSettingsOriginCloudRegionSingleResult?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.CacheSettingsOriginCloudRegionSingleResult? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Delete.Success,
            result: Cloudflare.CacheSettingsOriginCloudRegionSingleResult?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.GetZoneId.Success {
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

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.GetZoneId {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Request.Create.Vendor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws": .aws
            case "azure": .azure
            case "gcp": .gcp
            case "oci": .oci
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "aws"
        case .azure: "azure"
        case .gcp: "gcp"
        case .oci: "oci"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Request.Create {
    public enum Vendor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case azure
        case gcp
        case oci
        case other(String)
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Create.Success {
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

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Request.Update.Vendor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws": .aws
            case "azure": .azure
            case "gcp": .gcp
            case "oci": .oci
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "aws"
        case .azure: "azure"
        case .gcp: "gcp"
        case .oci: "oci"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Request.Update {
    public enum Vendor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case azure
        case gcp
        case oci
        case other(String)
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Update.Success {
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

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.GetZoneIdOriginIp.Success {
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

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.GetZoneIdOriginIp {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Delete.Success {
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

extension CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
