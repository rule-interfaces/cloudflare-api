public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts18.Accounts.Devices.Posture {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integration: Integration.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSchemasResponseCollection
            func create(
                accountId: String,
                _ request: CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSchemasSingleResponse
            func get(accountId: String, integrationId: String) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSchemasSingleResponse
            func update(
                accountId: String,
                integrationId: String,
                _ request: CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSchemasSingleResponse
            func delete(accountId: String, integrationId: String) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSchemasIdResponse
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Integration: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.Posture.Integration.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/posture/integration"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesSchemasResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesSchemasResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Integration.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "devices/posture/integration"
        HTTP.Body.json(CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesSchemasSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesSchemasSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Integration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/posture/integration"
        \.integrationId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesSchemasSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesSchemasSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Integration.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "devices/posture/integration"
        \.integrationId
        HTTP.Body.json(CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesSchemasSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesSchemasSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Integration.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "devices/posture/integration"
        \.integrationId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesSchemasIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesSchemasIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Integration {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Devices.Posture.Integration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var config: CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Create.Config
        public var interval: String
        public var name: String
        public var type: CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Create.TypeValue

        public init(
            config: CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Create.Config,
            interval: String,
            name: String,
            type: CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Create.TypeValue
        ) {
            self.config = config
            self.interval = interval
            self.name = name
            self.type = type
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Integration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var config: CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Update.Config?
        public var interval: String?
        public var name: String?
        public var type: CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Update.TypeValue?

        public init(
            config: CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Update.Config? = nil,
            interval: String? = nil,
            name: String? = nil,
            type: CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Update.TypeValue? = nil
        ) {
            self.config = config
            self.interval = interval
            self.name = name
            self.type = type
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Create.Config {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["api_url", "auth_url", "client_id", "client_secret"]) {
                    return .teamsDevicesWorkspaceOneConfigRequest(try Cloudflare.TeamsDevicesWorkspaceOneConfigRequest.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["api_url", "customer_id", "client_id", "client_secret"]) {
                    return .teamsDevicesCrowdstrikeConfigRequest(try Cloudflare.TeamsDevicesCrowdstrikeConfigRequest.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["api_url", "client_key", "customer_id", "client_secret"]) {
                    return .teamsDevicesUptycsConfigRequest(try Cloudflare.TeamsDevicesUptycsConfigRequest.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["customer_id", "client_id", "client_secret"]) {
                    return .teamsDevicesIntuneConfigRequest(try Cloudflare.TeamsDevicesIntuneConfigRequest.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["api_url", "access_client_id", "access_client_secret"]) {
                    return .teamsDevicesCustomS2sConfigRequest(try Cloudflare.TeamsDevicesCustomS2sConfigRequest.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["client_id", "client_secret"]) {
                    return .teamsDevicesKolideConfigRequest(try Cloudflare.TeamsDevicesKolideConfigRequest.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["api_url", "client_secret"]) {
                    do throws(JSON.Error) {
                        return .teamsDevicesTaniumConfigRequest(try Cloudflare.TeamsDevicesTaniumConfigRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["api_url", "client_secret"]) {
                    return .teamsDevicesSentineloneS2sConfigRequest(try Cloudflare.TeamsDevicesSentineloneS2sConfigRequest.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .teamsDevicesWorkspaceOneConfigRequest(let value): try Cloudflare.TeamsDevicesWorkspaceOneConfigRequest.coder.json(value)
                case .teamsDevicesCrowdstrikeConfigRequest(let value): try Cloudflare.TeamsDevicesCrowdstrikeConfigRequest.coder.json(value)
                case .teamsDevicesUptycsConfigRequest(let value): try Cloudflare.TeamsDevicesUptycsConfigRequest.coder.json(value)
                case .teamsDevicesIntuneConfigRequest(let value): try Cloudflare.TeamsDevicesIntuneConfigRequest.coder.json(value)
                case .teamsDevicesKolideConfigRequest(let value): try Cloudflare.TeamsDevicesKolideConfigRequest.coder.json(value)
                case .teamsDevicesTaniumConfigRequest(let value): try Cloudflare.TeamsDevicesTaniumConfigRequest.coder.json(value)
                case .teamsDevicesSentineloneS2sConfigRequest(let value): try Cloudflare.TeamsDevicesSentineloneS2sConfigRequest.coder.json(value)
                case .teamsDevicesCustomS2sConfigRequest(let value): try Cloudflare.TeamsDevicesCustomS2sConfigRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workspace_one": .workspaceOne
            case "crowdstrike_s2s": .crowdstrikeS2s
            case "uptycs": .uptycs
            case "intune": .intune
            case "kolide": .kolide
            case "tanium_s2s": .taniumS2s
            case "sentinelone_s2s": .sentineloneS2s
            case "custom_s2s": .customS2s
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workspaceOne: "workspace_one"
        case .crowdstrikeS2s: "crowdstrike_s2s"
        case .uptycs: "uptycs"
        case .intune: "intune"
        case .kolide: "kolide"
        case .taniumS2s: "tanium_s2s"
        case .sentineloneS2s: "sentinelone_s2s"
        case .customS2s: "custom_s2s"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Create {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case teamsDevicesWorkspaceOneConfigRequest(Cloudflare.TeamsDevicesWorkspaceOneConfigRequest)
        indirect case teamsDevicesCrowdstrikeConfigRequest(Cloudflare.TeamsDevicesCrowdstrikeConfigRequest)
        indirect case teamsDevicesUptycsConfigRequest(Cloudflare.TeamsDevicesUptycsConfigRequest)
        indirect case teamsDevicesIntuneConfigRequest(Cloudflare.TeamsDevicesIntuneConfigRequest)
        indirect case teamsDevicesKolideConfigRequest(Cloudflare.TeamsDevicesKolideConfigRequest)
        indirect case teamsDevicesTaniumConfigRequest(Cloudflare.TeamsDevicesTaniumConfigRequest)
        indirect case teamsDevicesSentineloneS2sConfigRequest(Cloudflare.TeamsDevicesSentineloneS2sConfigRequest)
        indirect case teamsDevicesCustomS2sConfigRequest(Cloudflare.TeamsDevicesCustomS2sConfigRequest)
        case other(JSON)
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workspaceOne
        case crowdstrikeS2s
        case uptycs
        case intune
        case kolide
        case taniumS2s
        case sentineloneS2s
        case customS2s
        case other(String)
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Update.Config {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["api_url", "auth_url", "client_id", "client_secret"]) {
                    return .teamsDevicesWorkspaceOneConfigRequest(try Cloudflare.TeamsDevicesWorkspaceOneConfigRequest.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["api_url", "customer_id", "client_id", "client_secret"]) {
                    return .teamsDevicesCrowdstrikeConfigRequest(try Cloudflare.TeamsDevicesCrowdstrikeConfigRequest.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["api_url", "client_key", "customer_id", "client_secret"]) {
                    return .teamsDevicesUptycsConfigRequest(try Cloudflare.TeamsDevicesUptycsConfigRequest.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["customer_id", "client_id", "client_secret"]) {
                    return .teamsDevicesIntuneConfigRequest(try Cloudflare.TeamsDevicesIntuneConfigRequest.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["api_url", "access_client_id", "access_client_secret"]) {
                    return .teamsDevicesCustomS2sConfigRequest(try Cloudflare.TeamsDevicesCustomS2sConfigRequest.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["client_id", "client_secret"]) {
                    return .teamsDevicesKolideConfigRequest(try Cloudflare.TeamsDevicesKolideConfigRequest.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["api_url", "client_secret"]) {
                    do throws(JSON.Error) {
                        return .teamsDevicesTaniumConfigRequest(try Cloudflare.TeamsDevicesTaniumConfigRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["api_url", "client_secret"]) {
                    return .teamsDevicesSentineloneS2sConfigRequest(try Cloudflare.TeamsDevicesSentineloneS2sConfigRequest.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .teamsDevicesWorkspaceOneConfigRequest(let value): try Cloudflare.TeamsDevicesWorkspaceOneConfigRequest.coder.json(value)
                case .teamsDevicesCrowdstrikeConfigRequest(let value): try Cloudflare.TeamsDevicesCrowdstrikeConfigRequest.coder.json(value)
                case .teamsDevicesUptycsConfigRequest(let value): try Cloudflare.TeamsDevicesUptycsConfigRequest.coder.json(value)
                case .teamsDevicesIntuneConfigRequest(let value): try Cloudflare.TeamsDevicesIntuneConfigRequest.coder.json(value)
                case .teamsDevicesKolideConfigRequest(let value): try Cloudflare.TeamsDevicesKolideConfigRequest.coder.json(value)
                case .teamsDevicesTaniumConfigRequest(let value): try Cloudflare.TeamsDevicesTaniumConfigRequest.coder.json(value)
                case .teamsDevicesSentineloneS2sConfigRequest(let value): try Cloudflare.TeamsDevicesSentineloneS2sConfigRequest.coder.json(value)
                case .teamsDevicesCustomS2sConfigRequest(let value): try Cloudflare.TeamsDevicesCustomS2sConfigRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Update.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workspace_one": .workspaceOne
            case "crowdstrike_s2s": .crowdstrikeS2s
            case "uptycs": .uptycs
            case "intune": .intune
            case "kolide": .kolide
            case "tanium_s2s": .taniumS2s
            case "sentinelone_s2s": .sentineloneS2s
            case "custom_s2s": .customS2s
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workspaceOne: "workspace_one"
        case .crowdstrikeS2s: "crowdstrike_s2s"
        case .uptycs: "uptycs"
        case .intune: "intune"
        case .kolide: "kolide"
        case .taniumS2s: "tanium_s2s"
        case .sentineloneS2s: "sentinelone_s2s"
        case .customS2s: "custom_s2s"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Update {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case teamsDevicesWorkspaceOneConfigRequest(Cloudflare.TeamsDevicesWorkspaceOneConfigRequest)
        indirect case teamsDevicesCrowdstrikeConfigRequest(Cloudflare.TeamsDevicesCrowdstrikeConfigRequest)
        indirect case teamsDevicesUptycsConfigRequest(Cloudflare.TeamsDevicesUptycsConfigRequest)
        indirect case teamsDevicesIntuneConfigRequest(Cloudflare.TeamsDevicesIntuneConfigRequest)
        indirect case teamsDevicesKolideConfigRequest(Cloudflare.TeamsDevicesKolideConfigRequest)
        indirect case teamsDevicesTaniumConfigRequest(Cloudflare.TeamsDevicesTaniumConfigRequest)
        indirect case teamsDevicesSentineloneS2sConfigRequest(Cloudflare.TeamsDevicesSentineloneS2sConfigRequest)
        indirect case teamsDevicesCustomS2sConfigRequest(Cloudflare.TeamsDevicesCustomS2sConfigRequest)
        case other(JSON)
    }
}

extension CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workspaceOne
        case crowdstrikeS2s
        case uptycs
        case intune
        case kolide
        case taniumS2s
        case sentineloneS2s
        case customS2s
        case other(String)
    }
}
