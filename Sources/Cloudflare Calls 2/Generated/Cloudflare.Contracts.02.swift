public import Cloudflare_Calls_1
public import Cloudflare_Contracts_34
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public struct BrowserFamily: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public var browserFamily: Cloudflare.Path.Radar.Http.Top.Ases.BrowserFamily { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public struct DeviceType: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public var deviceType: Cloudflare.Path.Radar.Http.Top.Ases.DeviceType { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public struct HttpProtocol: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public var httpProtocol: Cloudflare.Path.Radar.Http.Top.Ases.HttpProtocol { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public struct HttpVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public var httpVersion: Cloudflare.Path.Radar.Http.Top.Ases.HttpVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public struct IpVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public var ipVersion: Cloudflare.Path.Radar.Http.Top.Ases.IpVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public struct Os: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public var os: Cloudflare.Path.Radar.Http.Top.Ases.Os { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public struct TlsVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public var tlsVersion: Cloudflare.Path.Radar.Http.Top.Ases.TlsVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public struct BotClassStep: Sendable {
        package let contract: CloudflareContracts.API
        package let botClass: String
    }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public func botClass(_ botClass: String) -> Cloudflare.Path.Radar.Http.Top.Ases.BotClassStep { .init(contract: contract, botClass: botClass) }
}

extension Cloudflare.Path.Radar.Http.Top.Ases.BotClassStep {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        asCategory: [CloudflareContracts34.Radar.Http.Top.Ases.BotClass.Request.GetQuery.AsCategory]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Top.Ases.BotClass.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Top.Ases.BotClass.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Top.Ases.BotClass.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Top.Ases.BotClass.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Top.Ases.BotClass.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Top.Ases.BotClass.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Top.Ases.BotClass.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Top.Ases.BotClass.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsTopAsesReply {
        try await self.contract.radar.http.top.ases.botClass.get(
            botClass: self.botClass,
            CloudflareContracts34.Radar.Http.Top.Ases.BotClass.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                geoId: geoId,
                asCategory: asCategory,
                deviceType: deviceType,
                httpProtocol: httpProtocol,
                httpVersion: httpVersion,
                ipVersion: ipVersion,
                os: os,
                tlsVersion: tlsVersion,
                browserFamily: browserFamily,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public struct BrowserFamilyStep: Sendable {
        package let contract: CloudflareContracts.API
        package let browserFamily: String
    }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public func browserFamily(_ browserFamily: String) -> Cloudflare.Path.Radar.Http.Top.Ases.BrowserFamilyStep { .init(contract: contract, browserFamily: browserFamily) }
}

extension Cloudflare.Path.Radar.Http.Top.Ases.BrowserFamilyStep {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        asCategory: [CloudflareContracts34.Radar.Http.Top.Ases.BrowserFamily.Request.GetQuery.AsCategory]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Top.Ases.BrowserFamily.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Top.Ases.BrowserFamily.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Top.Ases.BrowserFamily.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Top.Ases.BrowserFamily.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Top.Ases.BrowserFamily.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Top.Ases.BrowserFamily.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Top.Ases.BrowserFamily.Request.GetQuery.TlsVersion]? = nil,
        format: CloudflareContracts34.Radar.Http.Top.Ases.BrowserFamily.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsTopAsesReply {
        try await self.contract.radar.http.top.ases.browserFamily.get(
            browserFamily: self.browserFamily,
            CloudflareContracts34.Radar.Http.Top.Ases.BrowserFamily.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                geoId: geoId,
                asCategory: asCategory,
                botClass: botClass,
                deviceType: deviceType,
                httpProtocol: httpProtocol,
                httpVersion: httpVersion,
                ipVersion: ipVersion,
                os: os,
                tlsVersion: tlsVersion,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public struct DeviceTypeStep: Sendable {
        package let contract: CloudflareContracts.API
        package let deviceType: String
    }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public func deviceType(_ deviceType: String) -> Cloudflare.Path.Radar.Http.Top.Ases.DeviceTypeStep { .init(contract: contract, deviceType: deviceType) }
}

extension Cloudflare.Path.Radar.Http.Top.Ases.DeviceTypeStep {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        asCategory: [CloudflareContracts34.Radar.Http.Top.Ases.DeviceType.Request.GetQuery.AsCategory]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Top.Ases.DeviceType.Request.GetQuery.BotClass]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Top.Ases.DeviceType.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Top.Ases.DeviceType.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Top.Ases.DeviceType.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Top.Ases.DeviceType.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Top.Ases.DeviceType.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Top.Ases.DeviceType.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Top.Ases.DeviceType.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsTopAsesReply {
        try await self.contract.radar.http.top.ases.deviceType.get(
            deviceType: self.deviceType,
            CloudflareContracts34.Radar.Http.Top.Ases.DeviceType.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                geoId: geoId,
                asCategory: asCategory,
                botClass: botClass,
                httpProtocol: httpProtocol,
                httpVersion: httpVersion,
                ipVersion: ipVersion,
                os: os,
                tlsVersion: tlsVersion,
                browserFamily: browserFamily,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public struct HttpProtocolStep: Sendable {
        package let contract: CloudflareContracts.API
        package let httpProtocol: String
    }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public func httpProtocol(_ httpProtocol: String) -> Cloudflare.Path.Radar.Http.Top.Ases.HttpProtocolStep { .init(contract: contract, httpProtocol: httpProtocol) }
}

extension Cloudflare.Path.Radar.Http.Top.Ases.HttpProtocolStep {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        asCategory: [CloudflareContracts34.Radar.Http.Top.Ases.HttpProtocol.Request.GetQuery.AsCategory]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Top.Ases.HttpProtocol.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Top.Ases.HttpProtocol.Request.GetQuery.DeviceType]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Top.Ases.HttpProtocol.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Top.Ases.HttpProtocol.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Top.Ases.HttpProtocol.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Top.Ases.HttpProtocol.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Top.Ases.HttpProtocol.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Top.Ases.HttpProtocol.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsTopAsesReply {
        try await self.contract.radar.http.top.ases.httpProtocol.get(
            httpProtocol: self.httpProtocol,
            CloudflareContracts34.Radar.Http.Top.Ases.HttpProtocol.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                geoId: geoId,
                asCategory: asCategory,
                botClass: botClass,
                deviceType: deviceType,
                httpVersion: httpVersion,
                ipVersion: ipVersion,
                os: os,
                tlsVersion: tlsVersion,
                browserFamily: browserFamily,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public struct HttpVersionStep: Sendable {
        package let contract: CloudflareContracts.API
        package let httpVersion: String
    }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public func httpVersion(_ httpVersion: String) -> Cloudflare.Path.Radar.Http.Top.Ases.HttpVersionStep { .init(contract: contract, httpVersion: httpVersion) }
}

extension Cloudflare.Path.Radar.Http.Top.Ases.HttpVersionStep {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        asCategory: [CloudflareContracts34.Radar.Http.Top.Ases.HttpVersion.Request.GetQuery.AsCategory]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Top.Ases.HttpVersion.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Top.Ases.HttpVersion.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Top.Ases.HttpVersion.Request.GetQuery.HttpProtocol]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Top.Ases.HttpVersion.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Top.Ases.HttpVersion.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Top.Ases.HttpVersion.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Top.Ases.HttpVersion.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Top.Ases.HttpVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsTopAsesReply {
        try await self.contract.radar.http.top.ases.httpVersion.get(
            httpVersion: self.httpVersion,
            CloudflareContracts34.Radar.Http.Top.Ases.HttpVersion.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                geoId: geoId,
                asCategory: asCategory,
                botClass: botClass,
                deviceType: deviceType,
                httpProtocol: httpProtocol,
                ipVersion: ipVersion,
                os: os,
                tlsVersion: tlsVersion,
                browserFamily: browserFamily,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public struct IpVersionStep: Sendable {
        package let contract: CloudflareContracts.API
        package let ipVersion: String
    }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public func ipVersion(_ ipVersion: String) -> Cloudflare.Path.Radar.Http.Top.Ases.IpVersionStep { .init(contract: contract, ipVersion: ipVersion) }
}

extension Cloudflare.Path.Radar.Http.Top.Ases.IpVersionStep {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        asCategory: [CloudflareContracts34.Radar.Http.Top.Ases.IpVersion.Request.GetQuery.AsCategory]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Top.Ases.IpVersion.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Top.Ases.IpVersion.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Top.Ases.IpVersion.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Top.Ases.IpVersion.Request.GetQuery.HttpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Top.Ases.IpVersion.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Top.Ases.IpVersion.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Top.Ases.IpVersion.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Top.Ases.IpVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsTopAsesReply {
        try await self.contract.radar.http.top.ases.ipVersion.get(
            ipVersion: self.ipVersion,
            CloudflareContracts34.Radar.Http.Top.Ases.IpVersion.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                geoId: geoId,
                asCategory: asCategory,
                botClass: botClass,
                deviceType: deviceType,
                httpProtocol: httpProtocol,
                httpVersion: httpVersion,
                os: os,
                tlsVersion: tlsVersion,
                browserFamily: browserFamily,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public struct OsStep: Sendable {
        package let contract: CloudflareContracts.API
        package let os: String
    }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public func os(_ os: String) -> Cloudflare.Path.Radar.Http.Top.Ases.OsStep { .init(contract: contract, os: os) }
}

extension Cloudflare.Path.Radar.Http.Top.Ases.OsStep {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        asCategory: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.AsCategory]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.IpVersion]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsTopAsesReply {
        try await self.contract.radar.http.top.ases.os.get(
            os: self.os,
            CloudflareContracts34.Radar.Http.Top.Ases.Os.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                geoId: geoId,
                asCategory: asCategory,
                botClass: botClass,
                deviceType: deviceType,
                httpProtocol: httpProtocol,
                httpVersion: httpVersion,
                ipVersion: ipVersion,
                tlsVersion: tlsVersion,
                browserFamily: browserFamily,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public struct TlsVersionStep: Sendable {
        package let contract: CloudflareContracts.API
        package let tlsVersion: String
    }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public func tlsVersion(_ tlsVersion: String) -> Cloudflare.Path.Radar.Http.Top.Ases.TlsVersionStep { .init(contract: contract, tlsVersion: tlsVersion) }
}

extension Cloudflare.Path.Radar.Http.Top.Ases.TlsVersionStep {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        asCategory: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.AsCategory]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.Os]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsTopAsesReply {
        try await self.contract.radar.http.top.ases.tlsVersion.get(
            tlsVersion: self.tlsVersion,
            CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                geoId: geoId,
                asCategory: asCategory,
                botClass: botClass,
                deviceType: deviceType,
                httpProtocol: httpProtocol,
                httpVersion: httpVersion,
                ipVersion: ipVersion,
                os: os,
                browserFamily: browserFamily,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Http.Top {
    public struct Browser: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Top {
    public var browser: Cloudflare.Path.Radar.Http.Top.Browser { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Top.Browser {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Top.Browser.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Top.Browser.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Top.Browser.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Top.Browser.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Top.Browser.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Top.Browser.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Top.Browser.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Top.Browser.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Top.Browser.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer3TopIndustriesReply {
        try await self.contract.radar.http.top.browser.get(
            CloudflareContracts34.Radar.Http.Top.Browser.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                geoId: geoId,
                botClass: botClass,
                deviceType: deviceType,
                httpProtocol: httpProtocol,
                httpVersion: httpVersion,
                ipVersion: ipVersion,
                os: os,
                tlsVersion: tlsVersion,
                browserFamily: browserFamily,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Http.Top {
    public struct BrowserFamily: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Top {
    public var browserFamily: Cloudflare.Path.Radar.Http.Top.BrowserFamily { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Top.BrowserFamily {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Top.BrowserFamily.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Top.BrowserFamily.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Top.BrowserFamily.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Top.BrowserFamily.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Top.BrowserFamily.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Top.BrowserFamily.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Top.BrowserFamily.Request.GetQuery.TlsVersion]? = nil,
        format: CloudflareContracts34.Radar.Http.Top.BrowserFamily.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer3TopIndustriesReply {
        try await self.contract.radar.http.top.browserFamily.get(
            CloudflareContracts34.Radar.Http.Top.BrowserFamily.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                geoId: geoId,
                botClass: botClass,
                deviceType: deviceType,
                httpProtocol: httpProtocol,
                httpVersion: httpVersion,
                ipVersion: ipVersion,
                os: os,
                tlsVersion: tlsVersion,
                format: format
            )
        )
    }
}
