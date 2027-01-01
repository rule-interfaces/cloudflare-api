public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts27.Accounts.SecondaryDns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Acls: Acls.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsResponseCollection3
            func create(accountId: String, _ request: CloudflareContracts27.Accounts.SecondaryDns.Acls.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponse3
            func get(accountId: String, aclId: String) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponse3
            func replace(
                accountId: String,
                aclId: String,
                _ request: CloudflareContracts27.Accounts.SecondaryDns.Acls.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponse3
            func delete(accountId: String, aclId: String) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsIdResponse3
        }
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns.Acls: HTTP.Interface {}

extension CloudflareContracts27.Accounts.SecondaryDns.Acls.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "secondary_dns/acls"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsResponseCollection3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsResponseCollection3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns.Acls.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "secondary_dns/acls"
        HTTP.Body.json(CloudflareContracts27.Accounts.SecondaryDns.Acls.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsSingleResponse3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsSingleResponse3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns.Acls.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "secondary_dns/acls"
        \.aclId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsSingleResponse3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsSingleResponse3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns.Acls.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "secondary_dns/acls"
        \.aclId
        HTTP.Body.json(CloudflareContracts27.Accounts.SecondaryDns.Acls.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsSingleResponse3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsSingleResponse3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns.Acls.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "secondary_dns/acls"
        \.aclId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsIdResponse3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsIdResponse3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns.Acls {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.SecondaryDns.Acls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ipRange: String
        public var name: String

        public init(ipRange: String, name: String) {
            self.ipRange = ipRange
            self.name = name
        }
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns.Acls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var ipRange: String
        public var name: String

        public init(id: String, ipRange: String, name: String) {
            self.id = id
            self.ipRange = ipRange
            self.name = name
        }
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Peers: Peers.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsResponseCollection2
            func create(accountId: String, _ request: CloudflareContracts27.Accounts.SecondaryDns.Peers.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponse2
            func get(accountId: String, peerId: String) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponse2
            func replace(
                accountId: String,
                peerId: String,
                _ request: CloudflareContracts27.Accounts.SecondaryDns.Peers.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponse2
            func delete(accountId: String, peerId: String) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsIdResponse3
        }
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns.Peers: HTTP.Interface {}

extension CloudflareContracts27.Accounts.SecondaryDns.Peers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "secondary_dns/peers"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsResponseCollection2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsResponseCollection2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns.Peers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "secondary_dns/peers"
        HTTP.Body.json(CloudflareContracts27.Accounts.SecondaryDns.Peers.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsSingleResponse2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsSingleResponse2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns.Peers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "secondary_dns/peers"
        \.peerId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsSingleResponse2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsSingleResponse2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns.Peers.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "secondary_dns/peers"
        \.peerId
        HTTP.Body.json(CloudflareContracts27.Accounts.SecondaryDns.Peers.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsSingleResponse2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsSingleResponse2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns.Peers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "secondary_dns/peers"
        \.peerId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsIdResponse3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsIdResponse3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns.Peers {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.SecondaryDns.Peers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns.Peers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var ip: String?
        public var ixfrEnable: Bool?
        public var port: Int64?
        public var tsigId: String?

        public init(id: String, name: String, ip: String? = nil, ixfrEnable: Bool? = nil, port: Int64? = nil, tsigId: String? = nil) {
            self.id = id
            self.name = name
            self.ip = ip
            self.ixfrEnable = ixfrEnable
            self.port = port
            self.tsigId = tsigId
        }
    }
}
