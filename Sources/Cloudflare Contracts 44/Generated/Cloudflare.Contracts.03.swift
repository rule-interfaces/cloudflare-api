public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts44.User.Firewall {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccessRules: AccessRules.Interface, Sendable {
        public protocol Interface {
            var rules: CloudflareContracts44.User.Firewall.AccessRules.Rules { get }
        }
    }
}

extension CloudflareContracts44.User.Firewall.AccessRules: HTTP.Interface {}

extension CloudflareContracts44.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Firewall: Firewall.Interface, Sendable {
        public protocol Interface {
            var accessRules: CloudflareContracts44.User.Firewall.AccessRules { get }
        }
    }
}

extension CloudflareContracts44.User.Firewall: HTTP.Interface {}

extension CloudflareContracts44.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invites: Invites.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Cloudflare.Failure) -> Cloudflare.IamSchemasCollectionInviteResponse
            func get(inviteId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleInviteResponse
            func update(inviteId: String, _ request: CloudflareContracts44.User.Invites.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleInviteResponse
        }
    }
}

extension CloudflareContracts44.User.Invites: HTTP.Interface {}

extension CloudflareContracts44.User.Invites.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user/invites"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSchemasCollectionInviteResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSchemasCollectionInviteResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.Invites.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user/invites"
        \.inviteId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSingleInviteResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSingleInviteResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.Invites.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/user/invites"
        \.inviteId
        HTTP.Body.json(CloudflareContracts44.User.Invites.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSingleInviteResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSingleInviteResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.Invites {
    public enum Request {}
}

extension CloudflareContracts44.User.Invites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: CloudflareContracts44.User.Invites.Request.Update.Status

        public init(status: CloudflareContracts44.User.Invites.Request.Update.Status) {
            self.status = status
        }
    }
}

extension CloudflareContracts44.User.Invites.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accepted": .accepted
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "accepted"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts44.User.Invites.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case rejected
        case other(String)
    }
}

extension CloudflareContracts44.User.LoadBalancers.Monitors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct References: References.Interface, Sendable {
        public protocol Interface {
            func list(monitorId: String) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorReferencesResponse
        }
    }
}

extension CloudflareContracts44.User.LoadBalancers.Monitors.References: HTTP.Interface {}

extension CloudflareContracts44.User.LoadBalancers.Monitors.References.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user/load_balancers/monitors"
        \.monitorId
        "references"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingMonitorReferencesResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingMonitorReferencesResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
