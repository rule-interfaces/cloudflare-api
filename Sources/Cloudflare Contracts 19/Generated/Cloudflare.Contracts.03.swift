public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import Coder
public import Form
import Form_IETF_RFC_4291
import Form_IETF_RFC_791
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_4291
public import IETF_RFC_791
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4291
import JSON_IETF_RFC_791
public import JSON_Macros

extension CloudflareContracts19.Accounts.DnsFirewall {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DnsAnalytics: DnsAnalytics.Interface, Sendable {
        public protocol Interface {
            var report: CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report { get }
        }
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics: HTTP.Interface {}

extension CloudflareContracts19.Accounts.DnsFirewall {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReverseDns: ReverseDns.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, dnsFirewallId: String) async throws(Cloudflare.Failure) -> Cloudflare.DnsFirewallDnsFirewallReverseDnsResponse
            func update(
                accountId: String,
                dnsFirewallId: String,
                _ request: CloudflareContracts19.Accounts.DnsFirewall.ReverseDns.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.DnsFirewallDnsFirewallReverseDnsResponse
        }
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.ReverseDns: HTTP.Interface {}

extension CloudflareContracts19.Accounts.DnsFirewall.ReverseDns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dns_firewall"
        \.dnsFirewallId
        "reverse_dns"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsFirewallDnsFirewallReverseDnsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsFirewallDnsFirewallReverseDnsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.ReverseDns.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "dns_firewall"
        \.dnsFirewallId
        "reverse_dns"
        HTTP.Body.json(CloudflareContracts19.Accounts.DnsFirewall.ReverseDns.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsFirewallDnsFirewallReverseDnsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsFirewallDnsFirewallReverseDnsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.ReverseDns {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.DnsFirewall.ReverseDns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var ptr: [String: String]?

        public init(ptr: [String: String]? = nil) {
            self.ptr = ptr
        }
    }
}

extension CloudflareContracts19.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DnsFirewall: DnsFirewall.Interface, Sendable {
        public protocol Interface {
            var dnsAnalytics: CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics { get }
            var reverseDns: CloudflareContracts19.Accounts.DnsFirewall.ReverseDns { get }
            func list(accountId: String, _ query: CloudflareContracts19.Accounts.DnsFirewall.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.DnsFirewallDnsFirewallResponseCollection
            func create(accountId: String, _ request: CloudflareContracts19.Accounts.DnsFirewall.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.DnsFirewallDnsFirewallSingleResponse
            func get(accountId: String, dnsFirewallId: String) async throws(Cloudflare.Failure) -> Cloudflare.DnsFirewallDnsFirewallSingleResponse
            func update(
                accountId: String,
                dnsFirewallId: String,
                _ request: CloudflareContracts19.Accounts.DnsFirewall.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.DnsFirewallDnsFirewallSingleResponse
            func delete(accountId: String, dnsFirewallId: String) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.DnsFirewall.Reply.Delete
        }
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall: HTTP.Interface {}

extension CloudflareContracts19.Accounts.DnsFirewall.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dns_firewall"
        HTTP.Query.form(CloudflareContracts19.Accounts.DnsFirewall.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsFirewallDnsFirewallResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsFirewallDnsFirewallResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "dns_firewall"
        HTTP.Body.json(CloudflareContracts19.Accounts.DnsFirewall.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsFirewallDnsFirewallSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsFirewallDnsFirewallSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dns_firewall"
        \.dnsFirewallId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsFirewallDnsFirewallSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsFirewallDnsFirewallSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "dns_firewall"
        \.dnsFirewallId
        HTTP.Body.json(CloudflareContracts19.Accounts.DnsFirewall.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsFirewallDnsFirewallSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsFirewallDnsFirewallSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "dns_firewall"
        \.dnsFirewallId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts19.Accounts.DnsFirewall.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts19.Accounts.DnsFirewall.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.DnsFirewall.Request {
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

extension CloudflareContracts19.Accounts.DnsFirewall.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var upstreamIps: [CloudflareContracts19.Accounts.DnsFirewall.Request.Create.UpstreamIps]
        public var attackMitigation: Cloudflare.DnsFirewallAttackMitigation?
        public var deprecateAnyRequests: Bool?
        public var ecsFallback: Bool?
        public var maximumCacheTtl: Int64?
        public var minimumCacheTtl: Int64?
        public var negativeCacheTtl: Int64?
        public var ratelimit: Int64?
        public var retries: Int64?
        public var dnsFirewallIpCount: Int64?

        public init(
            name: String,
            upstreamIps: [CloudflareContracts19.Accounts.DnsFirewall.Request.Create.UpstreamIps],
            attackMitigation: Cloudflare.DnsFirewallAttackMitigation? = nil,
            deprecateAnyRequests: Bool? = nil,
            ecsFallback: Bool? = nil,
            maximumCacheTtl: Int64? = nil,
            minimumCacheTtl: Int64? = nil,
            negativeCacheTtl: Int64? = nil,
            ratelimit: Int64? = nil,
            retries: Int64? = nil,
            dnsFirewallIpCount: Int64? = nil
        ) {
            self.name = name
            self.upstreamIps = upstreamIps
            self.attackMitigation = attackMitigation
            self.deprecateAnyRequests = deprecateAnyRequests
            self.ecsFallback = ecsFallback
            self.maximumCacheTtl = maximumCacheTtl
            self.minimumCacheTtl = minimumCacheTtl
            self.negativeCacheTtl = negativeCacheTtl
            self.ratelimit = ratelimit
            self.retries = retries
            self.dnsFirewallIpCount = dnsFirewallIpCount
        }
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var attackMitigation: Cloudflare.DnsFirewallAttackMitigation?
        public var deprecateAnyRequests: Bool?
        public var ecsFallback: Bool?
        public var maximumCacheTtl: Int64?
        public var minimumCacheTtl: Int64?
        public var name: String?
        public var negativeCacheTtl: Int64?
        public var ratelimit: Int64?
        public var retries: Int64?
        public var upstreamIps: [CloudflareContracts19.Accounts.DnsFirewall.Request.Update.UpstreamIps]?

        public init(
            attackMitigation: Cloudflare.DnsFirewallAttackMitigation? = nil,
            deprecateAnyRequests: Bool? = nil,
            ecsFallback: Bool? = nil,
            maximumCacheTtl: Int64? = nil,
            minimumCacheTtl: Int64? = nil,
            name: String? = nil,
            negativeCacheTtl: Int64? = nil,
            ratelimit: Int64? = nil,
            retries: Int64? = nil,
            upstreamIps: [CloudflareContracts19.Accounts.DnsFirewall.Request.Update.UpstreamIps]? = nil
        ) {
            self.attackMitigation = attackMitigation
            self.deprecateAnyRequests = deprecateAnyRequests
            self.ecsFallback = ecsFallback
            self.maximumCacheTtl = maximumCacheTtl
            self.minimumCacheTtl = minimumCacheTtl
            self.name = name
            self.negativeCacheTtl = negativeCacheTtl
            self.ratelimit = ratelimit
            self.retries = retries
            self.upstreamIps = upstreamIps
        }
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall {
    public enum Reply {}
}

extension CloudflareContracts19.Accounts.DnsFirewall.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts19.Accounts.DnsFirewall.Reply.Delete.Success
        public var result: CloudflareContracts19.Accounts.DnsFirewall.Reply.Delete.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: CloudflareContracts19.Accounts.DnsFirewall.Reply.Delete.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts19.Accounts.DnsFirewall.Reply.Delete.Success,
            result: CloudflareContracts19.Accounts.DnsFirewall.Reply.Delete.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.Request.Create.UpstreamIps {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .ipv4(try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .ipv6(try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ipv4(let value): try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.json(value)
                case .ipv6(let value): try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.Request.Create {
    public enum UpstreamIps: Hashable, Sendable, JSON.Coded {
        indirect case ipv4(Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>)
        indirect case ipv6(Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>)
        case other(JSON)
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.Request.Update.UpstreamIps {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .ipv4(try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .ipv6(try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ipv4(let value): try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.json(value)
                case .ipv6(let value): try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.Request.Update {
    public enum UpstreamIps: Hashable, Sendable, JSON.Coded {
        indirect case ipv4(Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>)
        indirect case ipv6(Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>)
        case other(JSON)
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.Reply.Delete.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}
