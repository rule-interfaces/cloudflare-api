public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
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

extension CloudflareContracts16.Accounts.Challenges {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Widgets: Widgets.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts16.Accounts.Challenges.Widgets.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Challenges.Widgets.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts16.Accounts.Challenges.Widgets.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Challenges.Widgets.Reply.Create
            func get(accountId: String, sitekey: String) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Challenges.Widgets.Reply.Get
            func replace(
                accountId: String,
                sitekey: String,
                _ request: CloudflareContracts16.Accounts.Challenges.Widgets.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Challenges.Widgets.Reply.Replace
            func delete(accountId: String, sitekey: String) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Challenges.Widgets.Reply.Delete
            func rotateSecret(
                accountId: String,
                sitekey: String,
                _ request: CloudflareContracts16.Accounts.Challenges.Widgets.Request.RotateSecret
            ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Challenges.Widgets.Reply.RotateSecret
        }
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Challenges.Widgets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "challenges/widgets"
        HTTP.Query.form(CloudflareContracts16.Accounts.Challenges.Widgets.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Challenges.Widgets.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Challenges.Widgets.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "challenges/widgets"
        HTTP.Body.json(CloudflareContracts16.Accounts.Challenges.Widgets.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Challenges.Widgets.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Challenges.Widgets.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "challenges/widgets"
        \.sitekey
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Challenges.Widgets.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Challenges.Widgets.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "challenges/widgets"
        \.sitekey
        HTTP.Body.json(CloudflareContracts16.Accounts.Challenges.Widgets.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Challenges.Widgets.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Challenges.Widgets.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "challenges/widgets"
        \.sitekey
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Challenges.Widgets.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Challenges.Widgets.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.RotateSecret: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "challenges/widgets"
        \.sitekey
        "rotate_secret"
        HTTP.Body.json(CloudflareContracts16.Accounts.Challenges.Widgets.Request.RotateSecret.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Challenges.Widgets.Reply.RotateSecret.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Challenges.Widgets.Reply.RotateSecret.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets {
    public enum Request {}
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var order: CloudflareContracts16.Accounts.Challenges.Widgets.Request.ListQuery.Order?
        public var direction: CloudflareContracts16.Accounts.Challenges.Widgets.Request.ListQuery.Direction?
        public var filter: String?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts16.Accounts.Challenges.Widgets.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts16.Accounts.Challenges.Widgets.Request.ListQuery.Direction? = nil,
            filter: String? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.order = order
            self.direction = direction
            self.filter = filter
        }
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domains: [String]
        public var mode: CloudflareContracts16.Accounts.Challenges.Widgets.Request.Create.Mode
        public var name: String
        public var botFightMode: Bool?
        public var clearanceLevel: CloudflareContracts16.Accounts.Challenges.Widgets.Request.Create.ClearanceLevel?
        public var ephemeralId: Bool?
        public var offlabel: Bool?
        public var region: CloudflareContracts16.Accounts.Challenges.Widgets.Request.Create.Region?

        public init(
            domains: [String],
            mode: CloudflareContracts16.Accounts.Challenges.Widgets.Request.Create.Mode,
            name: String,
            botFightMode: Bool? = nil,
            clearanceLevel: CloudflareContracts16.Accounts.Challenges.Widgets.Request.Create.ClearanceLevel? = nil,
            ephemeralId: Bool? = nil,
            offlabel: Bool? = nil,
            region: CloudflareContracts16.Accounts.Challenges.Widgets.Request.Create.Region? = nil
        ) {
            self.domains = domains
            self.mode = mode
            self.name = name
            self.botFightMode = botFightMode
            self.clearanceLevel = clearanceLevel
            self.ephemeralId = ephemeralId
            self.offlabel = offlabel
            self.region = region
        }
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var domains: [String]
        public var mode: CloudflareContracts16.Accounts.Challenges.Widgets.Request.Replace.Mode
        public var name: String
        public var botFightMode: Bool?
        public var clearanceLevel: CloudflareContracts16.Accounts.Challenges.Widgets.Request.Replace.ClearanceLevel?
        public var ephemeralId: Bool?
        public var offlabel: Bool?

        public init(
            domains: [String],
            mode: CloudflareContracts16.Accounts.Challenges.Widgets.Request.Replace.Mode,
            name: String,
            botFightMode: Bool? = nil,
            clearanceLevel: CloudflareContracts16.Accounts.Challenges.Widgets.Request.Replace.ClearanceLevel? = nil,
            ephemeralId: Bool? = nil,
            offlabel: Bool? = nil
        ) {
            self.domains = domains
            self.mode = mode
            self.name = name
            self.botFightMode = botFightMode
            self.clearanceLevel = clearanceLevel
            self.ephemeralId = ephemeralId
            self.offlabel = offlabel
        }
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateSecret: Hashable, Sendable, JSON.Coded {
        public var invalidateImmediately: Bool?

        public init(invalidateImmediately: Bool? = nil) {
            self.invalidateImmediately = invalidateImmediately
        }
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets {
    public enum Reply {}
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var success: Bool
        public var resultInfo: Cloudflare.TurnstileResultInfo?
        public var result: [Cloudflare.TurnstileWidgetList]?

        public init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Bool,
            resultInfo: Cloudflare.TurnstileResultInfo? = nil,
            result: [Cloudflare.TurnstileWidgetList]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var success: Bool
        public var resultInfo: Cloudflare.TurnstileResultInfo?
        public var result: Cloudflare.TurnstileWidgetDetail?

        public init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Bool,
            resultInfo: Cloudflare.TurnstileResultInfo? = nil,
            result: Cloudflare.TurnstileWidgetDetail? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var success: Bool
        public var result: Cloudflare.TurnstileWidgetDetail?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Bool, result: Cloudflare.TurnstileWidgetDetail? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var success: Bool
        public var result: Cloudflare.TurnstileWidgetDetail?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Bool, result: Cloudflare.TurnstileWidgetDetail? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var success: Bool
        public var result: Cloudflare.TurnstileWidgetDetail?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Bool, result: Cloudflare.TurnstileWidgetDetail? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateSecret: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var success: Bool
        public var result: Cloudflare.TurnstileWidgetDetail?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Bool, result: Cloudflare.TurnstileWidgetDetail? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id
        case sitekey
        case name
        case createdOn = "created_on"
        case modifiedOn = "modified_on"
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Request.Create.ClearanceLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no_clearance": .noClearance
            case "jschallenge": .jschallenge
            case "managed": .managed
            case "interactive": .interactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noClearance: "no_clearance"
        case .jschallenge: "jschallenge"
        case .managed: "managed"
        case .interactive: "interactive"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Request.Create.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "non-interactive": .nonInteractive
            case "invisible": .invisible
            case "managed": .managed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nonInteractive: "non-interactive"
        case .invisible: "invisible"
        case .managed: "managed"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Request.Create.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "world": .world
            case "china": .china
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .world: "world"
        case .china: "china"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Request.Create {
    public enum ClearanceLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noClearance
        case jschallenge
        case managed
        case interactive
        case other(String)
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Request.Create {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nonInteractive
        case invisible
        case managed
        case other(String)
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Request.Create {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case world
        case china
        case other(String)
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Request.Replace.ClearanceLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no_clearance": .noClearance
            case "jschallenge": .jschallenge
            case "managed": .managed
            case "interactive": .interactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noClearance: "no_clearance"
        case .jschallenge: "jschallenge"
        case .managed: "managed"
        case .interactive: "interactive"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Request.Replace.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "non-interactive": .nonInteractive
            case "invisible": .invisible
            case "managed": .managed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nonInteractive: "non-interactive"
        case .invisible: "invisible"
        case .managed: "managed"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Request.Replace {
    public enum ClearanceLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noClearance
        case jschallenge
        case managed
        case interactive
        case other(String)
    }
}

extension CloudflareContracts16.Accounts.Challenges.Widgets.Request.Replace {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nonInteractive
        case invisible
        case managed
        case other(String)
    }
}
