public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_8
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
    public struct Posture: Posture.Interface, Sendable {
        public protocol Interface {
            var integration: CloudflareContracts18.Accounts.Devices.Posture.Integration { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesResponseCollection
            func create(accountId: String, _ request: CloudflareContracts18.Accounts.Devices.Posture.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSingleResponse
            func get(accountId: String, ruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSingleResponse
            func replace(
                accountId: String,
                ruleId: String,
                _ request: CloudflareContracts18.Accounts.Devices.Posture.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSingleResponse
            func delete(accountId: String, ruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesIdResponse
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.Posture.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/posture"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "devices/posture"
        HTTP.Body.json(CloudflareContracts18.Accounts.Devices.Posture.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/devices/posture/integration")
        "client/v4/accounts"
        \.accountId
        "devices/posture"
        \.ruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "devices/posture"
        \.ruleId
        HTTP.Body.json(CloudflareContracts18.Accounts.Devices.Posture.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "devices/posture"
        \.ruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Devices.Posture.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: CloudflareContracts18.Accounts.Devices.Posture.Request.Create.TypeValue
        public var description: String?
        public var expiration: String?
        public var input: Cloudflare.TeamsDevicesInput?
        public var match: [Cloudflare.TeamsDevicesMatchItem]?
        public var schedule: String?

        public init(
            name: String,
            type: CloudflareContracts18.Accounts.Devices.Posture.Request.Create.TypeValue,
            description: String? = nil,
            expiration: String? = nil,
            input: Cloudflare.TeamsDevicesInput? = nil,
            match: [Cloudflare.TeamsDevicesMatchItem]? = nil,
            schedule: String? = nil
        ) {
            self.name = name
            self.type = type
            self.description = description
            self.expiration = expiration
            self.input = input
            self.match = match
            self.schedule = schedule
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: CloudflareContracts18.Accounts.Devices.Posture.Request.Replace.TypeValue
        public var description: String?
        public var expiration: String?
        public var input: Cloudflare.TeamsDevicesInput?
        public var match: [Cloudflare.TeamsDevicesMatchItem]?
        public var schedule: String?

        public init(
            name: String,
            type: CloudflareContracts18.Accounts.Devices.Posture.Request.Replace.TypeValue,
            description: String? = nil,
            expiration: String? = nil,
            input: Cloudflare.TeamsDevicesInput? = nil,
            match: [Cloudflare.TeamsDevicesMatchItem]? = nil,
            schedule: String? = nil
        ) {
            self.name = name
            self.type = type
            self.description = description
            self.expiration = expiration
            self.input = input
            self.match = match
            self.schedule = schedule
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "file": .file
            case "application": .application
            case "tanium": .tanium
            case "gateway": .gateway
            case "warp": .warp
            case "disk_encryption": .diskEncryption
            case "serial_number": .serialNumber
            case "sentinelone": .sentinelone
            case "carbonblack": .carbonblack
            case "firewall": .firewall
            case "os_version": .osVersion
            case "domain_joined": .domainJoined
            case "client_certificate": .clientCertificate
            case "client_certificate_v2": .clientCertificateV2
            case "antivirus": .antivirus
            case "unique_client_id": .uniqueClientId
            case "kolide": .kolide
            case "tanium_s2s": .taniumS2s
            case "crowdstrike_s2s": .crowdstrikeS2s
            case "intune": .intune
            case "workspace_one": .workspaceOne
            case "sentinelone_s2s": .sentineloneS2s
            case "custom_s2s": .customS2s
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .file: "file"
        case .application: "application"
        case .tanium: "tanium"
        case .gateway: "gateway"
        case .warp: "warp"
        case .diskEncryption: "disk_encryption"
        case .serialNumber: "serial_number"
        case .sentinelone: "sentinelone"
        case .carbonblack: "carbonblack"
        case .firewall: "firewall"
        case .osVersion: "os_version"
        case .domainJoined: "domain_joined"
        case .clientCertificate: "client_certificate"
        case .clientCertificateV2: "client_certificate_v2"
        case .antivirus: "antivirus"
        case .uniqueClientId: "unique_client_id"
        case .kolide: "kolide"
        case .taniumS2s: "tanium_s2s"
        case .crowdstrikeS2s: "crowdstrike_s2s"
        case .intune: "intune"
        case .workspaceOne: "workspace_one"
        case .sentineloneS2s: "sentinelone_s2s"
        case .customS2s: "custom_s2s"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case file
        case application
        case tanium
        case gateway
        case warp
        case diskEncryption
        case serialNumber
        case sentinelone
        case carbonblack
        case firewall
        case osVersion
        case domainJoined
        case clientCertificate
        case clientCertificateV2
        case antivirus
        case uniqueClientId
        case kolide
        case taniumS2s
        case crowdstrikeS2s
        case intune
        case workspaceOne
        case sentineloneS2s
        case customS2s
        case other(String)
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Request.Replace.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "file": .file
            case "application": .application
            case "tanium": .tanium
            case "gateway": .gateway
            case "warp": .warp
            case "disk_encryption": .diskEncryption
            case "serial_number": .serialNumber
            case "sentinelone": .sentinelone
            case "carbonblack": .carbonblack
            case "firewall": .firewall
            case "os_version": .osVersion
            case "domain_joined": .domainJoined
            case "client_certificate": .clientCertificate
            case "client_certificate_v2": .clientCertificateV2
            case "antivirus": .antivirus
            case "unique_client_id": .uniqueClientId
            case "kolide": .kolide
            case "tanium_s2s": .taniumS2s
            case "crowdstrike_s2s": .crowdstrikeS2s
            case "intune": .intune
            case "workspace_one": .workspaceOne
            case "sentinelone_s2s": .sentineloneS2s
            case "custom_s2s": .customS2s
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .file: "file"
        case .application: "application"
        case .tanium: "tanium"
        case .gateway: "gateway"
        case .warp: "warp"
        case .diskEncryption: "disk_encryption"
        case .serialNumber: "serial_number"
        case .sentinelone: "sentinelone"
        case .carbonblack: "carbonblack"
        case .firewall: "firewall"
        case .osVersion: "os_version"
        case .domainJoined: "domain_joined"
        case .clientCertificate: "client_certificate"
        case .clientCertificateV2: "client_certificate_v2"
        case .antivirus: "antivirus"
        case .uniqueClientId: "unique_client_id"
        case .kolide: "kolide"
        case .taniumS2s: "tanium_s2s"
        case .crowdstrikeS2s: "crowdstrike_s2s"
        case .intune: "intune"
        case .workspaceOne: "workspace_one"
        case .sentineloneS2s: "sentinelone_s2s"
        case .customS2s: "custom_s2s"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Request.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case file
        case application
        case tanium
        case gateway
        case warp
        case diskEncryption
        case serialNumber
        case sentinelone
        case carbonblack
        case firewall
        case osVersion
        case domainJoined
        case clientCertificate
        case clientCertificateV2
        case antivirus
        case uniqueClientId
        case kolide
        case taniumS2s
        case crowdstrikeS2s
        case intune
        case workspaceOne
        case sentineloneS2s
        case customS2s
        case other(String)
    }
}

extension CloudflareContracts18.Accounts.Devices.Registrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revoke: Revoke.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Devices.Registrations.Revoke.Request.CreateQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.DeleteRegistrationsReply
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Registrations.Revoke: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.Registrations.Revoke.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "devices/registrations/revoke"
        HTTP.Query.form(CloudflareContracts18.Accounts.Devices.Registrations.Revoke.Request.CreateQuery.self).minimum(1, "id") { $0.id.count }
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteRegistrationsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteRegistrationsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Registrations.Revoke {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Devices.Registrations.Revoke.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var id: [String]

        public init(id: [String]) {
            self.id = id
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Registrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unrevoke: Unrevoke.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Devices.Registrations.Unrevoke.Request.CreateQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.DeleteRegistrationsReply
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Registrations.Unrevoke: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.Registrations.Unrevoke.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "devices/registrations/unrevoke"
        HTTP.Query.form(CloudflareContracts18.Accounts.Devices.Registrations.Unrevoke.Request.CreateQuery.self).minimum(1, "id") { $0.id.count }
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteRegistrationsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteRegistrationsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Registrations.Unrevoke {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Devices.Registrations.Unrevoke.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var id: [String]

        public init(id: [String]) {
            self.id = id
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Registrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OverrideCodes: OverrideCodes.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, registrationId: String) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Devices.Registrations.OverrideCodes.Reply.Get
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Registrations.OverrideCodes: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.Registrations.OverrideCodes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/registrations"
        \.registrationId
        "override_codes"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Devices.Registrations.OverrideCodes.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Devices.Registrations.OverrideCodes.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Registrations.OverrideCodes {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Devices.Registrations.OverrideCodes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var messages: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var result: Cloudflare.TeamsDevicesOverrideCodes
        public var success: Bool

        public init(errors: [Cloudflare.TeamsDevicesV4ResponseMessage], messages: [Cloudflare.TeamsDevicesV4ResponseMessage], result: Cloudflare.TeamsDevicesOverrideCodes, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}
