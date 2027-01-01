public import Cloudflare_Calls_1
public import Cloudflare_Contracts_34
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Radar.Http.TimeseriesGroups {
    public struct BrowserFamily: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups {
    public var browserFamily: Cloudflare.Path.Radar.Http.TimeseriesGroups.BrowserFamily { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups.BrowserFamily {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.TlsVersion]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.http.timeseriesGroups.browserFamily.get(
            CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Request.GetQuery(
                aggInterval: aggInterval,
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
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups {
    public struct DeviceType: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups {
    public var deviceType: Cloudflare.Path.Radar.Http.TimeseriesGroups.DeviceType { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups.DeviceType {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.BotClass]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Reply.Get {
        try await self.contract.radar.http.timeseriesGroups.deviceType.get(
            CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                geoId: geoId,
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

extension Cloudflare.Path.Radar.Http.TimeseriesGroups {
    public struct HttpProtocol: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups {
    public var httpProtocol: Cloudflare.Path.Radar.Http.TimeseriesGroups.HttpProtocol { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups.HttpProtocol {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.DeviceType]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Reply.Get {
        try await self.contract.radar.http.timeseriesGroups.httpProtocol.get(
            CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Request.GetQuery(
                aggInterval: aggInterval,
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

extension Cloudflare.Path.Radar.Http.TimeseriesGroups {
    public struct HttpVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups {
    public var httpVersion: Cloudflare.Path.Radar.Http.TimeseriesGroups.HttpVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups.HttpVersion {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.HttpProtocol]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer7TimeseriesGroupByHttpVersionReply {
        try await self.contract.radar.http.timeseriesGroups.httpVersion.get(
            CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Request.GetQuery(
                aggInterval: aggInterval,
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
                ipVersion: ipVersion,
                os: os,
                tlsVersion: tlsVersion,
                browserFamily: browserFamily,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups {
    public struct IpVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups {
    public var ipVersion: Cloudflare.Path.Radar.Http.TimeseriesGroups.IpVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups.IpVersion {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.HttpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer3TimeseriesGroupByIpVersionReply {
        try await self.contract.radar.http.timeseriesGroups.ipVersion.get(
            CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Request.GetQuery(
                aggInterval: aggInterval,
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
                os: os,
                tlsVersion: tlsVersion,
                browserFamily: browserFamily,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups {
    public struct Os: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups {
    public var os: Cloudflare.Path.Radar.Http.TimeseriesGroups.Os { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups.Os {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.IpVersion]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.http.timeseriesGroups.os.get(
            CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Request.GetQuery(
                aggInterval: aggInterval,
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
                tlsVersion: tlsVersion,
                browserFamily: browserFamily,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups {
    public struct PostQuantum: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups {
    public var postQuantum: Cloudflare.Path.Radar.Http.TimeseriesGroups.PostQuantum { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups.PostQuantum {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Reply.Get {
        try await self.contract.radar.http.timeseriesGroups.postQuantum.get(
            CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Request.GetQuery(
                aggInterval: aggInterval,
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

extension Cloudflare.Path.Radar.Http.TimeseriesGroups {
    public struct TlsVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups {
    public var tlsVersion: Cloudflare.Path.Radar.Http.TimeseriesGroups.TlsVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups.TlsVersion {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.Os]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Reply.Get {
        try await self.contract.radar.http.timeseriesGroups.tlsVersion.get(
            CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Request.GetQuery(
                aggInterval: aggInterval,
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
                browserFamily: browserFamily,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Http.TimeseriesGroups.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups.Item {
    public func get(
        aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        apiTraffic: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.ApiTraffic]? = nil,
        asCategory: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.AsCategory]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.BotClass]? = nil,
        contentType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.ContentType]? = nil,
        limitPerGroup: Int64? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.HttpVersion]? = nil,
        normalization: CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.Normalization? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.TlsVersion]? = nil,
        format: CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.http.timeseriesGroups.get(
            dimension: self.dimension,
            CloudflareContracts34.Radar.Http.TimeseriesGroups.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                geoId: geoId,
                apiTraffic: apiTraffic,
                asCategory: asCategory,
                botClass: botClass,
                contentType: contentType,
                limitPerGroup: limitPerGroup,
                deviceType: deviceType,
                httpProtocol: httpProtocol,
                httpVersion: httpVersion,
                normalization: normalization,
                ipVersion: ipVersion,
                os: os,
                tlsVersion: tlsVersion,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Http {
    public struct Top: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http {
    public var top: Cloudflare.Path.Radar.Http.Top { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Top {
    public struct Ases: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Top {
    public var ases: Cloudflare.Path.Radar.Http.Top.Ases { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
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
        asCategory: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.AsCategory]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsTopAsesReply {
        try await self.contract.radar.http.top.ases.get(
            CloudflareContracts34.Radar.Http.Top.Ases.Request.GetQuery(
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

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public struct BotClass: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Top.Ases {
    public var botClass: Cloudflare.Path.Radar.Http.Top.Ases.BotClass { .init(contract: contract) }
}
