public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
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

extension CloudflareContracts7.Accounts.Magic {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connectors: Connectors.Interface, Sendable {
        public protocol Interface {
            var interrupts: CloudflareContracts7.Accounts.Magic.Connectors.Interrupts { get }
            var telemetry: CloudflareContracts7.Accounts.Magic.Connectors.Telemetry { get }
            func list(accountId: String, _ query: CloudflareContracts7.Accounts.Magic.Connectors.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.MconnCustomerConnectorsListResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts7.Accounts.Magic.Connectors.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.MconnCustomerConnectorsCreateResponse
            func get(accountId: String, connectorId: String) async throws(Cloudflare.Failure) -> Cloudflare.MconnCustomerConnectorsGetResponse
            func replace(
                accountId: String,
                connectorId: String,
                _ request: CloudflareContracts7.Accounts.Magic.Connectors.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.MconnCustomerConnectorsUpdateResponse
            func update(
                accountId: String,
                connectorId: String,
                _ request: CloudflareContracts7.Accounts.Magic.Connectors.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.MconnCustomerConnectorsEditResponse
            func delete(accountId: String, connectorId: String) async throws(Cloudflare.Failure) -> Cloudflare.MconnCustomerConnectorsDeleteResponse
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.Connectors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/connectors"
        HTTP.Query.form(CloudflareContracts7.Accounts.Magic.Connectors.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MconnCustomerConnectorsListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MconnCustomerConnectorsListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/connectors"
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.Connectors.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MconnCustomerConnectorsCreateResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MconnCustomerConnectorsCreateResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/connectors"
        \.connectorId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MconnCustomerConnectorsGetResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MconnCustomerConnectorsGetResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "magic/connectors"
        \.connectorId
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.Connectors.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MconnCustomerConnectorsUpdateResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MconnCustomerConnectorsUpdateResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "magic/connectors"
        \.connectorId
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.Connectors.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MconnCustomerConnectorsEditResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MconnCustomerConnectorsEditResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/connectors"
        \.connectorId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MconnCustomerConnectorsDeleteResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MconnCustomerConnectorsDeleteResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors {
    public enum Request {}
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var deviceType: CloudflareContracts7.Accounts.Magic.Connectors.Request.ListQuery.DeviceType?

        public init(deviceType: CloudflareContracts7.Accounts.Magic.Connectors.Request.ListQuery.DeviceType? = nil) {
            self.deviceType = deviceType
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var device: Cloudflare.MconnCustomerDeviceOptions
        public var activated: Bool?
        public var interruptWindowDaysOfWeek: [CloudflareContracts7.Accounts.Magic.Connectors.Request.Create.InterruptWindowDaysOfWeek]?
        public var interruptWindowDurationHours: Int64?
        public var interruptWindowEmbargoDates: [String]?
        public var interruptWindowHourOfDay: Int64?
        public var notes: String?
        public var timezone: String?

        public init(
            device: Cloudflare.MconnCustomerDeviceOptions,
            activated: Bool? = nil,
            interruptWindowDaysOfWeek: [CloudflareContracts7.Accounts.Magic.Connectors.Request.Create.InterruptWindowDaysOfWeek]? = nil,
            interruptWindowDurationHours: Int64? = nil,
            interruptWindowEmbargoDates: [String]? = nil,
            interruptWindowHourOfDay: Int64? = nil,
            notes: String? = nil,
            timezone: String? = nil
        ) {
            self.device = device
            self.activated = activated
            self.interruptWindowDaysOfWeek = interruptWindowDaysOfWeek
            self.interruptWindowDurationHours = interruptWindowDurationHours
            self.interruptWindowEmbargoDates = interruptWindowEmbargoDates
            self.interruptWindowHourOfDay = interruptWindowHourOfDay
            self.notes = notes
            self.timezone = timezone
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var activated: Bool?
        public var interruptWindowDaysOfWeek: [CloudflareContracts7.Accounts.Magic.Connectors.Request.Replace.InterruptWindowDaysOfWeek]?
        public var interruptWindowDurationHours: Int64?
        public var interruptWindowEmbargoDates: [String]?
        public var interruptWindowHourOfDay: Int64?
        public var notes: String?
        public var timezone: String?
        public var provisionLicense: Bool?

        public init(
            activated: Bool? = nil,
            interruptWindowDaysOfWeek: [CloudflareContracts7.Accounts.Magic.Connectors.Request.Replace.InterruptWindowDaysOfWeek]? = nil,
            interruptWindowDurationHours: Int64? = nil,
            interruptWindowEmbargoDates: [String]? = nil,
            interruptWindowHourOfDay: Int64? = nil,
            notes: String? = nil,
            timezone: String? = nil,
            provisionLicense: Bool? = nil
        ) {
            self.activated = activated
            self.interruptWindowDaysOfWeek = interruptWindowDaysOfWeek
            self.interruptWindowDurationHours = interruptWindowDurationHours
            self.interruptWindowEmbargoDates = interruptWindowEmbargoDates
            self.interruptWindowHourOfDay = interruptWindowHourOfDay
            self.notes = notes
            self.timezone = timezone
            self.provisionLicense = provisionLicense
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var activated: Bool?
        public var interruptWindowDaysOfWeek: [CloudflareContracts7.Accounts.Magic.Connectors.Request.Update.InterruptWindowDaysOfWeek]?
        public var interruptWindowDurationHours: Int64?
        public var interruptWindowEmbargoDates: [String]?
        public var interruptWindowHourOfDay: Int64?
        public var notes: String?
        public var timezone: String?
        public var provisionLicense: Bool?

        public init(
            activated: Bool? = nil,
            interruptWindowDaysOfWeek: [CloudflareContracts7.Accounts.Magic.Connectors.Request.Update.InterruptWindowDaysOfWeek]? = nil,
            interruptWindowDurationHours: Int64? = nil,
            interruptWindowEmbargoDates: [String]? = nil,
            interruptWindowHourOfDay: Int64? = nil,
            notes: String? = nil,
            timezone: String? = nil,
            provisionLicense: Bool? = nil
        ) {
            self.activated = activated
            self.interruptWindowDaysOfWeek = interruptWindowDaysOfWeek
            self.interruptWindowDurationHours = interruptWindowDurationHours
            self.interruptWindowEmbargoDates = interruptWindowEmbargoDates
            self.interruptWindowHourOfDay = interruptWindowHourOfDay
            self.notes = notes
            self.timezone = timezone
            self.provisionLicense = provisionLicense
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Request.ListQuery.DeviceType {
    public var description: String { rawValue }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Request.ListQuery {
    public enum DeviceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case managed = "MANAGED"
        case licensed = "LICENSED"
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Request.Create.InterruptWindowDaysOfWeek {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Sunday": .sunday
            case "Monday": .monday
            case "Tuesday": .tuesday
            case "Wednesday": .wednesday
            case "Thursday": .thursday
            case "Friday": .friday
            case "Saturday": .saturday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sunday: "Sunday"
        case .monday: "Monday"
        case .tuesday: "Tuesday"
        case .wednesday: "Wednesday"
        case .thursday: "Thursday"
        case .friday: "Friday"
        case .saturday: "Saturday"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Request.Create {
    public enum InterruptWindowDaysOfWeek: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sunday
        case monday
        case tuesday
        case wednesday
        case thursday
        case friday
        case saturday
        case other(String)
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Request.Replace.InterruptWindowDaysOfWeek {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Sunday": .sunday
            case "Monday": .monday
            case "Tuesday": .tuesday
            case "Wednesday": .wednesday
            case "Thursday": .thursday
            case "Friday": .friday
            case "Saturday": .saturday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sunday: "Sunday"
        case .monday: "Monday"
        case .tuesday: "Tuesday"
        case .wednesday: "Wednesday"
        case .thursday: "Thursday"
        case .friday: "Friday"
        case .saturday: "Saturday"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Request.Replace {
    public enum InterruptWindowDaysOfWeek: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sunday
        case monday
        case tuesday
        case wednesday
        case thursday
        case friday
        case saturday
        case other(String)
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Request.Update.InterruptWindowDaysOfWeek {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Sunday": .sunday
            case "Monday": .monday
            case "Tuesday": .tuesday
            case "Wednesday": .wednesday
            case "Thursday": .thursday
            case "Friday": .friday
            case "Saturday": .saturday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sunday: "Sunday"
        case .monday: "Monday"
        case .tuesday: "Tuesday"
        case .wednesday: "Wednesday"
        case .thursday: "Thursday"
        case .friday: "Friday"
        case .saturday: "Saturday"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Request.Update {
    public enum InterruptWindowDaysOfWeek: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sunday
        case monday
        case tuesday
        case wednesday
        case thursday
        case friday
        case saturday
        case other(String)
    }
}
