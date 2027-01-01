public import Cloudflare_Contracts_34
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Radar.Http.Summary {
    public struct DeviceType: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Summary {
    public var deviceType: Cloudflare.Path.Radar.Http.Summary.DeviceType { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Summary.DeviceType {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Summary.DeviceType.Request.GetQuery.BotClass]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Summary.DeviceType.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Summary.DeviceType.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Summary.DeviceType.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Summary.DeviceType.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Summary.DeviceType.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Summary.DeviceType.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Summary.DeviceType.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.Http.Summary.DeviceType.Reply.Get {
        try await self.contract.radar.http.summary.deviceType.get(
            CloudflareContracts34.Radar.Http.Summary.DeviceType.Request.GetQuery(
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

extension Cloudflare.Path.Radar.Http.Summary {
    public struct HttpProtocol: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Summary {
    public var httpProtocol: Cloudflare.Path.Radar.Http.Summary.HttpProtocol { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Summary.HttpProtocol {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Summary.HttpProtocol.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Summary.HttpProtocol.Request.GetQuery.DeviceType]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Summary.HttpProtocol.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Summary.HttpProtocol.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Summary.HttpProtocol.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Summary.HttpProtocol.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Summary.HttpProtocol.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Summary.HttpProtocol.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.Http.Summary.HttpProtocol.Reply.Get {
        try await self.contract.radar.http.summary.httpProtocol.get(
            CloudflareContracts34.Radar.Http.Summary.HttpProtocol.Request.GetQuery(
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

extension Cloudflare.Path.Radar.Http.Summary {
    public struct HttpVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Summary {
    public var httpVersion: Cloudflare.Path.Radar.Http.Summary.HttpVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Summary.HttpVersion {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Summary.HttpVersion.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Summary.HttpVersion.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Summary.HttpVersion.Request.GetQuery.HttpProtocol]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Summary.HttpVersion.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Summary.HttpVersion.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Summary.HttpVersion.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Summary.HttpVersion.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Summary.HttpVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.Http.Summary.HttpVersion.Reply.Get {
        try await self.contract.radar.http.summary.httpVersion.get(
            CloudflareContracts34.Radar.Http.Summary.HttpVersion.Request.GetQuery(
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

extension Cloudflare.Path.Radar.Http.Summary {
    public struct IpVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Summary {
    public var ipVersion: Cloudflare.Path.Radar.Http.Summary.IpVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Summary.IpVersion {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Summary.IpVersion.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Summary.IpVersion.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Summary.IpVersion.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Summary.IpVersion.Request.GetQuery.HttpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Summary.IpVersion.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Summary.IpVersion.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Summary.IpVersion.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Summary.IpVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesByIpVersionReply {
        try await self.contract.radar.http.summary.ipVersion.get(
            CloudflareContracts34.Radar.Http.Summary.IpVersion.Request.GetQuery(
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

extension Cloudflare.Path.Radar.Http.Summary {
    public struct Os: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Summary {
    public var os: Cloudflare.Path.Radar.Http.Summary.Os { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Summary.Os {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Summary.Os.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Summary.Os.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Summary.Os.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Summary.Os.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Summary.Os.Request.GetQuery.IpVersion]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Summary.Os.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Summary.Os.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Summary.Os.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.Http.Summary.Os.Reply.Get {
        try await self.contract.radar.http.summary.os.get(
            CloudflareContracts34.Radar.Http.Summary.Os.Request.GetQuery(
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

extension Cloudflare.Path.Radar.Http.Summary {
    public struct PostQuantum: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Summary {
    public var postQuantum: Cloudflare.Path.Radar.Http.Summary.PostQuantum { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Summary.PostQuantum {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Summary.PostQuantum.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Summary.PostQuantum.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Summary.PostQuantum.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Summary.PostQuantum.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Summary.PostQuantum.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Summary.PostQuantum.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Summary.PostQuantum.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Summary.PostQuantum.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Summary.PostQuantum.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesByDnssecReply {
        try await self.contract.radar.http.summary.postQuantum.get(
            CloudflareContracts34.Radar.Http.Summary.PostQuantum.Request.GetQuery(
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

extension Cloudflare.Path.Radar.Http.Summary {
    public struct TlsVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Summary {
    public var tlsVersion: Cloudflare.Path.Radar.Http.Summary.TlsVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Summary.TlsVersion {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Summary.TlsVersion.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Summary.TlsVersion.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Summary.TlsVersion.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Summary.TlsVersion.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Summary.TlsVersion.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Summary.TlsVersion.Request.GetQuery.Os]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Summary.TlsVersion.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Summary.TlsVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.Http.Summary.TlsVersion.Reply.Get {
        try await self.contract.radar.http.summary.tlsVersion.get(
            CloudflareContracts34.Radar.Http.Summary.TlsVersion.Request.GetQuery(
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

extension Cloudflare.Path.Radar.Http.Summary {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Http.Summary {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Http.Summary.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Http.Summary.Item {
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        apiTraffic: [CloudflareContracts34.Radar.Http.Summary.Request.GetQuery.ApiTraffic]? = nil,
        asCategory: [CloudflareContracts34.Radar.Http.Summary.Request.GetQuery.AsCategory]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Summary.Request.GetQuery.BotClass]? = nil,
        contentType: [CloudflareContracts34.Radar.Http.Summary.Request.GetQuery.ContentType]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Summary.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Summary.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Summary.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Summary.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Summary.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Summary.Request.GetQuery.TlsVersion]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts34.Radar.Http.Summary.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112SummaryReply {
        try await self.contract.radar.http.summary.get(
            dimension: self.dimension,
            CloudflareContracts34.Radar.Http.Summary.Request.GetQuery(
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

extension Cloudflare.Path.Radar.Http {
    public struct Timeseries: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http {
    public var timeseries: Cloudflare.Path.Radar.Http.Timeseries { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Timeseries {
    public func get(
        aggInterval: CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        normalization: CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.Normalization? = nil,
        apiTraffic: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.ApiTraffic]? = nil,
        asCategory: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.AsCategory]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.BotClass]? = nil,
        contentType: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.ContentType]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesReply {
        try await self.contract.radar.http.timeseries.get(
            CloudflareContracts34.Radar.Http.Timeseries.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                geoId: geoId,
                normalization: normalization,
                apiTraffic: apiTraffic,
                asCategory: asCategory,
                botClass: botClass,
                contentType: contentType,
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

extension Cloudflare.Path.Radar.Http {
    public struct TimeseriesGroups: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http {
    public var timeseriesGroups: Cloudflare.Path.Radar.Http.TimeseriesGroups { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups {
    public struct BotClass: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups {
    public var botClass: Cloudflare.Path.Radar.Http.TimeseriesGroups.BotClass { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups.BotClass {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetHttpTimeseriesGroupByBotClassReply {
        try await self.contract.radar.http.timeseriesGroups.botClass.get(
            CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                geoId: geoId,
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
    public struct Browser: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups {
    public var browser: Cloudflare.Path.Radar.Http.TimeseriesGroups.Browser { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.TimeseriesGroups.Browser {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        botClass: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.BotClass]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.BrowserFamily]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.http.timeseriesGroups.browser.get(
            CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Request.GetQuery(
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
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}
