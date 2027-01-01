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
    public struct Tsigs: Tsigs.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsResponseCollection
            func create(accountId: String, _ request: CloudflareContracts27.Accounts.SecondaryDns.Tsigs.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponse
            func get(accountId: String, tsigId: String) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponse
            func replace(
                accountId: String,
                tsigId: String,
                _ request: CloudflareContracts27.Accounts.SecondaryDns.Tsigs.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponse
            func delete(accountId: String, tsigId: String) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsIdResponse2
        }
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns.Tsigs: HTTP.Interface {}

extension CloudflareContracts27.Accounts.SecondaryDns.Tsigs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "secondary_dns/tsigs"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns.Tsigs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "secondary_dns/tsigs"
        HTTP.Body.json(CloudflareContracts27.Accounts.SecondaryDns.Tsigs.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns.Tsigs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "secondary_dns/tsigs"
        \.tsigId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns.Tsigs.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "secondary_dns/tsigs"
        \.tsigId
        HTTP.Body.json(CloudflareContracts27.Accounts.SecondaryDns.Tsigs.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns.Tsigs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "secondary_dns/tsigs"
        \.tsigId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsIdResponse2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsIdResponse2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns.Tsigs {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.SecondaryDns.Tsigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var algo: String
        public var id: String
        public var name: String
        public var secret: String

        public init(algo: String, id: String, name: String, secret: String) {
            self.algo = algo
            self.id = id
            self.name = name
            self.secret = secret
        }
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns.Tsigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var algo: String
        public var id: String
        public var name: String
        public var secret: String

        public init(algo: String, id: String, name: String, secret: String) {
            self.algo = algo
            self.id = id
            self.name = name
            self.secret = secret
        }
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns.Tsigs.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "algo": algo as Any,
                "id": id as Any,
                "name": name as Any,
                "secret": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns.Tsigs.Request.Replace: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "algo": algo as Any,
                "id": id as Any,
                "name": name as Any,
                "secret": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts27.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecondaryDns: SecondaryDns.Interface, Sendable {
        public protocol Interface {
            var acls: CloudflareContracts27.Accounts.SecondaryDns.Acls { get }
            var peers: CloudflareContracts27.Accounts.SecondaryDns.Peers { get }
            var tsigs: CloudflareContracts27.Accounts.SecondaryDns.Tsigs { get }
        }
    }
}

extension CloudflareContracts27.Accounts.SecondaryDns: HTTP.Interface {}

extension CloudflareContracts27.Accounts.SecretsStore {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Quota: Quota.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreQuotaResponse
        }
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Quota: HTTP.Interface {}

extension CloudflareContracts27.Accounts.SecretsStore.Quota.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "secrets_store/quota"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecretsStoreQuotaResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecretsStoreQuotaResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
