public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts37.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DnsSettings: DnsSettings.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsDnsResponseSingle2
            func update(zoneId: String, _ request: CloudflareContracts37.Zones.DnsSettings.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsDnsResponseSingle2
        }
    }
}

extension CloudflareContracts37.Zones.DnsSettings: HTTP.Interface {}

extension CloudflareContracts37.Zones.DnsSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "dns_settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsSettingsDnsResponseSingle2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsSettingsDnsResponseSingle2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.DnsSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "dns_settings"
        HTTP.Body.json(CloudflareContracts37.Zones.DnsSettings.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsSettingsDnsResponseSingle2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsSettingsDnsResponseSingle2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.DnsSettings {
    public enum Request {}
}

extension CloudflareContracts37.Zones.DnsSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var flattenAllCnames: Bool?
        public var internalDns: Cloudflare.DnsSettingsInternalDnsBase?
        public var multiProvider: Bool?
        public var nsTtl: Int64?
        public var secondaryOverrides: Bool?
        public var soa: Cloudflare.DnsSettingsSoaBase?
        public var zoneMode: CloudflareContracts37.Zones.DnsSettings.Request.Update.ZoneMode?
        public var nameservers: CloudflareContracts37.Zones.DnsSettings.Request.Update.Nameservers?

        public init(
            flattenAllCnames: Bool? = nil,
            internalDns: Cloudflare.DnsSettingsInternalDnsBase? = nil,
            multiProvider: Bool? = nil,
            nsTtl: Int64? = nil,
            secondaryOverrides: Bool? = nil,
            soa: Cloudflare.DnsSettingsSoaBase? = nil,
            zoneMode: CloudflareContracts37.Zones.DnsSettings.Request.Update.ZoneMode? = nil,
            nameservers: CloudflareContracts37.Zones.DnsSettings.Request.Update.Nameservers? = nil
        ) {
            self.flattenAllCnames = flattenAllCnames
            self.internalDns = internalDns
            self.multiProvider = multiProvider
            self.nsTtl = nsTtl
            self.secondaryOverrides = secondaryOverrides
            self.soa = soa
            self.zoneMode = zoneMode
            self.nameservers = nameservers
        }
    }
}

extension CloudflareContracts37.Zones.DnsSettings.Request.Update.ZoneMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "cdn_only": .cdnOnly
            case "dns_only": .dnsOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .cdnOnly: "cdn_only"
        case .dnsOnly: "dns_only"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts37.Zones.DnsSettings.Request.Update.Nameservers {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("custom") { return .dnsSettingsZoneNameserversCustomSet(try Cloudflare.DnsSettingsZoneNameserversCustomSet.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["type"]) {
                    do throws(JSON.Error) {
                        return .dnsSettingsZoneNameserversCloudflare(try Cloudflare.DnsSettingsZoneNameserversCloudflare.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["type"]) {
                    return .dnsSettingsZoneNameserversCustomExisting(try Cloudflare.DnsSettingsZoneNameserversCustomExisting.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dnsSettingsZoneNameserversCloudflare(let value): try Cloudflare.DnsSettingsZoneNameserversCloudflare.coder.json(value)
                case .dnsSettingsZoneNameserversCustomExisting(let value): try Cloudflare.DnsSettingsZoneNameserversCustomExisting.coder.json(value)
                case .dnsSettingsZoneNameserversCustomSet(let value): try Cloudflare.DnsSettingsZoneNameserversCustomSet.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts37.Zones.DnsSettings.Request.Update {
    public enum ZoneMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case cdnOnly
        case dnsOnly
        case other(String)
    }
}

extension CloudflareContracts37.Zones.DnsSettings.Request.Update {
    public enum Nameservers: Hashable, Sendable, JSON.Coded {
        indirect case dnsSettingsZoneNameserversCloudflare(Cloudflare.DnsSettingsZoneNameserversCloudflare)
        indirect case dnsSettingsZoneNameserversCustomExisting(Cloudflare.DnsSettingsZoneNameserversCustomExisting)
        indirect case dnsSettingsZoneNameserversCustomSet(Cloudflare.DnsSettingsZoneNameserversCustomSet)
        case other(JSON)
    }
}

extension CloudflareContracts37.Zones.Dnssec {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Zsk: Zsk.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.DnssecDnssecZskResponseCollection
        }
    }
}

extension CloudflareContracts37.Zones.Dnssec.Zsk: HTTP.Interface {}

extension CloudflareContracts37.Zones.Dnssec.Zsk.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "dnssec/zsk"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnssecDnssecZskResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnssecDnssecZskResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dnssec: Dnssec.Interface, Sendable {
        public protocol Interface {
            var zsk: CloudflareContracts37.Zones.Dnssec.Zsk { get }
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.DnssecDnssecResponseSingle
            func update(zoneId: String, _ request: CloudflareContracts37.Zones.Dnssec.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.DnssecDnssecResponseSingle
            func delete(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.DnssecDeleteDnssecResponseSingle
        }
    }
}

extension CloudflareContracts37.Zones.Dnssec: HTTP.Interface {}

extension CloudflareContracts37.Zones.Dnssec.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "dnssec"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnssecDnssecResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnssecDnssecResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Dnssec.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "dnssec"
        HTTP.Body.json(CloudflareContracts37.Zones.Dnssec.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnssecDnssecResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnssecDnssecResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Dnssec.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "dnssec"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnssecDeleteDnssecResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnssecDeleteDnssecResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Dnssec {
    public enum Request {}
}

extension CloudflareContracts37.Zones.Dnssec.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var dnssecMultiSigner: Bool?
        public var dnssecPresigned: Bool?
        public var dnssecUseNsec3: Bool?
        public var status: CloudflareContracts37.Zones.Dnssec.Request.Update.Status?

        public init(dnssecMultiSigner: Bool? = nil, dnssecPresigned: Bool? = nil, dnssecUseNsec3: Bool? = nil, status: CloudflareContracts37.Zones.Dnssec.Request.Update.Status? = nil) {
            self.dnssecMultiSigner = dnssecMultiSigner
            self.dnssecPresigned = dnssecPresigned
            self.dnssecUseNsec3 = dnssecUseNsec3
            self.status = status
        }
    }
}

extension CloudflareContracts37.Zones.Dnssec.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts37.Zones.Dnssec.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case disabled
        case other(String)
    }
}
