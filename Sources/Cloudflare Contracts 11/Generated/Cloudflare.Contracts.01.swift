public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts11.Accounts.Addressing.AddressMaps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func replace(accountId: String, addressMapId: String, memberAccountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCollection
            func delete(accountId: String, addressMapId: String, memberAccountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCollection
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Accounts: HTTP.Interface {}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Accounts.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "addressing/address_maps"
        \.addressMapId
        "accounts"
        \.memberAccountId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingApiResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingApiResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Accounts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "addressing/address_maps"
        \.addressMapId
        "accounts"
        \.memberAccountId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingApiResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingApiResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ips: Ips.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                addressMapId: String,
                _ request: CloudflareContracts11.Accounts.Addressing.AddressMaps.Ips.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCollection
            func delete(
                accountId: String,
                addressMapId: String,
                _ request: CloudflareContracts11.Accounts.Addressing.AddressMaps.Ips.Request.DeleteAccountIdAddressMapIdRequest
            ) async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCollection
            func replace(accountId: String, addressMapId: String, ipAddress: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCollection
            func delete(accountId: String, addressMapId: String, ipAddress: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCollection
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Ips: HTTP.Interface {}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Ips.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "addressing/address_maps"
        \.addressMapId
        "ips"
        HTTP.Body.json(CloudflareContracts11.Accounts.Addressing.AddressMaps.Ips.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingApiResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingApiResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Ips.DeleteAccountIdAddressMapIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "addressing/address_maps"
        \.addressMapId
        "ips"
        HTTP.Body.json(CloudflareContracts11.Accounts.Addressing.AddressMaps.Ips.Request.DeleteAccountIdAddressMapIdRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingApiResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingApiResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Ips.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "addressing/address_maps"
        \.addressMapId
        "ips"
        \.ipAddress
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingApiResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingApiResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Ips.DeleteAccountIdAddressMapIdIpAddress: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "addressing/address_maps"
        \.addressMapId
        "ips"
        \.ipAddress
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingApiResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingApiResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Ips {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Ips.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ips: [String]

        public init(ips: [String]) {
            self.ips = ips
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Ips.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccountIdAddressMapIdRequest: Hashable, Sendable, JSON.Coded {
        public var ips: [String]

        public init(ips: [String]) {
            self.ips = ips
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Zones: Zones.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                addressMapId: String,
                _ request: CloudflareContracts11.Accounts.Addressing.AddressMaps.Zones.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCollection
            func delete(
                accountId: String,
                addressMapId: String,
                _ request: CloudflareContracts11.Accounts.Addressing.AddressMaps.Zones.Request.DeleteAccountIdAddressMapIdRequest
            ) async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCollection
            func replace(accountId: String, addressMapId: String, memberZoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCollection
            func delete(accountId: String, addressMapId: String, memberZoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCollection
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Zones: HTTP.Interface {}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Zones.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "addressing/address_maps"
        \.addressMapId
        "zones"
        HTTP.Body.json(CloudflareContracts11.Accounts.Addressing.AddressMaps.Zones.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingApiResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingApiResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Zones.DeleteAccountIdAddressMapIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "addressing/address_maps"
        \.addressMapId
        "zones"
        HTTP.Body.json(CloudflareContracts11.Accounts.Addressing.AddressMaps.Zones.Request.DeleteAccountIdAddressMapIdRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingApiResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingApiResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Zones.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "addressing/address_maps"
        \.addressMapId
        "zones"
        \.memberZoneId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingApiResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingApiResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Zones.DeleteAccountIdAddressMapIdMemberZoneId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "addressing/address_maps"
        \.addressMapId
        "zones"
        \.memberZoneId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingApiResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingApiResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Zones {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Zones.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var zones: [String]

        public init(zones: [String]) {
            self.zones = zones
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Zones.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccountIdAddressMapIdRequest: Hashable, Sendable, JSON.Coded {
        public var zones: [String]

        public init(zones: [String]) {
            self.zones = zones
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AddressMaps: AddressMaps.Interface, Sendable {
        public protocol Interface {
            var accounts: CloudflareContracts11.Accounts.Addressing.AddressMaps.Accounts { get }
            var ips: CloudflareContracts11.Accounts.Addressing.AddressMaps.Ips { get }
            var zones: CloudflareContracts11.Accounts.Addressing.AddressMaps.Zones { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingResponseCollection3
            func create(accountId: String, _ request: CloudflareContracts11.Accounts.Addressing.AddressMaps.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AddressingFullResponse
            func get(accountId: String, addressMapId: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingFullResponse
            func update(
                accountId: String,
                addressMapId: String,
                _ request: CloudflareContracts11.Accounts.Addressing.AddressMaps.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AddressingSingleResponse3
            func delete(accountId: String, addressMapId: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCollection
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps: HTTP.Interface {}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "addressing/address_maps"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingResponseCollection3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingResponseCollection3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "addressing/address_maps"
        HTTP.Body.json(CloudflareContracts11.Accounts.Addressing.AddressMaps.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingFullResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingFullResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "addressing/address_maps"
        \.addressMapId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingFullResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingFullResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "addressing/address_maps"
        \.addressMapId
        HTTP.Body.json(CloudflareContracts11.Accounts.Addressing.AddressMaps.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingSingleResponse3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingSingleResponse3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "addressing/address_maps"
        \.addressMapId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingApiResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingApiResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var enabled: Bool?
        public var ips: [String]?
        public var memberships: [Cloudflare.AddressingAddressMapsMembershipRequest]?

        public init(description: String? = nil, enabled: Bool? = nil, ips: [String]? = nil, memberships: [Cloudflare.AddressingAddressMapsMembershipRequest]? = nil) {
            self.description = description
            self.enabled = enabled
            self.ips = ips
            self.memberships = memberships
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.AddressMaps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var defaultSni: String?
        public var description: String?
        public var enabled: Bool?

        public init(defaultSni: String? = nil, description: String? = nil, enabled: Bool? = nil) {
            self.defaultSni = defaultSni
            self.description = description
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Leases: Leases.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingResponseCollection4
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.Leases: HTTP.Interface {}

extension CloudflareContracts11.Accounts.Addressing.Leases.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "addressing/leases"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingResponseCollection4.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingResponseCollection4.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.LoaDocuments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Download: Download.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, loaDocumentId: String) async throws(Cloudflare.Failure) -> [Byte]
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.LoaDocuments.Download: HTTP.Interface {}

extension CloudflareContracts11.Accounts.Addressing.LoaDocuments.Download.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "addressing/loa_documents"
        \.loaDocumentId
        "download"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/pdf"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "pdf"), or: Cloudflare.Failure.refusal)
    }
}
