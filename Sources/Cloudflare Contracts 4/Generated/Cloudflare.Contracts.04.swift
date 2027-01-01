public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.LegalResponse {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccessCheck: AccessCheck.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.LegalResponse.AccessCheck.Reply.Get
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.LegalResponse.AccessCheck: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.LegalResponse.AccessCheck.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/requests/legal-response/access-check"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.LegalResponse.AccessCheck.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.LegalResponse.AccessCheck.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.LegalResponse.AccessCheck {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.LegalResponse.AccessCheck.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [String]
        public var messages: [String]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.LegalResponse.AccessCheck.Reply.Get.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.LegalResponse.AccessCheck.Reply.Get.Success

        public init(errors: [String], messages: [String], result: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.LegalResponse.AccessCheck.Reply.Get.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [String],
            messages: [String],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.LegalResponse.AccessCheck.Reply.Get.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.LegalResponse.AccessCheck.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.LegalResponse.AccessCheck.Reply.Get.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.LegalResponse.AccessCheck.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var allowed: Bool

        public init(allowed: Bool) {
            self.allowed = allowed
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.LegalResponse.AccessCheck.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LegalResponse: LegalResponse.Interface, Sendable {
        public protocol Interface {
            var accessCheck: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.LegalResponse.AccessCheck { get }
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.LegalResponse: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Constants: Constants.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, projectType: String) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Constants.Reply.Get
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Constants: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Constants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/requests"
        \.projectType
        "constants"
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Constants {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Constants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var properties: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Constants.Reply.Get.Properties
        public var type: String

        public init(properties: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Constants.Reply.Get.Properties, type: String) {
            self.properties = properties
            self.type = type
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Constants.Reply.Get.Properties.Result.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriorityTokenSurcharge: Hashable, Sendable, JSON.Coded {
        @Named("additionalProperties")
        public var additionalProperties: Cloudflare.Items
        public var type: String

        public init(additionalProperties: Cloudflare.Items, type: String) {
            self.additionalProperties = additionalProperties
            self.type = type
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Constants.Reply.Get.Properties.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var priority: Cloudflare.GetAttackerListReply
        public var priorityTokenSurcharge: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Constants.Reply.Get.Properties.Result.Properties.PriorityTokenSurcharge
        public var status: Cloudflare.GetAttackerListReply
        public var tlp: Cloudflare.GetAttackerListReply

        public init(
            priority: Cloudflare.GetAttackerListReply,
            priorityTokenSurcharge: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Constants.Reply.Get.Properties.Result.Properties.PriorityTokenSurcharge,
            status: Cloudflare.GetAttackerListReply,
            tlp: Cloudflare.GetAttackerListReply
        ) {
            self.priority = priority
            self.priorityTokenSurcharge = priorityTokenSurcharge
            self.status = status
            self.tlp = tlp
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Constants.Reply.Get.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var properties: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Constants.Reply.Get.Properties.Result.Properties
        public var type: String

        public init(properties: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Constants.Reply.Get.Properties.Result.Properties, type: String) {
            self.properties = properties
            self.type = type
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Constants.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Constants.Reply.Get.Properties.Result
        public var success: Cloudflare.Items

        public init(result: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Constants.Reply.Get.Properties.Result, success: Cloudflare.Items) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                projectType: String,
                _ query: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/requests"
        \.projectType
        "metadata"
        HTTP.Query.form(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var requestType: String?
        public var country: String?

        public init(requestType: String? = nil, country: String? = nil) {
            self.requestType = requestType
            self.country = country
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: [CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data]
        public var success: Bool

        public init(data: [CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data], success: Bool) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.DefaultValue {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.Validation.RequiredWhen.List {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.Validation.RequiredWhen {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.Validation.RequiredWhen.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .list(let value): try JSON.Array(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.Validation.RequiredWhen.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.Validation.RequiredWhen {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.Validation.VisibleWhen.List {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.Validation.VisibleWhen {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.Validation.VisibleWhen.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .list(let value): try JSON.Array(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.Validation.VisibleWhen.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.Validation.VisibleWhen {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.Validation {
    public enum RequiredWhen: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case list([CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.Validation.RequiredWhen.List])
        case other(JSON)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.Validation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Visibility: Hashable, Sendable, JSON.Coded {
        public var excludeCountries: [String]?
        public var includeRequestTypes: [String]?

        public init(excludeCountries: [String]? = nil, includeRequestTypes: [String]? = nil) {
            self.excludeCountries = excludeCountries
            self.includeRequestTypes = includeRequestTypes
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.Validation {
    public enum VisibleWhen: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case list([CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.Validation.VisibleWhen.List])
        case other(JSON)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data {
    public enum DefaultValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Validation: Hashable, Sendable, JSON.Coded {
        public var max: Double?
        @Named("maxLength")
        public var maxLength: Double?
        public var min: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?
        @Named("requiredWhen")
        public var requiredWhen: [String: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.Validation.RequiredWhen]?
        public var visibility: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.Validation.Visibility?
        @Named("visibleWhen")
        public var visibleWhen: [String: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.Validation.VisibleWhen]?

        public init(
            max: Double? = nil,
            maxLength: Double? = nil,
            min: Double? = nil,
            minLength: Double? = nil,
            pattern: String? = nil,
            requiredWhen: [String: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.Validation.RequiredWhen]? = nil,
            visibility: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.Validation.Visibility? = nil,
            visibleWhen: [String: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.Validation.VisibleWhen]? = nil
        ) {
            self.max = max
            self.maxLength = maxLength
            self.min = min
            self.minLength = minLength
            self.pattern = pattern
            self.requiredWhen = requiredWhen
            self.visibility = visibility
            self.visibleWhen = visibleWhen
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var created: String
        @Named("displayOrder")
        public var displayOrder: Double
        @Named("fieldLabel")
        public var fieldLabel: String
        @Named("fieldName")
        public var fieldName: String
        @Named("fieldType")
        public var fieldType: String
        public var id: String
        @Named("projectType")
        public var projectType: String
        public var `public`: Bool
        public var required: Bool
        public var updated: String
        @Named("defaultValue")
        public var defaultValue: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.DefaultValue?
        public var description: String?
        public var options: [String]?
        @Named("sectionID")
        public var sectionId: String?
        @Named("sectionLabel")
        public var sectionLabel: String?
        public var validation: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.Validation?

        public init(
            created: String,
            displayOrder: Double,
            fieldLabel: String,
            fieldName: String,
            fieldType: String,
            id: String,
            projectType: String,
            public: Bool,
            required: Bool,
            updated: String,
            defaultValue: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.DefaultValue? = nil,
            description: String? = nil,
            options: [String]? = nil,
            sectionId: String? = nil,
            sectionLabel: String? = nil,
            validation: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get.Data.Validation? = nil
        ) {
            self.created = created
            self.displayOrder = displayOrder
            self.fieldLabel = fieldLabel
            self.fieldName = fieldName
            self.fieldType = fieldType
            self.id = id
            self.projectType = projectType
            self.`public` = `public`
            self.required = required
            self.updated = updated
            self.defaultValue = defaultValue
            self.description = description
            self.options = options
            self.sectionId = sectionId
            self.sectionLabel = sectionLabel
            self.validation = validation
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Quota: Quota.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, projectType: String) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Quota.Reply.Get
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Quota: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Quota.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/requests"
        \.projectType
        "quota"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Quota.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Quota.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Quota {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Quota.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Quota.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Quota.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Quota.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var anniversaryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var annualAllocation: Int64
        public var annualRemaining: Int64
        public var annualUsed: Int64
        public var quarterEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var quarterStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var quota: Int64
        public var remaining: Int64
        public var used: Int64

        public init(
            anniversaryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            annualAllocation: Int64,
            annualRemaining: Int64,
            annualUsed: Int64,
            quarterEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            quarterStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            quota: Int64,
            remaining: Int64,
            used: Int64
        ) {
            self.anniversaryDate = anniversaryDate
            self.annualAllocation = annualAllocation
            self.annualRemaining = annualRemaining
            self.annualUsed = annualUsed
            self.quarterEnd = quarterEnd
            self.quarterStart = quarterStart
            self.quota = quota
            self.remaining = remaining
            self.used = used
        }
    }
}
