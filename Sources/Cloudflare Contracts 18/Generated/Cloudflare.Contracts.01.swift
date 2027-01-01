public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_8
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

extension CloudflareContracts18.Accounts.Devices.ClientVersions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TargetEnvironments: TargetEnvironments.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Devices.ClientVersions.TargetEnvironments.Reply.List
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.ClientVersions.TargetEnvironments: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.ClientVersions.TargetEnvironments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/client-versions/target-environments"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Devices.ClientVersions.TargetEnvironments.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Devices.ClientVersions.TargetEnvironments.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.ClientVersions.TargetEnvironments {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Devices.ClientVersions.TargetEnvironments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var messages: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var result: [Cloudflare.TeamsDevicesTargetEnvironmentInfo]
        public var success: Bool

        public init(errors: [Cloudflare.TeamsDevicesV4ResponseMessage], messages: [Cloudflare.TeamsDevicesV4ResponseMessage], result: [Cloudflare.TeamsDevicesTargetEnvironmentInfo], success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts18.Accounts.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClientVersions: ClientVersions.Interface, Sendable {
        public protocol Interface {
            var targetEnvironments: CloudflareContracts18.Accounts.Devices.ClientVersions.TargetEnvironments { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Devices.ClientVersions.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Devices.ClientVersions.Reply.List
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.ClientVersions: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.ClientVersions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/client-versions"
        HTTP.Query.form(CloudflareContracts18.Accounts.Devices.ClientVersions.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Devices.ClientVersions.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Devices.ClientVersions.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.ClientVersions {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Devices.ClientVersions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var targetEnvironment: String
        public var releaseTrack: CloudflareContracts18.Accounts.Devices.ClientVersions.Request.ListQuery.ReleaseTrack
        public var page: Int64?
        public var perPage: Int64?

        public init(targetEnvironment: String, releaseTrack: CloudflareContracts18.Accounts.Devices.ClientVersions.Request.ListQuery.ReleaseTrack, page: Int64? = nil, perPage: Int64? = nil) {
            self.targetEnvironment = targetEnvironment
            self.releaseTrack = releaseTrack
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.ClientVersions {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Devices.ClientVersions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var messages: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var result: [Cloudflare.TeamsDevicesClientVersion]
        public var resultInfo: Cloudflare.TeamsDevicesPaginationInfo
        public var success: Bool

        public init(
            errors: [Cloudflare.TeamsDevicesV4ResponseMessage],
            messages: [Cloudflare.TeamsDevicesV4ResponseMessage],
            result: [Cloudflare.TeamsDevicesClientVersion],
            resultInfo: Cloudflare.TeamsDevicesPaginationInfo,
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

extension CloudflareContracts18.Accounts.Devices.ClientVersions.Request.ListQuery.ReleaseTrack {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Devices.ClientVersions.Request.ListQuery {
    public enum ReleaseTrack: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ga
        case beta
    }
}

extension CloudflareContracts18.Accounts.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeploymentGroups: DeploymentGroups.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Devices.DeploymentGroups.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Devices.DeploymentGroups.Reply.List
            func create(accountId: String, _ request: CloudflareContracts18.Accounts.Devices.DeploymentGroups.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.CreateDeploymentGroupReply
            func get(accountId: String, groupId: String) async throws(Cloudflare.Failure) -> Cloudflare.CreateDeploymentGroupReply
            func update(
                accountId: String,
                groupId: String,
                _ request: CloudflareContracts18.Accounts.Devices.DeploymentGroups.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.CreateDeploymentGroupReply
            func delete(accountId: String, groupId: String) async throws(Cloudflare.Failure) -> Cloudflare.DeleteDeploymentGroupReply
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.DeploymentGroups: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.DeploymentGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/deployment-groups"
        HTTP.Query.form(CloudflareContracts18.Accounts.Devices.DeploymentGroups.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Devices.DeploymentGroups.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Devices.DeploymentGroups.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.DeploymentGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "devices/deployment-groups"
        HTTP.Body.json(CloudflareContracts18.Accounts.Devices.DeploymentGroups.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CreateDeploymentGroupReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CreateDeploymentGroupReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.DeploymentGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/deployment-groups"
        \.groupId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CreateDeploymentGroupReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CreateDeploymentGroupReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.DeploymentGroups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "devices/deployment-groups"
        \.groupId
        HTTP.Body.json(CloudflareContracts18.Accounts.Devices.DeploymentGroups.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CreateDeploymentGroupReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CreateDeploymentGroupReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.DeploymentGroups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "devices/deployment-groups"
        \.groupId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteDeploymentGroupReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteDeploymentGroupReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.DeploymentGroups {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Devices.DeploymentGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.DeploymentGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var versionConfig: [Cloudflare.TeamsDevicesVersionConfig]
        public var policyIds: [String]?

        public init(name: String, versionConfig: [Cloudflare.TeamsDevicesVersionConfig], policyIds: [String]? = nil) {
            self.name = name
            self.versionConfig = versionConfig
            self.policyIds = policyIds
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.DeploymentGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var policyIds: [String]?
        public var versionConfig: [Cloudflare.TeamsDevicesVersionConfig]?

        public init(name: String? = nil, policyIds: [String]? = nil, versionConfig: [Cloudflare.TeamsDevicesVersionConfig]? = nil) {
            self.name = name
            self.policyIds = policyIds
            self.versionConfig = versionConfig
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.DeploymentGroups {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Devices.DeploymentGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var messages: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var result: [Cloudflare.TeamsDevicesDeploymentGroup]
        public var resultInfo: Cloudflare.TeamsDevicesPaginationInfo
        public var success: Bool

        public init(
            errors: [Cloudflare.TeamsDevicesV4ResponseMessage],
            messages: [Cloudflare.TeamsDevicesV4ResponseMessage],
            result: [Cloudflare.TeamsDevicesDeploymentGroup],
            resultInfo: Cloudflare.TeamsDevicesPaginationInfo,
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
    public struct IpProfiles: IpProfiles.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Devices.IpProfiles.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Devices.IpProfiles.Reply.List
            func create(accountId: String, _ request: CloudflareContracts18.Accounts.Devices.IpProfiles.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.CreateIpProfileReply
            func get(accountId: String, profileId: String) async throws(Cloudflare.Failure) -> Cloudflare.CreateIpProfileReply
            func update(
                accountId: String,
                profileId: String,
                _ request: CloudflareContracts18.Accounts.Devices.IpProfiles.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.CreateIpProfileReply
            func delete(accountId: String, profileId: String) async throws(Cloudflare.Failure) -> Cloudflare.DeleteDeploymentGroupReply
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.IpProfiles: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.IpProfiles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/ip-profiles"
        HTTP.Query.form(CloudflareContracts18.Accounts.Devices.IpProfiles.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Devices.IpProfiles.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Devices.IpProfiles.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.IpProfiles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "devices/ip-profiles"
        HTTP.Body.json(CloudflareContracts18.Accounts.Devices.IpProfiles.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CreateIpProfileReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CreateIpProfileReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.IpProfiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/ip-profiles"
        \.profileId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CreateIpProfileReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CreateIpProfileReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.IpProfiles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "devices/ip-profiles"
        \.profileId
        HTTP.Body.json(CloudflareContracts18.Accounts.Devices.IpProfiles.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CreateIpProfileReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CreateIpProfileReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.IpProfiles.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "devices/ip-profiles"
        \.profileId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteDeploymentGroupReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteDeploymentGroupReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.IpProfiles {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Devices.IpProfiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.IpProfiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var match: String
        public var name: String
        public var precedence: Int64
        public var subnetId: String
        public var description: String?
        public var enabled: Bool?

        public init(match: String, name: String, precedence: Int64, subnetId: String, description: String? = nil, enabled: Bool? = nil) {
            self.match = match
            self.name = name
            self.precedence = precedence
            self.subnetId = subnetId
            self.description = description
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.IpProfiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var enabled: Bool?
        public var match: String?
        public var name: String?
        public var precedence: Int64?
        public var subnetId: String?

        public init(description: String? = nil, enabled: Bool? = nil, match: String? = nil, name: String? = nil, precedence: Int64? = nil, subnetId: String? = nil) {
            self.description = description
            self.enabled = enabled
            self.match = match
            self.name = name
            self.precedence = precedence
            self.subnetId = subnetId
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.IpProfiles {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Devices.IpProfiles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var messages: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var result: [Cloudflare.TeamsDevicesIpProfile]
        public var success: Bool
        public var resultInfo: Cloudflare.TeamsDevicesPaginationInfo?

        public init(
            errors: [Cloudflare.TeamsDevicesV4ResponseMessage],
            messages: [Cloudflare.TeamsDevicesV4ResponseMessage],
            result: [Cloudflare.TeamsDevicesIpProfile],
            success: Bool,
            resultInfo: Cloudflare.TeamsDevicesPaginationInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}
