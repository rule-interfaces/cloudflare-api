public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_7
import Coder_Macros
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

extension CloudflareContracts9.Accounts.Workers.Observability {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Telemetry: Telemetry.Interface, Sendable {
        public protocol Interface {
            var keys: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys { get }
            var liveTail: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail { get }
            var query: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query { get }
            var values: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values { get }
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Observability {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts9.Accounts.Workers.Observability.Usage.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Usage.Reply.Get
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Usage: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Observability.Usage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/observability/usage"
        HTTP.Query.form(CloudflareContracts9.Accounts.Workers.Observability.Usage.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Observability.Usage.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Observability.Usage.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Usage {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Usage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var from: String
        public var to: String
        public var tz: String?
        @Named("includeZoneNames")
        public var includeZoneNames: CloudflareContracts9.Accounts.Workers.Observability.Usage.Request.GetQuery.IncludeZoneNames?

        public init(from: String, to: String, tz: String? = nil, includeZoneNames: CloudflareContracts9.Accounts.Workers.Observability.Usage.Request.GetQuery.IncludeZoneNames? = nil) {
            self.from = from
            self.to = to
            self.tz = tz
            self.includeZoneNames = includeZoneNames
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Usage {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Usage.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: CloudflareContracts9.Accounts.Workers.Observability.Usage.Reply.Get.Result
        public let success: CloudflareContracts9.Accounts.Workers.Observability.Usage.Reply.Get.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: CloudflareContracts9.Accounts.Workers.Observability.Usage.Reply.Get.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: CloudflareContracts9.Accounts.Workers.Observability.Usage.Reply.Get.Result,
            success: CloudflareContracts9.Accounts.Workers.Observability.Usage.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Usage.Request.GetQuery.IncludeZoneNames {
    public var description: String { rawValue }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Usage.Request.GetQuery {
    public enum IncludeZoneNames: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Usage.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Breakdown: Hashable, Sendable, JSON.Coded {
        public var bin: String
        public var count: Int64
        public var dataset: String
        @Named("eventSize")
        public var eventSize: Double
        public var service: String
        @Named("resourceType")
        public var resourceType: String?

        public init(bin: String, count: Int64, dataset: String, eventSize: Double, service: String, resourceType: String? = nil) {
            self.bin = bin
            self.count = count
            self.dataset = dataset
            self.eventSize = eventSize
            self.service = service
            self.resourceType = resourceType
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Usage.Reply.Get.Success {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Usage.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var breakdown: [CloudflareContracts9.Accounts.Workers.Observability.Usage.Reply.Get.Result.Breakdown]
        public var events: Double

        public init(breakdown: [CloudflareContracts9.Accounts.Workers.Observability.Usage.Reply.Get.Result.Breakdown], events: Double) {
            self.breakdown = breakdown
            self.events = events
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Usage.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Observability: Observability.Interface, Sendable {
        public protocol Interface {
            var destinations: CloudflareContracts9.Accounts.Workers.Observability.Destinations { get }
            var issues: CloudflareContracts9.Accounts.Workers.Observability.Issues { get }
            var metricsexport: CloudflareContracts9.Accounts.Workers.Observability.Metricsexport { get }
            var queries: CloudflareContracts9.Accounts.Workers.Observability.Queries { get }
            var shared: CloudflareContracts9.Accounts.Workers.Observability.Shared { get }
            var telemetry: CloudflareContracts9.Accounts.Workers.Observability.Telemetry { get }
            var usage: CloudflareContracts9.Accounts.Workers.Observability.Usage { get }
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Placement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Regions: Regions.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Placement.Regions.Reply.Get
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Placement.Regions: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Placement.Regions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/placement/regions"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Placement.Regions.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Placement.Regions.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Placement.Regions {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Placement.Regions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts9.Accounts.Workers.Placement.Regions.Reply.Get.Success
        public var result: Cloudflare.WorkersPlacementRegionsResponse

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersPlacementRegionsResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts9.Accounts.Workers.Placement.Regions.Reply.Get.Success,
            result: Cloudflare.WorkersPlacementRegionsResponse
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Placement.Regions.Reply.Get.Success {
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

extension CloudflareContracts9.Accounts.Workers.Placement.Regions.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Placement: Placement.Interface, Sendable {
        public protocol Interface {
            var regions: CloudflareContracts9.Accounts.Workers.Placement.Regions { get }
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Placement: HTTP.Interface {}
