public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts42.Zones.Web3.Hostnames {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpfsUniversalPath: IpfsUniversalPath.Interface, Sendable {
        public protocol Interface {
            var contentList: CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList { get }
        }
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath: HTTP.Interface {}

extension CloudflareContracts42.Zones.Web3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hostnames: Hostnames.Interface, Sendable {
        public protocol Interface {
            var ipfsUniversalPath: CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath { get }
            func list(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.Web3CollectionResponse
            func create(zoneId: String, _ request: CloudflareContracts42.Zones.Web3.Hostnames.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.Web3SingleResponse
            func get(zoneId: String, identifier: String) async throws(Cloudflare.Failure) -> Cloudflare.Web3SingleResponse
            func update(zoneId: String, identifier: String, _ request: CloudflareContracts42.Zones.Web3.Hostnames.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.Web3SingleResponse
            func delete(zoneId: String, identifier: String) async throws(Cloudflare.Failure) -> Cloudflare.Web3ApiResponseSingleId
        }
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames: HTTP.Interface {}

extension CloudflareContracts42.Zones.Web3.Hostnames.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "web3/hostnames"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.Web3CollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.Web3CollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "web3/hostnames"
        HTTP.Body.json(CloudflareContracts42.Zones.Web3.Hostnames.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.Web3SingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.Web3SingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "web3/hostnames"
        \.identifier
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.Web3SingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.Web3SingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "web3/hostnames"
        \.identifier
        HTTP.Body.json(CloudflareContracts42.Zones.Web3.Hostnames.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.Web3SingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.Web3SingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "web3/hostnames"
        \.identifier
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.Web3ApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.Web3ApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames {
    public enum Request {}
}

extension CloudflareContracts42.Zones.Web3.Hostnames.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var target: CloudflareContracts42.Zones.Web3.Hostnames.Request.Create.Target
        public var description: String?
        public var dnslink: String?

        public init(name: String, target: CloudflareContracts42.Zones.Web3.Hostnames.Request.Create.Target, description: String? = nil, dnslink: String? = nil) {
            self.name = name
            self.target = target
            self.description = description
            self.dnslink = dnslink
        }
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var dnslink: String?

        public init(description: String? = nil, dnslink: String? = nil) {
            self.description = description
            self.dnslink = dnslink
        }
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.Request.Create.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ethereum": .ethereum
            case "ipfs": .ipfs
            case "ipfs_universal_path": .ipfsUniversalPath
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ethereum: "ethereum"
        case .ipfs: "ipfs"
        case .ipfsUniversalPath: "ipfs_universal_path"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.Request.Create {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ethereum
        case ipfs
        case ipfsUniversalPath
        case other(String)
    }
}

extension CloudflareContracts42.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Web3: Web3.Interface, Sendable {
        public protocol Interface {
            var hostnames: CloudflareContracts42.Zones.Web3.Hostnames { get }
        }
    }
}

extension CloudflareContracts42.Zones.Web3: HTTP.Interface {}
