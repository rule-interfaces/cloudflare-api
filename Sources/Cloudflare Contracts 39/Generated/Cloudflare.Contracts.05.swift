public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts39.Zones.Origin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CloudRegions: CloudRegions.Interface, Sendable {
        public protocol Interface {
            var batch: CloudflareContracts39.Zones.Origin.CloudRegions.Batch { get }
            var supportedRegions: CloudflareContracts39.Zones.Origin.CloudRegions.SupportedRegions { get }
            func list(
                zoneId: String,
                _ query: CloudflareContracts39.Zones.Origin.CloudRegions.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Origin.CloudRegions.Reply.List
            func get(zoneId: String, originIp: String) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Get
            func replace(
                zoneId: String,
                originIp: String,
                _ request: CloudflareContracts39.Zones.Origin.CloudRegions.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Replace
            func delete(zoneId: String, originIp: String) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Delete
        }
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions: HTTP.Interface {}

extension CloudflareContracts39.Zones.Origin.CloudRegions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "origin/cloud_regions"
        HTTP.Query.form(CloudflareContracts39.Zones.Origin.CloudRegions.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts39.Zones.Origin.CloudRegions.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts39.Zones.Origin.CloudRegions.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/zones/{}/origin/cloud_regions/supported_regions")
        "client/v4/zones"
        \.zoneId
        "origin/cloud_regions"
        \.originIp
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/zones/{}/origin/cloud_regions/batch")
        "client/v4/zones"
        \.zoneId
        "origin/cloud_regions"
        \.originIp
        HTTP.Body.json(CloudflareContracts39.Zones.Origin.CloudRegions.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/zones/{}/origin/cloud_regions/batch")
        "client/v4/zones"
        \.zoneId
        "origin/cloud_regions"
        \.originIp
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions {
    public enum Request {}
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var originIp: String
        public var region: String
        public var vendor: CloudflareContracts39.Zones.Origin.CloudRegions.Request.Replace.Vendor

        public init(originIp: String, region: String, vendor: CloudflareContracts39.Zones.Origin.CloudRegions.Request.Replace.Vendor) {
            self.originIp = originIp
            self.region = region
            self.vendor = vendor
        }
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions {
    public enum Reply {}
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts39.Zones.Origin.CloudRegions.Reply.List.Success
        public var result: [Cloudflare.CacheSettingsOriginCloudRegionV2Entry]
        public var resultInfo: Cloudflare.CacheSettingsOriginCloudRegionV2ResultInfo

        public init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.CacheSettingsOriginCloudRegionV2Entry],
            resultInfo: Cloudflare.CacheSettingsOriginCloudRegionV2ResultInfo
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts39.Zones.Origin.CloudRegions.Reply.List.Success,
            result: [Cloudflare.CacheSettingsOriginCloudRegionV2Entry],
            resultInfo: Cloudflare.CacheSettingsOriginCloudRegionV2ResultInfo
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Get.Success
        public var result: Cloudflare.CacheSettingsOriginCloudRegionV2Entry?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.CacheSettingsOriginCloudRegionV2Entry? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Get.Success,
            result: Cloudflare.CacheSettingsOriginCloudRegionV2Entry?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Replace.Success
        public var result: Cloudflare.CacheSettingsOriginCloudRegionV2Entry?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.CacheSettingsOriginCloudRegionV2Entry? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Replace.Success,
            result: Cloudflare.CacheSettingsOriginCloudRegionV2Entry?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Delete.Success
        public var result: Cloudflare.CacheSettingsOriginCloudRegionV2DeleteResult?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.CacheSettingsOriginCloudRegionV2DeleteResult? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Delete.Success,
            result: Cloudflare.CacheSettingsOriginCloudRegionV2DeleteResult?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.Reply.List.Success {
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

extension CloudflareContracts39.Zones.Origin.CloudRegions.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Get.Success {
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

extension CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.Request.Replace.Vendor {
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

extension CloudflareContracts39.Zones.Origin.CloudRegions.Request.Replace {
    public enum Vendor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case azure
        case gcp
        case oci
        case other(String)
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Replace.Success {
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

extension CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Delete.Success {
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

extension CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts39.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Origin: Origin.Interface, Sendable {
        public protocol Interface {
            var cloudRegions: CloudflareContracts39.Zones.Origin.CloudRegions { get }
        }
    }
}

extension CloudflareContracts39.Zones.Origin: HTTP.Interface {}
