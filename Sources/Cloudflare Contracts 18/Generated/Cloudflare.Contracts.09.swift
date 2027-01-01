public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_8
import Coder_Macros
public import Form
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
public import JSON_Macros

extension CloudflareContracts18.Accounts.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesZeroTrustAccountDeviceSettingsResponse
            func replace(
                accountId: String,
                _ request: CloudflareContracts18.Accounts.Devices.Settings.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesZeroTrustAccountDeviceSettingsResponse
            func update(
                accountId: String,
                _ request: CloudflareContracts18.Accounts.Devices.Settings.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesZeroTrustAccountDeviceSettingsResponse
            func delete(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesZeroTrustAccountDeviceSettingsResponse
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Settings: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesZeroTrustAccountDeviceSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesZeroTrustAccountDeviceSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "devices/settings"
        HTTP.Body.json(CloudflareContracts18.Accounts.Devices.Settings.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesZeroTrustAccountDeviceSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesZeroTrustAccountDeviceSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "devices/settings"
        HTTP.Body.json(CloudflareContracts18.Accounts.Devices.Settings.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesZeroTrustAccountDeviceSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesZeroTrustAccountDeviceSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Settings.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "devices/settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesZeroTrustAccountDeviceSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesZeroTrustAccountDeviceSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Settings {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Devices.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var disableForTime: Int64?
        public var externalEmergencySignalEnabled: Bool?
        public var externalEmergencySignalFingerprint: String?
        public var externalEmergencySignalInterval: String?
        public var externalEmergencySignalUrl: String?
        public var gatewayProxyEnabled: Bool?
        public var gatewayUdpProxyEnabled: Bool?
        public var rootCertificateInstallationEnabled: Bool?
        public var useZtVirtualIp: Bool?

        public init(
            disableForTime: Int64? = nil,
            externalEmergencySignalEnabled: Bool? = nil,
            externalEmergencySignalFingerprint: String? = nil,
            externalEmergencySignalInterval: String? = nil,
            externalEmergencySignalUrl: String? = nil,
            gatewayProxyEnabled: Bool? = nil,
            gatewayUdpProxyEnabled: Bool? = nil,
            rootCertificateInstallationEnabled: Bool? = nil,
            useZtVirtualIp: Bool? = nil
        ) {
            self.disableForTime = disableForTime
            self.externalEmergencySignalEnabled = externalEmergencySignalEnabled
            self.externalEmergencySignalFingerprint = externalEmergencySignalFingerprint
            self.externalEmergencySignalInterval = externalEmergencySignalInterval
            self.externalEmergencySignalUrl = externalEmergencySignalUrl
            self.gatewayProxyEnabled = gatewayProxyEnabled
            self.gatewayUdpProxyEnabled = gatewayUdpProxyEnabled
            self.rootCertificateInstallationEnabled = rootCertificateInstallationEnabled
            self.useZtVirtualIp = useZtVirtualIp
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var disableForTime: Int64?
        public var externalEmergencySignalEnabled: Bool?
        public var externalEmergencySignalFingerprint: String?
        public var externalEmergencySignalInterval: String?
        public var externalEmergencySignalUrl: String?
        public var gatewayProxyEnabled: Bool?
        public var gatewayUdpProxyEnabled: Bool?
        public var rootCertificateInstallationEnabled: Bool?
        public var useZtVirtualIp: Bool?

        public init(
            disableForTime: Int64? = nil,
            externalEmergencySignalEnabled: Bool? = nil,
            externalEmergencySignalFingerprint: String? = nil,
            externalEmergencySignalInterval: String? = nil,
            externalEmergencySignalUrl: String? = nil,
            gatewayProxyEnabled: Bool? = nil,
            gatewayUdpProxyEnabled: Bool? = nil,
            rootCertificateInstallationEnabled: Bool? = nil,
            useZtVirtualIp: Bool? = nil
        ) {
            self.disableForTime = disableForTime
            self.externalEmergencySignalEnabled = externalEmergencySignalEnabled
            self.externalEmergencySignalFingerprint = externalEmergencySignalFingerprint
            self.externalEmergencySignalInterval = externalEmergencySignalInterval
            self.externalEmergencySignalUrl = externalEmergencySignalUrl
            self.gatewayProxyEnabled = gatewayProxyEnabled
            self.gatewayUdpProxyEnabled = gatewayUdpProxyEnabled
            self.rootCertificateInstallationEnabled = rootCertificateInstallationEnabled
            self.useZtVirtualIp = useZtVirtualIp
        }
    }
}

extension CloudflareContracts18.Accounts.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unrevoke: Unrevoke.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, _ request: [String]) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesApiResponseSingle
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Unrevoke: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.Unrevoke.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "devices/unrevoke"
        HTTP.Body.json([String].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesApiResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesApiResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Devices: Devices.Interface, Sendable {
        public protocol Interface {
            var clientVersions: CloudflareContracts18.Accounts.Devices.ClientVersions { get }
            var deploymentGroups: CloudflareContracts18.Accounts.Devices.DeploymentGroups { get }
            var ipProfiles: CloudflareContracts18.Accounts.Devices.IpProfiles { get }
            var logs: CloudflareContracts18.Accounts.Devices.Logs { get }
            var networks: CloudflareContracts18.Accounts.Devices.Networks { get }
            var overrideCodes: CloudflareContracts18.Accounts.Devices.OverrideCodes { get }
            var physicalDevices: CloudflareContracts18.Accounts.Devices.PhysicalDevices { get }
            var policies: CloudflareContracts18.Accounts.Devices.Policies { get }
            var policy: CloudflareContracts18.Accounts.Devices.Policy { get }
            var posture: CloudflareContracts18.Accounts.Devices.Posture { get }
            var registrations: CloudflareContracts18.Accounts.Devices.Registrations { get }
            var resilience: CloudflareContracts18.Accounts.Devices.Resilience { get }
            var revoke: CloudflareContracts18.Accounts.Devices.Revoke { get }
            var settings: CloudflareContracts18.Accounts.Devices.Settings { get }
            var unrevoke: CloudflareContracts18.Accounts.Devices.Unrevoke { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesDevicesResponse
            func get(accountId: String, deviceId: String) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesDeviceResponse
        }
    }
}

extension CloudflareContracts18.Accounts.Devices: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesDevicesResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesDevicesResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/devices/client-versions",
            "client/v4/accounts/{}/devices/deployment-groups",
            "client/v4/accounts/{}/devices/ip-profiles",
            "client/v4/accounts/{}/devices/networks",
            "client/v4/accounts/{}/devices/physical-devices",
            "client/v4/accounts/{}/devices/policies",
            "client/v4/accounts/{}/devices/policy",
            "client/v4/accounts/{}/devices/posture",
            "client/v4/accounts/{}/devices/registrations",
            "client/v4/accounts/{}/devices/settings"
        )
        "client/v4/accounts"
        \.accountId
        "devices"
        \.deviceId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesDeviceResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesDeviceResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Colos: Colos.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts18.Accounts.Dex.Colos.Request.ListQuery) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Colos.Reply.List
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Colos: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.Colos.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dex/colos"
        HTTP.Query.form(CloudflareContracts18.Accounts.Dex.Colos.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Dex.Colos.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Dex.Colos.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.Colos {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Dex.Colos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: String
        public var to: String
        @Named("sortBy")
        public var sortBy: CloudflareContracts18.Accounts.Dex.Colos.Request.ListQuery.SortBy?

        public init(from: String, to: String, sortBy: CloudflareContracts18.Accounts.Dex.Colos.Request.ListQuery.SortBy? = nil) {
            self.from = from
            self.to = to
            self.sortBy = sortBy
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Colos {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Dex.Colos.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts18.Accounts.Dex.Colos.Reply.List.Success
        public var result: [CloudflareContracts18.Accounts.Dex.Colos.Reply.List.Result]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [CloudflareContracts18.Accounts.Dex.Colos.Reply.List.Result]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts18.Accounts.Dex.Colos.Reply.List.Success,
            result: [CloudflareContracts18.Accounts.Dex.Colos.Reply.List.Result]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Colos.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Dex.Colos.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fleetStatusUsage = "fleet-status-usage"
        case applicationTestsUsage = "application-tests-usage"
    }
}

extension CloudflareContracts18.Accounts.Dex.Colos.Reply.List.Success {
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

extension CloudflareContracts18.Accounts.Dex.Colos.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts18.Accounts.Dex.Colos.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("airportCode")
        public var airportCode: String
        public var city: String
        @Named("countryCode")
        public var countryCode: String

        public init(airportCode: String, city: String, countryCode: String) {
            self.airportCode = airportCode
            self.city = city
            self.countryCode = countryCode
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Devices: Devices.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Dex.Commands.Devices.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Commands.Devices.Reply.Get
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Devices: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.Commands.Devices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dex/commands/devices"
        HTTP.Query.form(CloudflareContracts18.Accounts.Dex.Commands.Devices.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Dex.Commands.Devices.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Dex.Commands.Devices.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Devices {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Dex.Commands.Devices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64
        public var perPage: Int64
        public var search: String?

        public init(page: Int64, perPage: Int64, search: String? = nil) {
            self.page = page
            self.perPage = perPage
            self.search = search
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Devices {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Dex.Commands.Devices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts18.Accounts.Dex.Commands.Devices.Reply.Get.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: Cloudflare.DigitalExperienceMonitoringCommandsDevicesResponse?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            resultInfo: Cloudflare.ResultInfo? = nil,
            result: Cloudflare.DigitalExperienceMonitoringCommandsDevicesResponse? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts18.Accounts.Dex.Commands.Devices.Reply.Get.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: Cloudflare.DigitalExperienceMonitoringCommandsDevicesResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Devices.Reply.Get.Success {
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

extension CloudflareContracts18.Accounts.Dex.Commands.Devices.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
