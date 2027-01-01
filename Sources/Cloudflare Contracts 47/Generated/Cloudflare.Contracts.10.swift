public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schema: Schema.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema.Reply.Get
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules/structured/schema"
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema {
    public enum Reply {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var arrays: [CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema.Reply.Get.Arrays]
        public var headers: Cloudflare.Headers
        public var operators: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema.Reply.Get.Operators
        public var scalars: [CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema.Reply.Get.Scalars]
        public var stringArrays: [CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema.Reply.Get.StringArrays]
        public var structs: [Cloudflare.Headers]

        public init(
            arrays: [CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema.Reply.Get.Arrays],
            headers: Cloudflare.Headers,
            operators: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema.Reply.Get.Operators,
            scalars: [CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema.Reply.Get.Scalars],
            stringArrays: [CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema.Reply.Get.StringArrays],
            structs: [Cloudflare.Headers]
        ) {
            self.arrays = arrays
            self.headers = headers
            self.operators = operators
            self.scalars = scalars
            self.stringArrays = stringArrays
            self.structs = structs
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema.Reply.Get.Scalars.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "integer": .integer
            case "float": .float
            case "boolean": .boolean
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .integer: "integer"
        case .float: "float"
        case .boolean: "boolean"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema.Reply.Get.Scalars {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case integer
        case float
        case boolean
        case other(String)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Arrays: Hashable, Sendable, JSON.Coded {
        public var counter: String
        public var fields: [Cloudflare.Fields]
        public var path: String

        public init(counter: String, fields: [Cloudflare.Fields], path: String) {
            self.counter = counter
            self.fields = fields
            self.path = path
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Operators: Hashable, Sendable, JSON.Coded {
        public var boolean: [String]
        public var float: [String]
        public var integer: [String]
        public var string: [String]

        public init(boolean: [String], float: [String], integer: [String], string: [String]) {
            self.boolean = boolean
            self.float = float
            self.integer = integer
            self.string = string
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scalars: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var type: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema.Reply.Get.Scalars.TypeValue

        public init(path: String, type: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema.Reply.Get.Scalars.TypeValue) {
            self.path = path
            self.type = type
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StringArrays: Hashable, Sendable, JSON.Coded {
        public var counter: String
        public var path: String

        public init(counter: String, path: String) {
            self.counter = counter
            self.path = path
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Validate.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneEmailRuleValidationResponse
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Validate: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Validate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules/structured/validate"
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Validate.Request.Create.self)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Validate {
    public enum Request {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Validate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var condition: Cloudflare.CloudforceOneEmailRuleConditionGroup
        public var name: String
        public var description: String?
        public var enabled: Bool?
        public var existingRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var meta: [Cloudflare.CloudforceOneMetaInputEntry]?
        public var status: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Validate.Request.Create.Status?
        public var strings: [Cloudflare.Strings]?

        public init(
            condition: Cloudflare.CloudforceOneEmailRuleConditionGroup,
            name: String,
            description: String? = nil,
            enabled: Bool? = nil,
            existingRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            meta: [Cloudflare.CloudforceOneMetaInputEntry]? = nil,
            status: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Validate.Request.Create.Status? = nil,
            strings: [Cloudflare.Strings]? = nil
        ) {
            self.condition = condition
            self.name = name
            self.description = description
            self.enabled = enabled
            self.existingRuleId = existingRuleId
            self.meta = meta
            self.status = status
            self.strings = strings
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Validate.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "silent": .silent
            case "blocking": .blocking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .silent: "silent"
        case .blocking: "blocking"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Validate.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case silent
        case blocking
        case other(String)
    }
}
