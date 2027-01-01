public import Cloudflare_Calls_1
public import Cloudflare_Contracts_34
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Radar.Http.Top {
    public struct Locations: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Top {
    public var locations: Cloudflare.Path.Radar.Http.Top.Locations { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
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
        asCategory: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.AsCategory]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TopLocationsReply {
        try await self.contract.radar.http.top.locations.get(
            CloudflareContracts34.Radar.Http.Top.Locations.Request.GetQuery(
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
                browserFamily: browserFamily,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public struct BotClass: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public var botClass: Cloudflare.Path.Radar.Http.Top.Locations.BotClass { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public struct BrowserFamily: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public var browserFamily: Cloudflare.Path.Radar.Http.Top.Locations.BrowserFamily { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public struct DeviceType: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public var deviceType: Cloudflare.Path.Radar.Http.Top.Locations.DeviceType { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public struct HttpProtocol: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public var httpProtocol: Cloudflare.Path.Radar.Http.Top.Locations.HttpProtocol { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public struct HttpVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public var httpVersion: Cloudflare.Path.Radar.Http.Top.Locations.HttpVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public struct IpVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public var ipVersion: Cloudflare.Path.Radar.Http.Top.Locations.IpVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public struct Os: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public var os: Cloudflare.Path.Radar.Http.Top.Locations.Os { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public struct TlsVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public var tlsVersion: Cloudflare.Path.Radar.Http.Top.Locations.TlsVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public struct BotClassStep: Sendable {
        package let contract: CloudflareContracts.API
        package let botClass: String
    }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public func botClass(_ botClass: String) -> Cloudflare.Path.Radar.Http.Top.Locations.BotClassStep { .init(contract: contract, botClass: botClass) }
}

extension Cloudflare.Path.Radar.Http.Top.Locations.BotClassStep {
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
        asCategory: [CloudflareContracts34.Radar.Http.Top.Locations.BotClass.Request.GetQuery.AsCategory]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Top.Locations.BotClass.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Top.Locations.BotClass.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Top.Locations.BotClass.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Top.Locations.BotClass.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Top.Locations.BotClass.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Top.Locations.BotClass.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Top.Locations.BotClass.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Top.Locations.BotClass.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TopLocationsReply {
        try await self.contract.radar.http.top.locations.botClass.get(
            botClass: self.botClass,
            CloudflareContracts34.Radar.Http.Top.Locations.BotClass.Request.GetQuery(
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

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public struct BrowserFamilyStep: Sendable {
        package let contract: CloudflareContracts.API
        package let browserFamily: String
    }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public func browserFamily(_ browserFamily: String) -> Cloudflare.Path.Radar.Http.Top.Locations.BrowserFamilyStep { .init(contract: contract, browserFamily: browserFamily) }
}

extension Cloudflare.Path.Radar.Http.Top.Locations.BrowserFamilyStep {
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
        asCategory: [CloudflareContracts34.Radar.Http.Top.Locations.BrowserFamily.Request.GetQuery.AsCategory]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Top.Locations.BrowserFamily.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Top.Locations.BrowserFamily.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Top.Locations.BrowserFamily.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Top.Locations.BrowserFamily.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Top.Locations.BrowserFamily.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Top.Locations.BrowserFamily.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Top.Locations.BrowserFamily.Request.GetQuery.TlsVersion]? = nil,
        format: CloudflareContracts34.Radar.Http.Top.Locations.BrowserFamily.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TopLocationsReply {
        try await self.contract.radar.http.top.locations.browserFamily.get(
            browserFamily: self.browserFamily,
            CloudflareContracts34.Radar.Http.Top.Locations.BrowserFamily.Request.GetQuery(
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

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public struct DeviceTypeStep: Sendable {
        package let contract: CloudflareContracts.API
        package let deviceType: String
    }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public func deviceType(_ deviceType: String) -> Cloudflare.Path.Radar.Http.Top.Locations.DeviceTypeStep { .init(contract: contract, deviceType: deviceType) }
}

extension Cloudflare.Path.Radar.Http.Top.Locations.DeviceTypeStep {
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
        asCategory: [CloudflareContracts34.Radar.Http.Top.Locations.DeviceType.Request.GetQuery.AsCategory]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Top.Locations.DeviceType.Request.GetQuery.BotClass]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Top.Locations.DeviceType.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Top.Locations.DeviceType.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Top.Locations.DeviceType.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Top.Locations.DeviceType.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Top.Locations.DeviceType.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Top.Locations.DeviceType.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Top.Locations.DeviceType.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TopLocationsReply {
        try await self.contract.radar.http.top.locations.deviceType.get(
            deviceType: self.deviceType,
            CloudflareContracts34.Radar.Http.Top.Locations.DeviceType.Request.GetQuery(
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

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public struct HttpProtocolStep: Sendable {
        package let contract: CloudflareContracts.API
        package let httpProtocol: String
    }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public func httpProtocol(_ httpProtocol: String) -> Cloudflare.Path.Radar.Http.Top.Locations.HttpProtocolStep { .init(contract: contract, httpProtocol: httpProtocol) }
}

extension Cloudflare.Path.Radar.Http.Top.Locations.HttpProtocolStep {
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
        asCategory: [CloudflareContracts34.Radar.Http.Top.Locations.HttpProtocol.Request.GetQuery.AsCategory]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Top.Locations.HttpProtocol.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Top.Locations.HttpProtocol.Request.GetQuery.DeviceType]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Top.Locations.HttpProtocol.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Top.Locations.HttpProtocol.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Top.Locations.HttpProtocol.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Top.Locations.HttpProtocol.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Top.Locations.HttpProtocol.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Top.Locations.HttpProtocol.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TopLocationsReply {
        try await self.contract.radar.http.top.locations.httpProtocol.get(
            httpProtocol: self.httpProtocol,
            CloudflareContracts34.Radar.Http.Top.Locations.HttpProtocol.Request.GetQuery(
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

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public struct HttpVersionStep: Sendable {
        package let contract: CloudflareContracts.API
        package let httpVersion: String
    }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public func httpVersion(_ httpVersion: String) -> Cloudflare.Path.Radar.Http.Top.Locations.HttpVersionStep { .init(contract: contract, httpVersion: httpVersion) }
}

extension Cloudflare.Path.Radar.Http.Top.Locations.HttpVersionStep {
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
        asCategory: [CloudflareContracts34.Radar.Http.Top.Locations.HttpVersion.Request.GetQuery.AsCategory]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Top.Locations.HttpVersion.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Top.Locations.HttpVersion.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Top.Locations.HttpVersion.Request.GetQuery.HttpProtocol]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Top.Locations.HttpVersion.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Top.Locations.HttpVersion.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Top.Locations.HttpVersion.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Top.Locations.HttpVersion.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Top.Locations.HttpVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TopLocationsReply {
        try await self.contract.radar.http.top.locations.httpVersion.get(
            httpVersion: self.httpVersion,
            CloudflareContracts34.Radar.Http.Top.Locations.HttpVersion.Request.GetQuery(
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

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public struct IpVersionStep: Sendable {
        package let contract: CloudflareContracts.API
        package let ipVersion: String
    }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public func ipVersion(_ ipVersion: String) -> Cloudflare.Path.Radar.Http.Top.Locations.IpVersionStep { .init(contract: contract, ipVersion: ipVersion) }
}

extension Cloudflare.Path.Radar.Http.Top.Locations.IpVersionStep {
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
        asCategory: [CloudflareContracts34.Radar.Http.Top.Locations.IpVersion.Request.GetQuery.AsCategory]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Top.Locations.IpVersion.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Top.Locations.IpVersion.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Top.Locations.IpVersion.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Top.Locations.IpVersion.Request.GetQuery.HttpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Top.Locations.IpVersion.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Top.Locations.IpVersion.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Top.Locations.IpVersion.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Top.Locations.IpVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TopLocationsReply {
        try await self.contract.radar.http.top.locations.ipVersion.get(
            ipVersion: self.ipVersion,
            CloudflareContracts34.Radar.Http.Top.Locations.IpVersion.Request.GetQuery(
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

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public struct OsStep: Sendable {
        package let contract: CloudflareContracts.API
        package let os: String
    }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public func os(_ os: String) -> Cloudflare.Path.Radar.Http.Top.Locations.OsStep { .init(contract: contract, os: os) }
}

extension Cloudflare.Path.Radar.Http.Top.Locations.OsStep {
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
        asCategory: [CloudflareContracts34.Radar.Http.Top.Locations.Os.Request.GetQuery.AsCategory]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Top.Locations.Os.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Top.Locations.Os.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Top.Locations.Os.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Top.Locations.Os.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Top.Locations.Os.Request.GetQuery.IpVersion]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Top.Locations.Os.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Top.Locations.Os.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Top.Locations.Os.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TopLocationsReply {
        try await self.contract.radar.http.top.locations.os.get(
            os: self.os,
            CloudflareContracts34.Radar.Http.Top.Locations.Os.Request.GetQuery(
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

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public struct TlsVersionStep: Sendable {
        package let contract: CloudflareContracts.API
        package let tlsVersion: String
    }
}

extension Cloudflare.Path.Radar.Http.Top.Locations {
    public func tlsVersion(_ tlsVersion: String) -> Cloudflare.Path.Radar.Http.Top.Locations.TlsVersionStep { .init(contract: contract, tlsVersion: tlsVersion) }
}

extension Cloudflare.Path.Radar.Http.Top.Locations.TlsVersionStep {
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
        asCategory: [CloudflareContracts34.Radar.Http.Top.Locations.TlsVersion.Request.GetQuery.AsCategory]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Top.Locations.TlsVersion.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Top.Locations.TlsVersion.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Top.Locations.TlsVersion.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Top.Locations.TlsVersion.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Top.Locations.TlsVersion.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Top.Locations.TlsVersion.Request.GetQuery.Os]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Top.Locations.TlsVersion.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Top.Locations.TlsVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TopLocationsReply {
        try await self.contract.radar.http.top.locations.tlsVersion.get(
            tlsVersion: self.tlsVersion,
            CloudflareContracts34.Radar.Http.Top.Locations.TlsVersion.Request.GetQuery(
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

extension Cloudflare.Path.Radar {
    public struct LeakedCredentialChecks: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var leakedCredentialChecks: Cloudflare.Path.Radar.LeakedCredentialChecks { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.LeakedCredentialChecks {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.LeakedCredentialChecks {
    public var summary: Cloudflare.Path.Radar.LeakedCredentialChecks.Summary { .init(contract: contract) }
}
