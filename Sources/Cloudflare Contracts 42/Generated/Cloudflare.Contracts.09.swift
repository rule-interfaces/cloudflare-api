public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Coder
public import Domain
public import Form
import Form_Domain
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
import JSON_Domain
public import JSON_Macros

extension CloudflareContracts42.Zones.TokenValidation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var bulk: CloudflareContracts42.Zones.TokenValidation.Rules.Bulk { get }
            var preview: CloudflareContracts42.Zones.TokenValidation.Rules.Preview { get }
            func list(
                zoneId: String,
                _ query: CloudflareContracts42.Zones.TokenValidation.Rules.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Rules.Reply.List
            func create(
                zoneId: String,
                _ request: CloudflareContracts42.Zones.TokenValidation.Rules.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Create
            func get(zoneId: String, ruleId: String) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Get
            func update(
                zoneId: String,
                ruleId: String,
                _ request: CloudflareContracts42.Zones.TokenValidation.Rules.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Update
            func delete(zoneId: String, ruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldApiResponseSingleObj
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules: HTTP.Interface {}

extension CloudflareContracts42.Zones.TokenValidation.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "token_validation/rules"
        HTTP.Query.form(CloudflareContracts42.Zones.TokenValidation.Rules.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Zones.TokenValidation.Rules.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Zones.TokenValidation.Rules.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "token_validation/rules"
        HTTP.Body.json(CloudflareContracts42.Zones.TokenValidation.Rules.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "token_validation/rules"
        \.ruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        HTTP.Segments.Except("client/v4/zones/{}/token_validation/rules/bulk")
        "client/v4/zones"
        \.zoneId
        "token_validation/rules"
        \.ruleId
        HTTP.Body.json(CloudflareContracts42.Zones.TokenValidation.Rules.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "token_validation/rules"
        \.ruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ApiShieldApiResponseSingleObj.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ApiShieldApiResponseSingleObj.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules {
    public enum Request {}
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var tokenConfiguration: [String]?
        public var action: CloudflareContracts42.Zones.TokenValidation.Rules.Request.ListQuery.Action?
        public var enabled: Bool?
        public var id: String?
        public var ruleId: String?
        public var host: Coder::Coder.Text<Domain::Domain>?
        public var hostname: Coder::Coder.Text<Domain::Domain>?

        public init(
            perPage: Int64? = nil,
            page: Int64? = nil,
            tokenConfiguration: [String]? = nil,
            action: CloudflareContracts42.Zones.TokenValidation.Rules.Request.ListQuery.Action? = nil,
            enabled: Bool? = nil,
            id: String? = nil,
            ruleId: String? = nil,
            host: Coder::Coder.Text<Domain::Domain>? = nil,
            hostname: Coder::Coder.Text<Domain::Domain>? = nil
        ) {
            self.perPage = perPage
            self.page = page
            self.tokenConfiguration = tokenConfiguration
            self.action = action
            self.enabled = enabled
            self.id = id
            self.ruleId = ruleId
            self.host = host
            self.hostname = hostname
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var action: CloudflareContracts42.Zones.TokenValidation.Rules.Request.Create.Action
        public var description: String
        public var enabled: Bool
        public var expression: String
        public var selector: Cloudflare.ApiShieldSelector
        public var title: String

        public init(
            action: CloudflareContracts42.Zones.TokenValidation.Rules.Request.Create.Action,
            description: String,
            enabled: Bool,
            expression: String,
            selector: Cloudflare.ApiShieldSelector,
            title: String
        ) {
            self.action = action
            self.description = description
            self.enabled = enabled
            self.expression = expression
            self.selector = selector
            self.title = title
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var action: CloudflareContracts42.Zones.TokenValidation.Rules.Request.Update.Action?
        public var description: String?
        public var enabled: Bool?
        public var expression: String?
        public var selector: Cloudflare.ApiShieldSelector?
        public var title: String?
        public var position: Cloudflare.ApiShieldPosition?

        public init(
            action: CloudflareContracts42.Zones.TokenValidation.Rules.Request.Update.Action? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            expression: String? = nil,
            selector: Cloudflare.ApiShieldSelector? = nil,
            title: String? = nil,
            position: Cloudflare.ApiShieldPosition? = nil
        ) {
            self.action = action
            self.description = description
            self.enabled = enabled
            self.expression = expression
            self.selector = selector
            self.title = title
            self.position = position
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules {
    public enum Reply {}
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts42.Zones.TokenValidation.Rules.Reply.List.Success
        public var result: [Cloudflare.ApiShieldRule]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.ApiShieldRule], resultInfo: Cloudflare.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts42.Zones.TokenValidation.Rules.Reply.List.Success,
            result: [Cloudflare.ApiShieldRule],
            resultInfo: Cloudflare.ResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Create.Success
        public var result: Cloudflare.ApiShieldRule

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldRule) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Create.Success, result: Cloudflare.ApiShieldRule) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Get.Success
        public var result: Cloudflare.ApiShieldRule

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldRule) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Get.Success, result: Cloudflare.ApiShieldRule) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Update.Success
        public var result: Cloudflare.ApiShieldRule

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldRule) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Update.Success, result: Cloudflare.ApiShieldRule) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Request.ListQuery.Action {
    public var description: String { rawValue }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Request.ListQuery {
    public enum Action: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case log
        case block
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Reply.List.Success {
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

extension CloudflareContracts42.Zones.TokenValidation.Rules.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Request.Create.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "log": .log
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .log: "log"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Request.Create {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case block
        case other(String)
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Create.Success {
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

extension CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Get.Success {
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

extension CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Request.Update.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "log": .log
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .log: "log"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Request.Update {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case block
        case other(String)
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Update.Success {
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

extension CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
