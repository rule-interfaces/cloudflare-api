public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts23.Accounts.Observability {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Datasets: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Observability.Datasets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "observability/datasets"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Observability.Datasets {
    public enum Reply {}
}

extension CloudflareContracts23.Accounts.Observability.Datasets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get.Result
        public let success: CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get.Result,
            success: CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get.Result.Datasets.DestinationDataset {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "opentelemetry-logs": .opentelemetryLogs
            case "opentelemetry-traces": .opentelemetryTraces
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .opentelemetryLogs: "opentelemetry-logs"
        case .opentelemetryTraces: "opentelemetry-traces"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get.Result.Datasets.Tags.ResourceType {
    public var description: String { rawValue }
}

extension CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get.Result.Datasets.Tags {
    public enum ResourceType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case r2Bucket = "r2_bucket"
    }
}

extension CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get.Result.Datasets {
    public enum DestinationDataset: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case opentelemetryLogs
        case opentelemetryTraces
        case other(String)
    }
}

extension CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get.Result.Datasets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public let resourceType: CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get.Result.Datasets.Tags.ResourceType

        public init() {
            self.resourceType = .r2Bucket
        }

        private init(resourceType: CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get.Result.Datasets.Tags.ResourceType) {
            self.resourceType = resourceType
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Datasets: Hashable, Sendable, JSON.Coded {
        public var configDefaults: Cloudflare.Value2
        public var description: String
        public var name: String
        public var destinationDataset: CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get.Result.Datasets.DestinationDataset?
        public var tags: CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get.Result.Datasets.Tags?

        public init(
            configDefaults: Cloudflare.Value2,
            description: String,
            name: String,
            destinationDataset: CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get.Result.Datasets.DestinationDataset? = nil,
            tags: CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get.Result.Datasets.Tags? = nil
        ) {
            self.configDefaults = configDefaults
            self.description = description
            self.name = name
            self.destinationDataset = destinationDataset
            self.tags = tags
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get.Success {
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

extension CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var datasets: [CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get.Result.Datasets]

        public init(datasets: [CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get.Result.Datasets]) {
            self.datasets = datasets
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Datasets.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts23.Accounts.Observability.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Limit: Limit.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Observability.Usage.Limit.Reply.Get
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Usage.Limit: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Observability.Usage.Limit.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "observability/usage/limit"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts23.Accounts.Observability.Usage.Limit.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts23.Accounts.Observability.Usage.Limit.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Observability.Usage.Limit {
    public enum Reply {}
}

extension CloudflareContracts23.Accounts.Observability.Usage.Limit.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: Cloudflare.WorkersObservabilityUsageLimit
        public let success: CloudflareContracts23.Accounts.Observability.Usage.Limit.Reply.Get.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: Cloudflare.WorkersObservabilityUsageLimit) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: Cloudflare.WorkersObservabilityUsageLimit,
            success: CloudflareContracts23.Accounts.Observability.Usage.Limit.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Usage.Limit.Reply.Get.Success {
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

extension CloudflareContracts23.Accounts.Observability.Usage.Limit.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts23.Accounts.Observability {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            var limit: CloudflareContracts23.Accounts.Observability.Usage.Limit { get }
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Usage: HTTP.Interface {}

extension CloudflareContracts23.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Observability: Observability.Interface, Sendable {
        public protocol Interface {
            var agents: CloudflareContracts23.Accounts.Observability.Agents { get }
            var config: CloudflareContracts23.Accounts.Observability.Config { get }
            var datasets: CloudflareContracts23.Accounts.Observability.Datasets { get }
            var usage: CloudflareContracts23.Accounts.Observability.Usage { get }
        }
    }
}

extension CloudflareContracts23.Accounts.Observability: HTTP.Interface {}
