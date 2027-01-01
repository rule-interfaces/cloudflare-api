public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Coder
public import Domain
public import Form
import Form_Domain
import Form_IETF_RFC_3339
import Form_IETF_RFC_6570
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_6570
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_Domain
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_6570
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts42.Zones.TokenValidation.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func create(
                zoneId: String,
                _ request: [Cloudflare.ApiShieldCreateSingleRuleRequest]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Reply.Create
            func update(
                zoneId: String,
                _ request: [CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Request.UpdateBody]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Reply.Update
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Bulk: HTTP.Interface {}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "token_validation/rules/bulk"
        HTTP.Body.json([Cloudflare.ApiShieldCreateSingleRuleRequest].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "token_validation/rules/bulk"
        HTTP.Body.json([CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Request.UpdateBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Bulk {
    public enum Request {}
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBody: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var action: CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Request.UpdateBody.Action?
        public var description: String?
        public var enabled: Bool?
        public var expression: String?
        public var selector: Cloudflare.ApiShieldSelector?
        public var title: String?
        public var position: Cloudflare.ApiShieldPosition?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            action: CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Request.UpdateBody.Action? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            expression: String? = nil,
            selector: Cloudflare.ApiShieldSelector? = nil,
            title: String? = nil,
            position: Cloudflare.ApiShieldPosition? = nil
        ) {
            self.id = id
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

extension CloudflareContracts42.Zones.TokenValidation.Rules.Bulk {
    public enum Reply {}
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Reply.Create.Success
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
            success: CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Reply.Create.Success,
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

extension CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Reply.Update.Success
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
            success: CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Reply.Update.Success,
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

extension CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Reply.Create.Success {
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

extension CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Request.UpdateBody.Action {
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

extension CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Request.UpdateBody {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case block
        case other(String)
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Reply.Update.Success {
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

extension CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func create(
                zoneId: String,
                _ query: CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Request.CreateQuery,
                _ request: CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply.Create
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Preview: HTTP.Interface {}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "token_validation/rules/preview"
        HTTP.Query.form(CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Request.CreateQuery.self)
        HTTP.Body.json(CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Preview {
    public enum Request {}
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var state: [CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Request.CreateQuery.State]?
        public var host: [Coder::Coder.Text<Domain::Domain>]?
        public var hostname: [Coder::Coder.Text<Domain::Domain>]?
        public var method: [CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Request.CreateQuery.Method]?
        public var endpoint: [Coder::Coder.Text<IETF.RFC.`6570`.Template>]?

        public init(
            perPage: Int64? = nil,
            page: Int64? = nil,
            state: [CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Request.CreateQuery.State]? = nil,
            host: [Coder::Coder.Text<Domain::Domain>]? = nil,
            hostname: [Coder::Coder.Text<Domain::Domain>]? = nil,
            method: [CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Request.CreateQuery.Method]? = nil,
            endpoint: [Coder::Coder.Text<IETF.RFC.`6570`.Template>]? = nil
        ) {
            self.perPage = perPage
            self.page = page
            self.state = state
            self.host = host
            self.hostname = hostname
            self.method = method
            self.endpoint = endpoint
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var exclude: [Cloudflare.ApiShieldSelectorExclude]?
        public var include: [Cloudflare.ApiShieldSelectorInclude]?

        public init(exclude: [Cloudflare.ApiShieldSelectorExclude]? = nil, include: [Cloudflare.ApiShieldSelectorInclude]? = nil) {
            self.exclude = exclude
            self.include = include
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Preview {
    public enum Reply {}
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply.Create.Success
        public var result: CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply.Create.Result
        public var resultInfo: Cloudflare.ResultInfo?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            result: CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply.Create.Result,
            resultInfo: Cloudflare.ResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply.Create.Success,
            result: CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply.Create.Result,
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

extension CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Request.CreateQuery.State {
    public var description: String { rawValue }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Request.CreateQuery.Method {
    public var description: String { rawValue }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Request.CreateQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case included
        case excluded
        case ignored
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Request.CreateQuery {
    public enum Method: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
        case head = "HEAD"
        case options = "OPTIONS"
        case put = "PUT"
        case delete = "DELETE"
        case connect = "CONNECT"
        case patch = "PATCH"
        case trace = "TRACE"
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply.Create.Success {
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

extension CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply.Create.Result.Operations.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "HEAD": .head
            case "OPTIONS": .options
            case "PUT": .put
            case "DELETE": .delete
            case "CONNECT": .connect
            case "PATCH": .patch
            case "TRACE": .trace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .head: "HEAD"
        case .options: "OPTIONS"
        case .put: "PUT"
        case .delete: "DELETE"
        case .connect: "CONNECT"
        case .patch: "PATCH"
        case .trace: "TRACE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply.Create.Result.Operations.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "included": .included
            case "excluded": .excluded
            case "ignored": .ignored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .included: "included"
        case .excluded: "excluded"
        case .ignored: "ignored"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply.Create.Result.Operations {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case head
        case options
        case put
        case delete
        case connect
        case patch
        case trace
        case other(String)
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply.Create.Result.Operations {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case included
        case excluded
        case ignored
        case other(String)
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply.Create.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Operations: Hashable, Sendable, JSON.Coded {
        public var endpoint: Coder::Coder.Text<IETF.RFC.`6570`.Template>?
        public var host: Coder::Coder.Text<Domain::Domain>?
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var method: CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply.Create.Result.Operations.Method?
        public var operationId: String?
        public var state: CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply.Create.Result.Operations.State?

        public init(
            endpoint: Coder::Coder.Text<IETF.RFC.`6570`.Template>? = nil,
            host: Coder::Coder.Text<Domain::Domain>? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            method: CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply.Create.Result.Operations.Method? = nil,
            operationId: String? = nil,
            state: CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply.Create.Result.Operations.State? = nil
        ) {
            self.endpoint = endpoint
            self.host = host
            self.lastUpdated = lastUpdated
            self.method = method
            self.operationId = operationId
            self.state = state
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var availableHosts: [Coder::Coder.Text<Domain::Domain>]?
        public var excluded: Int64?
        public var ignored: Int64?
        public var included: Int64?
        public var operations: [CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply.Create.Result.Operations]?
        public var selectedHosts: [Coder::Coder.Text<Domain::Domain>]?
        public var total: Int64?

        public init(
            availableHosts: [Coder::Coder.Text<Domain::Domain>]? = nil,
            excluded: Int64? = nil,
            ignored: Int64? = nil,
            included: Int64? = nil,
            operations: [CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply.Create.Result.Operations]? = nil,
            selectedHosts: [Coder::Coder.Text<Domain::Domain>]? = nil,
            total: Int64? = nil
        ) {
            self.availableHosts = availableHosts
            self.excluded = excluded
            self.ignored = ignored
            self.included = included
            self.operations = operations
            self.selectedHosts = selectedHosts
            self.total = total
        }
    }
}
