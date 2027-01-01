public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts23.Accounts.Mnm.VpcFlows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmVpcFlowsSingleResponse
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.VpcFlows.Token: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Mnm.VpcFlows.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "mnm/vpc-flows/token"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicVisibilityMnmMnmVpcFlowsSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicVisibilityMnmMnmVpcFlowsSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Mnm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VpcFlows: VpcFlows.Interface, Sendable {
        public protocol Interface {
            var token: CloudflareContracts23.Accounts.Mnm.VpcFlows.Token { get }
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.VpcFlows: HTTP.Interface {}

extension CloudflareContracts23.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mnm: Mnm.Interface, Sendable {
        public protocol Interface {
            var config: CloudflareContracts23.Accounts.Mnm.Config { get }
            var rules: CloudflareContracts23.Accounts.Mnm.Rules { get }
            var vpcFlows: CloudflareContracts23.Accounts.Mnm.VpcFlows { get }
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm: HTTP.Interface {}

extension CloudflareContracts23.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Monetization: Monetization.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationEligibilityResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts23.Accounts.Monetization.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationAccountEligibilityCheckResponse
        }
    }
}

extension CloudflareContracts23.Accounts.Monetization: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Monetization.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "monetization"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MonetizationMonetizationEligibilityResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MonetizationMonetizationEligibilityResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Monetization.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "monetization"
        HTTP.Body.json(CloudflareContracts23.Accounts.Monetization.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MonetizationMonetizationAccountEligibilityCheckResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MonetizationMonetizationAccountEligibilityCheckResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Monetization {
    public enum Request {}
}

extension CloudflareContracts23.Accounts.Monetization.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("acceptedTermsOfService")
        public let acceptedTermsOfService: CloudflareContracts23.Accounts.Monetization.Request.Create.AcceptedTermsOfService

        public init() {
            self.acceptedTermsOfService = .`true`
        }

        private init(acceptedTermsOfService: CloudflareContracts23.Accounts.Monetization.Request.Create.AcceptedTermsOfService) {
            self.acceptedTermsOfService = acceptedTermsOfService
        }
    }
}

extension CloudflareContracts23.Accounts.Monetization.Request.Create.AcceptedTermsOfService {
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

extension CloudflareContracts23.Accounts.Monetization.Request.Create {
    public enum AcceptedTermsOfService: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts23.Accounts.Moq.Relays {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, relayId: String) async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Moq.Relays.Tokens.Reply.Get
            func create(
                accountId: String,
                relayId: String,
                _ request: CloudflareContracts23.Accounts.Moq.Relays.Tokens.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Moq.Relays.Tokens.Reply.Create
            func delete(accountId: String, relayId: String, jti: String) async throws(Cloudflare.Failure) -> Cloudflare.MoqApiResponseCommon
        }
    }
}

extension CloudflareContracts23.Accounts.Moq.Relays.Tokens: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Moq.Relays.Tokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "moq/relays"
        \.relayId
        "tokens"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts23.Accounts.Moq.Relays.Tokens.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts23.Accounts.Moq.Relays.Tokens.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Moq.Relays.Tokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "moq/relays"
        \.relayId
        "tokens"
        HTTP.Body.json(CloudflareContracts23.Accounts.Moq.Relays.Tokens.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts23.Accounts.Moq.Relays.Tokens.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts23.Accounts.Moq.Relays.Tokens.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Moq.Relays.Tokens.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "moq/relays"
        \.relayId
        "tokens"
        \.jti
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MoqApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MoqApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Moq.Relays.Tokens {
    public enum Request {}
}

extension CloudflareContracts23.Accounts.Moq.Relays.Tokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var operations: [CloudflareContracts23.Accounts.Moq.Relays.Tokens.Request.Create.Operations]
        public var expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var label: String?

        public init(operations: [CloudflareContracts23.Accounts.Moq.Relays.Tokens.Request.Create.Operations], expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, label: String? = nil) {
            self.operations = operations
            self.expires = expires
            self.label = label
        }
    }
}

extension CloudflareContracts23.Accounts.Moq.Relays.Tokens {
    public enum Reply {}
}

extension CloudflareContracts23.Accounts.Moq.Relays.Tokens.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors4]
        public var messages: [Cloudflare.Errors4]
        public var success: Bool
        public var result: Cloudflare.MoqTokensEnvelope?

        public init(errors: [Cloudflare.Errors4], messages: [Cloudflare.Errors4], success: Bool, result: Cloudflare.MoqTokensEnvelope? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts23.Accounts.Moq.Relays.Tokens.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors4]
        public var messages: [Cloudflare.Errors4]
        public var success: Bool
        public var result: Cloudflare.MoqTokensEnvelope?

        public init(errors: [Cloudflare.Errors4], messages: [Cloudflare.Errors4], success: Bool, result: Cloudflare.MoqTokensEnvelope? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts23.Accounts.Moq.Relays.Tokens.Request.Create.Operations {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "publish": .publish
            case "subscribe": .subscribe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .publish: "publish"
        case .subscribe: "subscribe"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts23.Accounts.Moq.Relays.Tokens.Request.Create {
    public enum Operations: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case publish
        case subscribe
        case other(String)
    }
}
