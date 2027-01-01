public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_5
public import Cloudflare_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Entries: Entries.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String, identifier: String) async throws(Cloudflare.Failure) -> Cloudflare.Web3ContentListEntryCollectionResponse
            func create(
                zoneId: String,
                identifier: String,
                _ request: CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.Web3ContentListEntrySingleResponse
            func get(zoneId: String, identifier: String, contentListEntryIdentifier: String) async throws(Cloudflare.Failure) -> Cloudflare.Web3ContentListEntrySingleResponse
            func replace(
                zoneId: String,
                identifier: String,
                contentListEntryIdentifier: String,
                _ request: CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.Web3ContentListEntrySingleResponse
            func delete(zoneId: String, identifier: String, contentListEntryIdentifier: String) async throws(Cloudflare.Failure) -> Cloudflare.Web3ApiResponseSingleId
        }
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries: HTTP.Interface {}

extension CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.GetZoneIdIdentifier: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "web3/hostnames"
        \.identifier
        "ipfs_universal_path/content_list/entries"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.Web3ContentListEntryCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.Web3ContentListEntryCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "web3/hostnames"
        \.identifier
        "ipfs_universal_path/content_list/entries"
        HTTP.Body.json(CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.Web3ContentListEntrySingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.Web3ContentListEntrySingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.GetZoneIdIdentifierContentListEntryIdentifier: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "web3/hostnames"
        \.identifier
        "ipfs_universal_path/content_list/entries"
        \.contentListEntryIdentifier
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.Web3ContentListEntrySingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.Web3ContentListEntrySingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "web3/hostnames"
        \.identifier
        "ipfs_universal_path/content_list/entries"
        \.contentListEntryIdentifier
        HTTP.Body.json(CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.Web3ContentListEntrySingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.Web3ContentListEntrySingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "web3/hostnames"
        \.identifier
        "ipfs_universal_path/content_list/entries"
        \.contentListEntryIdentifier
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.Web3ApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.Web3ApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries {
    public enum Request {}
}

extension CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var type: CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Request.Create.TypeValue
        public var description: String?

        public init(content: String, type: CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Request.Create.TypeValue, description: String? = nil) {
            self.content = content
            self.type = type
            self.description = description
        }
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var type: CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Request.Replace.TypeValue
        public var description: String?

        public init(content: String, type: CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Request.Replace.TypeValue, description: String? = nil) {
            self.content = content
            self.type = type
            self.description = description
        }
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cid": .cid
            case "content_path": .contentPath
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cid: "cid"
        case .contentPath: "content_path"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cid
        case contentPath
        case other(String)
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Request.Replace.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cid": .cid
            case "content_path": .contentPath
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cid: "cid"
        case .contentPath: "content_path"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Request.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cid
        case contentPath
        case other(String)
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ContentList: ContentList.Interface, Sendable {
        public protocol Interface {
            var entries: CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries { get }
            func get(zoneId: String, identifier: String) async throws(Cloudflare.Failure) -> Cloudflare.Web3ContentListDetailsResponse
            func replace(
                zoneId: String,
                identifier: String,
                _ request: CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.Web3ContentListDetailsResponse
        }
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList: HTTP.Interface {}

extension CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "web3/hostnames"
        \.identifier
        "ipfs_universal_path/content_list"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.Web3ContentListDetailsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.Web3ContentListDetailsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "web3/hostnames"
        \.identifier
        "ipfs_universal_path/content_list"
        HTTP.Body.json(CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.Web3ContentListDetailsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.Web3ContentListDetailsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList {
    public enum Request {}
}

extension CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public let action: CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Request.Replace.Action
        public var entries: [Cloudflare.Web3ContentListEntry]

        public init(entries: [Cloudflare.Web3ContentListEntry]) {
            self.entries = entries
            self.action = .block
        }

        private init(action: CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Request.Replace.Action, entries: [Cloudflare.Web3ContentListEntry]) {
            self.action = action
            self.entries = entries
        }
    }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Request.Replace.Action {
    public var description: String { rawValue }
}

extension CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Request.Replace {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case block
    }
}
