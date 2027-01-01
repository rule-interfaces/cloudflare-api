public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts27.Accounts.SecurityCenter.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Classification: Classification.Interface, Sendable {
        public protocol Interface {
            func update(
                accountId: String,
                issueId: String,
                _ request: CloudflareContracts27.Accounts.SecurityCenter.Insights.Classification.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterApiResponseSingle
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Classification: HTTP.Interface {}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Classification.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "security-center/insights"
        \.issueId
        "classification"
        HTTP.Body.json(CloudflareContracts27.Accounts.SecurityCenter.Insights.Classification.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecurityCenterApiResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecurityCenterApiResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Classification {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Classification.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var classification: CloudflareContracts27.Accounts.SecurityCenter.Insights.Classification.Request.Update.Classification?
        public var rationale: String?

        public init(classification: CloudflareContracts27.Accounts.SecurityCenter.Insights.Classification.Request.Update.Classification? = nil, rationale: String? = nil) {
            self.classification = classification
            self.rationale = rationale
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Classification.Request.Update.Classification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "false_positive": .falsePositive
            case "accept_risk": .acceptRisk
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .falsePositive: "false_positive"
        case .acceptRisk: "accept_risk"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Classification.Request.Update {
    public enum Classification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case falsePositive
        case acceptRisk
        case other
        case otherValue(String)
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Context: Context.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, issueId: String) async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.SecurityCenter.Insights.Context.Reply.Get
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Context: HTTP.Interface {}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Context.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "security-center/insights"
        \.issueId
        "context"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts27.Accounts.SecurityCenter.Insights.Context.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts27.Accounts.SecurityCenter.Insights.Context.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Context {
    public enum Reply {}
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Context.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts27.Accounts.SecurityCenter.Insights.Context.Reply.Get.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts27.Accounts.SecurityCenter.Insights.Context.Reply.Get.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Context.Reply.Get.Success {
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

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Context.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dismiss: Dismiss.Interface, Sendable {
        public protocol Interface {
            func replace(
                accountId: String,
                issueId: String,
                _ request: CloudflareContracts27.Accounts.SecurityCenter.Insights.Dismiss.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterApiResponseSingle
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Dismiss: HTTP.Interface {}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Dismiss.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "security-center/insights"
        \.issueId
        "dismiss"
        HTTP.Body.json(CloudflareContracts27.Accounts.SecurityCenter.Insights.Dismiss.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecurityCenterApiResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecurityCenterApiResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Dismiss {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.Dismiss.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var dismiss: Bool?

        public init(dismiss: Bool? = nil) {
            self.dismiss = dismiss
        }
    }
}
