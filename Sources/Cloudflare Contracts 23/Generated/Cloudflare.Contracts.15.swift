public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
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

extension CloudflareContracts23.Accounts.Observability.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Effective: Effective.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts23.Accounts.Observability.Config.Effective.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Observability.Config.Effective.Reply.Get
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Config.Effective: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Observability.Config.Effective.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "observability/config/effective"
        HTTP.Query.form(CloudflareContracts23.Accounts.Observability.Config.Effective.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts23.Accounts.Observability.Config.Effective.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts23.Accounts.Observability.Config.Effective.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Observability.Config.Effective {
    public enum Request {}
}

extension CloudflareContracts23.Accounts.Observability.Config.Effective.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var dataset: String
        public var resource: String
        public var tag: CloudflareContracts23.Accounts.Observability.Config.Effective.Request.GetQuery.Tag?

        public init(dataset: String, resource: String, tag: CloudflareContracts23.Accounts.Observability.Config.Effective.Request.GetQuery.Tag? = nil) {
            self.dataset = dataset
            self.resource = resource
            self.tag = tag
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Config.Effective {
    public enum Reply {}
}

extension CloudflareContracts23.Accounts.Observability.Config.Effective.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: CloudflareContracts23.Accounts.Observability.Config.Effective.Reply.Get.Result
        public let success: CloudflareContracts23.Accounts.Observability.Config.Effective.Reply.Get.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: CloudflareContracts23.Accounts.Observability.Config.Effective.Reply.Get.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: CloudflareContracts23.Accounts.Observability.Config.Effective.Reply.Get.Result,
            success: CloudflareContracts23.Accounts.Observability.Config.Effective.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Config.Effective.Request.GetQuery.Tag {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Cloudflare.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension CloudflareContracts23.Accounts.Observability.Config.Effective.Request.GetQuery {
    public indirect enum Tag: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension CloudflareContracts23.Accounts.Observability.Config.Effective.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var value: Cloudflare.Value2

        public init(source: String, value: Cloudflare.Value2) {
            self.source = source
            self.value = value
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Config.Effective.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enabled: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var value: Bool

        public init(source: String, value: Bool) {
            self.source = source
            self.value = value
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Config.Effective.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeadSamplingRate: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var value: Double

        public init(source: String, value: Double) {
            self.source = source
            self.value = value
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Config.Effective.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendTo: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var value: [Cloudflare.SendTo]

        public init(source: String, value: [Cloudflare.SendTo]) {
            self.source = source
            self.value = value
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Config.Effective.Reply.Get.Success {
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

extension CloudflareContracts23.Accounts.Observability.Config.Effective.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var config: CloudflareContracts23.Accounts.Observability.Config.Effective.Reply.Get.Result.Config
        public var dataset: String
        public var enabled: CloudflareContracts23.Accounts.Observability.Config.Effective.Reply.Get.Result.Enabled
        public var headSamplingRate: CloudflareContracts23.Accounts.Observability.Config.Effective.Reply.Get.Result.HeadSamplingRate
        public var resource: String
        public var sendTo: CloudflareContracts23.Accounts.Observability.Config.Effective.Reply.Get.Result.SendTo

        public init(
            config: CloudflareContracts23.Accounts.Observability.Config.Effective.Reply.Get.Result.Config,
            dataset: String,
            enabled: CloudflareContracts23.Accounts.Observability.Config.Effective.Reply.Get.Result.Enabled,
            headSamplingRate: CloudflareContracts23.Accounts.Observability.Config.Effective.Reply.Get.Result.HeadSamplingRate,
            resource: String,
            sendTo: CloudflareContracts23.Accounts.Observability.Config.Effective.Reply.Get.Result.SendTo
        ) {
            self.config = config
            self.dataset = dataset
            self.enabled = enabled
            self.headSamplingRate = headSamplingRate
            self.resource = resource
            self.sendTo = sendTo
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Config.Effective.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts23.Accounts.Observability {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            var datasets: CloudflareContracts23.Accounts.Observability.Config.Datasets { get }
            var effective: CloudflareContracts23.Accounts.Observability.Config.Effective { get }
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Observability.Config.Reply.Get
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Config: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Observability.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "observability/config"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts23.Accounts.Observability.Config.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts23.Accounts.Observability.Config.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Observability.Config {
    public enum Reply {}
}

extension CloudflareContracts23.Accounts.Observability.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: CloudflareContracts23.Accounts.Observability.Config.Reply.Get.Result
        public let success: CloudflareContracts23.Accounts.Observability.Config.Reply.Get.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: CloudflareContracts23.Accounts.Observability.Config.Reply.Get.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: CloudflareContracts23.Accounts.Observability.Config.Reply.Get.Result,
            success: CloudflareContracts23.Accounts.Observability.Config.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Config.Reply.Get.Success {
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

extension CloudflareContracts23.Accounts.Observability.Config.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var datasets: [Cloudflare.Datasets]

        public init(datasets: [Cloudflare.Datasets]) {
            self.datasets = datasets
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Config.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
