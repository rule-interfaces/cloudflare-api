public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_9
public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts30.Accounts.Zerotrust {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Routes: Routes.Interface, Sendable {
        public protocol Interface {
            var hostname: CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname { get }
        }
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Routes: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CloudflareSource: CloudflareSource.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, addressFamily: String) async throws(Cloudflare.Failure) -> Cloudflare.TunnelSubnetResponseSingle
            func update(
                accountId: String,
                addressFamily: String,
                _ request: CloudflareContracts30.Accounts.Zerotrust.Subnets.CloudflareSource.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelSubnetResponseSingle
        }
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.CloudflareSource: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.CloudflareSource.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "zerotrust/subnets/cloudflare_source"
        \.addressFamily
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelSubnetResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelSubnetResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.CloudflareSource.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "zerotrust/subnets/cloudflare_source"
        \.addressFamily
        HTTP.Body.json(CloudflareContracts30.Accounts.Zerotrust.Subnets.CloudflareSource.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelSubnetResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelSubnetResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.CloudflareSource {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.CloudflareSource.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var name: String?
        public var network: String?

        public init(comment: String? = nil, name: String? = nil, network: String? = nil) {
            self.comment = comment
            self.name = name
            self.network = network
        }
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InitialResolvedIp: InitialResolvedIp.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, addressFamily: String) async throws(Cloudflare.Failure) -> Cloudflare.TunnelSubnetResponseSingle
            func replace(
                accountId: String,
                addressFamily: String,
                _ request: CloudflareContracts30.Accounts.Zerotrust.Subnets.InitialResolvedIp.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelSubnetResponseSingle
        }
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.InitialResolvedIp: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.InitialResolvedIp.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "zerotrust/subnets/initial_resolved_ip"
        \.addressFamily
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelSubnetResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelSubnetResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.InitialResolvedIp.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "zerotrust/subnets/initial_resolved_ip"
        \.addressFamily
        HTTP.Body.json(CloudflareContracts30.Accounts.Zerotrust.Subnets.InitialResolvedIp.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelSubnetResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelSubnetResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.InitialResolvedIp {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.InitialResolvedIp.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var name: String?
        public var network: String?

        public init(comment: String? = nil, name: String? = nil, network: String? = nil) {
            self.comment = comment
            self.name = name
            self.network = network
        }
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Warp: Warp.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, _ request: CloudflareContracts30.Accounts.Zerotrust.Subnets.Warp.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.TunnelSubnetResponseSingle
            func get(accountId: String, subnetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.TunnelSubnetResponseSingle
            func update(
                accountId: String,
                subnetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts30.Accounts.Zerotrust.Subnets.Warp.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelSubnetResponseSingle
            func delete(accountId: String, subnetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.TunnelSubnetResponseSingleNullable
        }
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.Warp: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.Warp.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "zerotrust/subnets/warp"
        HTTP.Body.json(CloudflareContracts30.Accounts.Zerotrust.Subnets.Warp.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelSubnetResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelSubnetResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.Warp.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "zerotrust/subnets/warp"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelSubnetResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelSubnetResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.Warp.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "zerotrust/subnets/warp"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts30.Accounts.Zerotrust.Subnets.Warp.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelSubnetResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelSubnetResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.Warp.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "zerotrust/subnets/warp"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelSubnetResponseSingleNullable.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelSubnetResponseSingleNullable.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.Warp {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.Warp.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var network: String
        public var comment: String?
        public var isDefaultNetwork: Bool?

        public init(name: String, network: String, comment: String? = nil, isDefaultNetwork: Bool? = nil) {
            self.name = name
            self.network = network
            self.comment = comment
            self.isDefaultNetwork = isDefaultNetwork
        }
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.Warp.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var isDefaultNetwork: Bool?
        public var name: String?

        public init(comment: String? = nil, isDefaultNetwork: Bool? = nil, name: String? = nil) {
            self.comment = comment
            self.isDefaultNetwork = isDefaultNetwork
            self.name = name
        }
    }
}
