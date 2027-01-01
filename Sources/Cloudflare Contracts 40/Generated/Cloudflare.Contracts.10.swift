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

extension CloudflareContracts40.Zones.SecondaryDns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ForceAxfr: ForceAxfr.Interface, Sendable {
        public protocol Interface {
            func create(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsForceResponse
        }
    }
}

extension CloudflareContracts40.Zones.SecondaryDns.ForceAxfr: HTTP.Interface {}

extension CloudflareContracts40.Zones.SecondaryDns.ForceAxfr.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "secondary_dns/force_axfr"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsForceResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsForceResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SecondaryDns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Incoming: Incoming.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponseIncoming
            func create(zoneId: String, _ request: CloudflareContracts40.Zones.SecondaryDns.Incoming.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponseIncoming
            func replace(zoneId: String, _ request: CloudflareContracts40.Zones.SecondaryDns.Incoming.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponseIncoming
            func delete(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsIdResponse
        }
    }
}

extension CloudflareContracts40.Zones.SecondaryDns.Incoming: HTTP.Interface {}

extension CloudflareContracts40.Zones.SecondaryDns.Incoming.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "secondary_dns/incoming"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsSingleResponseIncoming.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsSingleResponseIncoming.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SecondaryDns.Incoming.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "secondary_dns/incoming"
        HTTP.Body.json(CloudflareContracts40.Zones.SecondaryDns.Incoming.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsSingleResponseIncoming.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsSingleResponseIncoming.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SecondaryDns.Incoming.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "secondary_dns/incoming"
        HTTP.Body.json(CloudflareContracts40.Zones.SecondaryDns.Incoming.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsSingleResponseIncoming.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsSingleResponseIncoming.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SecondaryDns.Incoming.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "secondary_dns/incoming"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SecondaryDns.Incoming {
    public enum Request {}
}

extension CloudflareContracts40.Zones.SecondaryDns.Incoming.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var autoRefreshSeconds: Int64
        public var id: String
        public var name: String
        public var peers: [String]

        public init(autoRefreshSeconds: Int64, id: String, name: String, peers: [String]) {
            self.autoRefreshSeconds = autoRefreshSeconds
            self.id = id
            self.name = name
            self.peers = peers
        }
    }
}

extension CloudflareContracts40.Zones.SecondaryDns.Incoming.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var autoRefreshSeconds: Int64
        public var id: String
        public var name: String
        public var peers: [String]

        public init(autoRefreshSeconds: Int64, id: String, name: String, peers: [String]) {
            self.autoRefreshSeconds = autoRefreshSeconds
            self.id = id
            self.name = name
            self.peers = peers
        }
    }
}

extension CloudflareContracts40.Zones.SecondaryDns.Outgoing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disable: Disable.Interface, Sendable {
        public protocol Interface {
            func create(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsDisableTransferResponse
        }
    }
}

extension CloudflareContracts40.Zones.SecondaryDns.Outgoing.Disable: HTTP.Interface {}

extension CloudflareContracts40.Zones.SecondaryDns.Outgoing.Disable.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "secondary_dns/outgoing/disable"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsDisableTransferResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsDisableTransferResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SecondaryDns.Outgoing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Enable: Enable.Interface, Sendable {
        public protocol Interface {
            func create(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsEnableTransferResponse
        }
    }
}

extension CloudflareContracts40.Zones.SecondaryDns.Outgoing.Enable: HTTP.Interface {}

extension CloudflareContracts40.Zones.SecondaryDns.Outgoing.Enable.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "secondary_dns/outgoing/enable"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsEnableTransferResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsEnableTransferResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SecondaryDns.Outgoing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ForceNotify: ForceNotify.Interface, Sendable {
        public protocol Interface {
            func create(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsForceResponse2
        }
    }
}

extension CloudflareContracts40.Zones.SecondaryDns.Outgoing.ForceNotify: HTTP.Interface {}

extension CloudflareContracts40.Zones.SecondaryDns.Outgoing.ForceNotify.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "secondary_dns/outgoing/force_notify"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsForceResponse2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsForceResponse2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SecondaryDns.Outgoing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsEnableTransferResponse
        }
    }
}

extension CloudflareContracts40.Zones.SecondaryDns.Outgoing.Status: HTTP.Interface {}

extension CloudflareContracts40.Zones.SecondaryDns.Outgoing.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "secondary_dns/outgoing/status"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsEnableTransferResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsEnableTransferResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
