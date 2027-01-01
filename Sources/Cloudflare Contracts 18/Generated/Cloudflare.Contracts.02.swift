public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts18.Accounts.Devices.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Posture: Posture.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Devices.Logs.Posture.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Devices.Logs.Posture.Reply.List
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Logs.Posture: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.Logs.Posture.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/logs/posture"
        HTTP.Query.form(CloudflareContracts18.Accounts.Devices.Logs.Posture.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Devices.Logs.Posture.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Devices.Logs.Posture.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Logs.Posture {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Devices.Logs.Posture.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deviceId: String?
        public var ruleId: String?
        public var os: [String]?
        public var result: Bool?
        public var page: Int64?
        public var perPage: Int64?

        public init(
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deviceId: String? = nil,
            ruleId: String? = nil,
            os: [String]? = nil,
            result: Bool? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil
        ) {
            self.since = since
            self.until = until
            self.deviceId = deviceId
            self.ruleId = ruleId
            self.os = os
            self.result = result
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Logs.Posture {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Devices.Logs.Posture.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var messages: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var result: [Cloudflare.TeamsDevicesDevicePostureLog]
        public var resultInfo: Cloudflare.TeamsDevicesDevicePostureLogResultInfo
        public var success: Bool

        public init(
            errors: [Cloudflare.TeamsDevicesV4ResponseMessage],
            messages: [Cloudflare.TeamsDevicesV4ResponseMessage],
            result: [Cloudflare.TeamsDevicesDevicePostureLog],
            resultInfo: Cloudflare.TeamsDevicesDevicePostureLogResultInfo,
            success: Bool
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts18.Accounts.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            var posture: CloudflareContracts18.Accounts.Devices.Logs.Posture { get }
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Logs: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Networks: Networks.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesComponentsSchemasResponseCollection
            func create(
                accountId: String,
                _ request: CloudflareContracts18.Accounts.Devices.Networks.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesComponentsSchemasSingleResponse
            func get(accountId: String, networkId: String) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesComponentsSchemasSingleResponse
            func replace(
                accountId: String,
                networkId: String,
                _ request: CloudflareContracts18.Accounts.Devices.Networks.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesComponentsSchemasSingleResponse
            func delete(accountId: String, networkId: String) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesComponentsSchemasResponseCollection
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Networks: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.Networks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/networks"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesComponentsSchemasResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesComponentsSchemasResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Networks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "devices/networks"
        HTTP.Body.json(CloudflareContracts18.Accounts.Devices.Networks.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesComponentsSchemasSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesComponentsSchemasSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Networks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/networks"
        \.networkId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesComponentsSchemasSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesComponentsSchemasSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Networks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "devices/networks"
        \.networkId
        HTTP.Body.json(CloudflareContracts18.Accounts.Devices.Networks.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesComponentsSchemasSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesComponentsSchemasSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Networks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "devices/networks"
        \.networkId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesComponentsSchemasResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesComponentsSchemasResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Networks {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Devices.Networks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.TeamsDevicesTlsConfigRequest
        public var name: String
        public let type: CloudflareContracts18.Accounts.Devices.Networks.Request.Create.TypeValue

        public init(config: Cloudflare.TeamsDevicesTlsConfigRequest, name: String) {
            self.config = config
            self.name = name
            self.type = .tls
        }

        private init(config: Cloudflare.TeamsDevicesTlsConfigRequest, name: String, type: CloudflareContracts18.Accounts.Devices.Networks.Request.Create.TypeValue) {
            self.config = config
            self.name = name
            self.type = type
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Networks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.TeamsDevicesTlsConfigRequest?
        public var name: String?
        public var type: String?

        public init(config: Cloudflare.TeamsDevicesTlsConfigRequest? = nil, name: String? = nil, type: String? = nil) {
            self.config = config
            self.name = name
            self.type = type
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Networks.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Devices.Networks.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tls
    }
}

extension CloudflareContracts18.Accounts.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OverrideCodes: OverrideCodes.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts18.Accounts.Devices.OverrideCodes.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Devices.OverrideCodes.Reply.Create
            func get(accountId: String, deviceId: String) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesOverrideCodesResponse
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.OverrideCodes: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.OverrideCodes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "devices/override_codes"
        HTTP.Body.json(CloudflareContracts18.Accounts.Devices.OverrideCodes.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Devices.OverrideCodes.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Devices.OverrideCodes.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.OverrideCodes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/devices/deployment-groups/{}",
            "client/v4/accounts/{}/devices/ip-profiles/{}",
            "client/v4/accounts/{}/devices/networks/{}",
            "client/v4/accounts/{}/devices/physical-devices/{}",
            "client/v4/accounts/{}/devices/policy/{}",
            "client/v4/accounts/{}/devices/posture/{}",
            "client/v4/accounts/{}/devices/registrations/{}"
        )
        "client/v4/accounts"
        \.accountId
        "devices"
        \.deviceId
        "override_codes"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesOverrideCodesResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesOverrideCodesResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.OverrideCodes {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Devices.OverrideCodes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var durationHours: Int64
        public var scope: CloudflareContracts18.Accounts.Devices.OverrideCodes.Request.Create.Scope
        public let type: CloudflareContracts18.Accounts.Devices.OverrideCodes.Request.Create.TypeValue
        public var deviceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(durationHours: Int64, scope: CloudflareContracts18.Accounts.Devices.OverrideCodes.Request.Create.Scope, deviceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.durationHours = durationHours
            self.scope = scope
            self.deviceId = deviceId
            self.type = .uninstallProtection
        }

        private init(
            durationHours: Int64,
            scope: CloudflareContracts18.Accounts.Devices.OverrideCodes.Request.Create.Scope,
            type: CloudflareContracts18.Accounts.Devices.OverrideCodes.Request.Create.TypeValue,
            deviceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        ) {
            self.durationHours = durationHours
            self.scope = scope
            self.type = type
            self.deviceId = deviceId
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.OverrideCodes {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Devices.OverrideCodes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var messages: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var result: Cloudflare.TeamsDevicesOverrideCode
        public var success: Bool

        public init(errors: [Cloudflare.TeamsDevicesV4ResponseMessage], messages: [Cloudflare.TeamsDevicesV4ResponseMessage], result: Cloudflare.TeamsDevicesOverrideCode, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.OverrideCodes.Request.Create.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "device": .device
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .device: "device"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.OverrideCodes.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Devices.OverrideCodes.Request.Create {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case device
        case other(String)
    }
}

extension CloudflareContracts18.Accounts.Devices.OverrideCodes.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case uninstallProtection = "uninstall_protection"
    }
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Check: Check.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                deviceId: String,
                _ query: CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture.Check.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture.Check.Reply.List
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture.Check: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture.Check.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/physical-devices"
        \.deviceId
        "posture/check"
        HTTP.Query.form(CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture.Check.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture.Check.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture.Check.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture.Check {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture.Check.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var postureCategory: CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture.Check.Request.ListQuery.PostureCategory?
        public var platform: Bool?
        public var enrich: Bool?
        public var page: Int64?
        public var perPage: Int64?

        public init(
            postureCategory: CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture.Check.Request.ListQuery.PostureCategory? = nil,
            platform: Bool? = nil,
            enrich: Bool? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil
        ) {
            self.postureCategory = postureCategory
            self.platform = platform
            self.enrich = enrich
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture.Check {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture.Check.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.TeamsDevicesDevicePostureCheck]
        public var resultInfo: Cloudflare.TeamsDevicesDevicePostureCheckResultInfo
        public var success: Bool
        public var errors: [Cloudflare.TeamsDevicesV4ResponseMessage]?
        public var messages: [Cloudflare.TeamsDevicesV4ResponseMessage]?

        public init(
            result: [Cloudflare.TeamsDevicesDevicePostureCheck],
            resultInfo: Cloudflare.TeamsDevicesDevicePostureCheckResultInfo,
            success: Bool,
            errors: [Cloudflare.TeamsDevicesV4ResponseMessage]? = nil,
            messages: [Cloudflare.TeamsDevicesV4ResponseMessage]? = nil
        ) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture.Check.Request.ListQuery.PostureCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture.Check.Request.ListQuery {
    public enum PostureCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case client
        case integration
    }
}
