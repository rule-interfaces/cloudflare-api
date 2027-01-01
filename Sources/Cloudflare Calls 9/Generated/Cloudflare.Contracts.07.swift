public import Cloudflare_Calls_1
public import Cloudflare_Calls_8
public import Cloudflare_Contracts_41
public import Cloudflare_Contracts_42
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Zone.SmartShield {
    public struct Healthchecks: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SmartShield {
    public var healthchecks: Cloudflare.Path.Zone.SmartShield.Healthchecks { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SmartShield.Healthchecks {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.SmartshieldResponseCollection {
        try await self.contract.zones.smartShield.healthchecks.list(zoneId: self.zoneId, CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(
        address: String,
        name: String,
        checkRegions: [CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.Create.CheckRegions]? = nil,
        consecutiveFails: Int64? = nil,
        consecutiveSuccesses: Int64? = nil,
        description: String? = nil,
        httpConfig: Cloudflare.SmartshieldHttpConfig? = nil,
        interval: Int64? = nil,
        retries: Int64? = nil,
        suspended: Bool? = nil,
        tcpConfig: Cloudflare.SmartshieldTcpConfig? = nil,
        timeout: Int64? = nil,
        type: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SmartshieldSingleHcResponse {
        try await self.contract.zones.smartShield.healthchecks.create(
            zoneId: self.zoneId,
            CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.Create(
                address: address,
                name: name,
                checkRegions: checkRegions,
                consecutiveFails: consecutiveFails,
                consecutiveSuccesses: consecutiveSuccesses,
                description: description,
                httpConfig: httpConfig,
                interval: interval,
                retries: retries,
                suspended: suspended,
                tcpConfig: tcpConfig,
                timeout: timeout,
                type: type
            )
        )
    }
}

extension Cloudflare.Path.Zone.SmartShield {
    public struct Healthcheck: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let healthcheckId: String
    }
}

extension Cloudflare.Path.Zone.SmartShield {
    public func healthcheck(_ healthcheckId: String) -> Cloudflare.Path.Zone.SmartShield.Healthcheck { .init(contract: contract, zoneId: zoneId, healthcheckId: healthcheckId) }
}

extension Cloudflare.Path.Zone.SmartShield.Healthcheck {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.SmartshieldSingleHcResponse {
        try await self.contract.zones.smartShield.healthchecks.get(zoneId: self.zoneId, healthcheckId: self.healthcheckId)
    }

    public func replace(
        errors: [Cloudflare.CodedMessage],
        messages: [Cloudflare.CodedMessage],
        result: Cloudflare.SmartshieldHealthchecks
    ) async throws(Cloudflare.Failure) -> Cloudflare.SmartshieldSingleHcResponse {
        try await self.contract.zones.smartShield.healthchecks.replace(
            zoneId: self.zoneId,
            healthcheckId: self.healthcheckId,
            CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.Replace(errors: errors, messages: messages, result: result)
        )
    }

    public func update(
        address: String,
        name: String,
        checkRegions: [CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.Update.CheckRegions]? = nil,
        consecutiveFails: Int64? = nil,
        consecutiveSuccesses: Int64? = nil,
        description: String? = nil,
        httpConfig: Cloudflare.SmartshieldHttpConfig? = nil,
        interval: Int64? = nil,
        retries: Int64? = nil,
        suspended: Bool? = nil,
        tcpConfig: Cloudflare.SmartshieldTcpConfig? = nil,
        timeout: Int64? = nil,
        type: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SmartshieldSingleHcResponse {
        try await self.contract.zones.smartShield.healthchecks.update(
            zoneId: self.zoneId,
            healthcheckId: self.healthcheckId,
            CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.Update(
                address: address,
                name: name,
                checkRegions: checkRegions,
                consecutiveFails: consecutiveFails,
                consecutiveSuccesses: consecutiveSuccesses,
                description: description,
                httpConfig: httpConfig,
                interval: interval,
                retries: retries,
                suspended: suspended,
                tcpConfig: tcpConfig,
                timeout: timeout,
                type: type
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.SmartshieldSingleHcIdResponse {
        try await self.contract.zones.smartShield.healthchecks.delete(zoneId: self.zoneId, healthcheckId: self.healthcheckId)
    }
}

extension Cloudflare.Path.Zone {
    public struct Snippets: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var snippets: Cloudflare.Path.Zone.Snippets { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Snippets {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Snippets.Reply.List {
        try await self.contract.zones.snippets.list(zoneId: self.zoneId, CloudflareContracts41.Zones.Snippets.Request.ListQuery(page: page, perPage: perPage))
    }
}

extension Cloudflare.Path.Zone.Snippets {
    public struct SnippetRules: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Snippets {
    public var snippetRules: Cloudflare.Path.Zone.Snippets.SnippetRules { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Snippets.SnippetRules {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.List {
        try await self.contract.zones.snippets.snippetRules.list(zoneId: self.zoneId)
    }

    public func replace(
        rules: [CloudflareContracts41.Zones.Snippets.SnippetRules.Request.Replace.Rules]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Replace {
        try await self.contract.zones.snippets.snippetRules.replace(zoneId: self.zoneId, CloudflareContracts41.Zones.Snippets.SnippetRules.Request.Replace(rules: rules))
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Delete {
        try await self.contract.zones.snippets.snippetRules.delete(zoneId: self.zoneId)
    }
}

extension Cloudflare.Path.Zone {
    public struct Spectrum: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var spectrum: Cloudflare.Path.Zone.Spectrum { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Spectrum {
    public struct Analytics: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Spectrum {
    public var analytics: Cloudflare.Path.Zone.Spectrum.Analytics { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Spectrum.Analytics {
    public struct Aggregate: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Spectrum.Analytics {
    public var aggregate: Cloudflare.Path.Zone.Spectrum.Analytics.Aggregate { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Spectrum.Analytics.Aggregate {
    public struct Current: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Spectrum.Analytics.Aggregate {
    public var current: Cloudflare.Path.Zone.Spectrum.Analytics.Aggregate.Current { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Spectrum.Analytics.Aggregate.Current {
    public func list(appId: String? = nil, coloName: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.SpectrumAnalyticsQueryResponseAggregate {
        try await self.contract.zones.spectrum.analytics.aggregate.current.list(
            zoneId: self.zoneId,
            CloudflareContracts41.Zones.Spectrum.Analytics.Aggregate.Current.Request.ListQuery(appId: appId, coloName: coloName)
        )
    }
}

extension Cloudflare.Path.Zone.Spectrum.Analytics {
    public struct Events: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Spectrum.Analytics {
    public var events: Cloudflare.Path.Zone.Spectrum.Analytics.Events { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Spectrum.Analytics.Events {
    public struct Bytime: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Spectrum.Analytics.Events {
    public var bytime: Cloudflare.Path.Zone.Spectrum.Analytics.Events.Bytime { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Spectrum.Analytics.Events.Bytime {
    public func get(
        timeDelta: CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime.Request.GetQuery.TimeDelta,
        dimensions: [CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime.Request.GetQuery.Dimensions]? = nil,
        sort: [String]? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        metrics: [CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime.Request.GetQuery.Metrics]? = nil,
        filters: String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SpectrumAnalyticsQueryResponseSingle {
        try await self.contract.zones.spectrum.analytics.events.bytime.get(
            zoneId: self.zoneId,
            CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime.Request.GetQuery(
                timeDelta: timeDelta,
                dimensions: dimensions,
                sort: sort,
                until: until,
                metrics: metrics,
                filters: filters,
                since: since
            )
        )
    }
}

extension Cloudflare.Path.Zone.Spectrum.Analytics.Events {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Spectrum.Analytics.Events {
    public var summary: Cloudflare.Path.Zone.Spectrum.Analytics.Events.Summary { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Spectrum.Analytics.Events.Summary {
    public func get(
        dimensions: [CloudflareContracts41.Zones.Spectrum.Analytics.Events.Summary.Request.GetQuery.Dimensions]? = nil,
        sort: [String]? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        metrics: [CloudflareContracts41.Zones.Spectrum.Analytics.Events.Summary.Request.GetQuery.Metrics]? = nil,
        filters: String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SpectrumAnalyticsQueryResponseSingle {
        try await self.contract.zones.spectrum.analytics.events.summary.get(
            zoneId: self.zoneId,
            CloudflareContracts41.Zones.Spectrum.Analytics.Events.Summary.Request.GetQuery(dimensions: dimensions, sort: sort, until: until, metrics: metrics, filters: filters, since: since)
        )
    }
}

extension Cloudflare.Path.Zone.Spectrum {
    public struct Apps: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Spectrum {
    public var apps: Cloudflare.Path.Zone.Spectrum.Apps { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Spectrum.Apps {
    public func get(
        page: Int64? = nil,
        perPage: Int64? = nil,
        direction: CloudflareContracts41.Zones.Spectrum.Apps.Request.GetZoneIdQuery.Direction? = nil,
        order: CloudflareContracts41.Zones.Spectrum.Apps.Request.GetZoneIdQuery.Order? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SpectrumConfigAppConfigCollection {
        try await self.contract.zones.spectrum.apps.get(
            zoneId: self.zoneId,
            CloudflareContracts41.Zones.Spectrum.Apps.Request.GetZoneIdQuery(page: page, perPage: perPage, direction: direction, order: order)
        )
    }

    public func create(_ request: Cloudflare.SpectrumConfigUpdateAppConfig) async throws(Cloudflare.Failure) -> Cloudflare.SpectrumConfigAppConfigSingle {
        try await self.contract.zones.spectrum.apps.create(zoneId: self.zoneId, request)
    }
}

extension Cloudflare.Path.Zone.Spectrum {
    public struct Protocols: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Spectrum {
    public var protocols: Cloudflare.Path.Zone.Spectrum.Protocols { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Spectrum.Protocols {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.SpectrumConfigProtocolCollection { try await self.contract.zones.spectrum.protocols.list(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.Spectrum {
    public struct App: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Zone.Spectrum {
    public func app(_ appId: String) -> Cloudflare.Path.Zone.Spectrum.App { .init(contract: contract, zoneId: zoneId, appId: appId) }
}

extension Cloudflare.Path.Zone.Spectrum.App {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.SpectrumConfigAppConfigSingle { try await self.contract.zones.spectrum.apps.get(zoneId: self.zoneId, appId: self.appId) }

    public func replace(_ request: Cloudflare.SpectrumConfigUpdateAppConfig) async throws(Cloudflare.Failure) -> Cloudflare.SpectrumConfigAppConfigSingle {
        try await self.contract.zones.spectrum.apps.replace(zoneId: self.zoneId, appId: self.appId, request)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.SpectrumConfigApiResponseSingleId {
        try await self.contract.zones.spectrum.apps.delete(zoneId: self.zoneId, appId: self.appId)
    }
}

extension Cloudflare.Path.Zone {
    public struct SpeedApi: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var speedApi: Cloudflare.Path.Zone.SpeedApi { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SpeedApi {
    public struct Availabilities: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SpeedApi {
    public var availabilities: Cloudflare.Path.Zone.SpeedApi.Availabilities { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SpeedApi.Availabilities {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ObservatoryAvailabilitiesResponse { try await self.contract.zones.speedApi.availabilities.get(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.SpeedApi {
    public struct Pages: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SpeedApi {
    public var pages: Cloudflare.Path.Zone.SpeedApi.Pages { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SpeedApi.Pages {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.ObservatoryPagesResponseCollection { try await self.contract.zones.speedApi.pages.list(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.SpeedApi.Pages {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let url: String
    }
}

extension Cloudflare.Path.Zone.SpeedApi.Pages {
    public func callAsFunction(_ url: String) -> Cloudflare.Path.Zone.SpeedApi.Pages.Item { .init(contract: contract, zoneId: zoneId, url: url) }
}

extension Cloudflare.Path.Zone.SpeedApi.Pages.Item {
    public struct Tests: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let url: String
    }
}

extension Cloudflare.Path.Zone.SpeedApi.Pages.Item {
    public var tests: Cloudflare.Path.Zone.SpeedApi.Pages.Item.Tests { .init(contract: contract, zoneId: zoneId, url: url) }
}

extension Cloudflare.Path.Zone.SpeedApi.Pages.Item.Tests {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        region: CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.ListQuery.Region? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ObservatoryPageTestResponseCollection {
        try await self.contract.zones.speedApi.pages.tests.list(
            zoneId: self.zoneId,
            url: self.url,
            CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.ListQuery(page: page, perPage: perPage, region: region)
        )
    }

    public func create(region: CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.Create.Region? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ObservatoryPageTestResponseSingle {
        try await self.contract.zones.speedApi.pages.tests.create(zoneId: self.zoneId, url: self.url, CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.Create(region: region))
    }

    public func delete(region: CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.DeleteQuery.Region? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ObservatoryCountResponse {
        try await self.contract.zones.speedApi.pages.tests.delete(zoneId: self.zoneId, url: self.url, CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Request.DeleteQuery(region: region))
    }
}

extension Cloudflare.Path.Zone.SpeedApi.Pages.Item {
    public struct Trend: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let url: String
    }
}

extension Cloudflare.Path.Zone.SpeedApi.Pages.Item {
    public var trend: Cloudflare.Path.Zone.SpeedApi.Pages.Item.Trend { .init(contract: contract, zoneId: zoneId, url: url) }
}

extension Cloudflare.Path.Zone.SpeedApi.Pages.Item.Trend {
    public func get(
        region: CloudflareContracts41.Zones.SpeedApi.Pages.Trend.Request.GetQuery.Region,
        deviceType: CloudflareContracts41.Zones.SpeedApi.Pages.Trend.Request.GetQuery.DeviceType,
        start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        tz: String,
        metrics: String,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ObservatoryTrendResponse {
        try await self.contract.zones.speedApi.pages.trend.get(
            zoneId: self.zoneId,
            url: self.url,
            CloudflareContracts41.Zones.SpeedApi.Pages.Trend.Request.GetQuery(region: region, deviceType: deviceType, start: start, tz: tz, metrics: metrics, end: end)
        )
    }
}

extension Cloudflare.Path.Zone.SpeedApi.Pages.Item {
    public struct Test: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let url: String
        package let testId: String
    }
}

extension Cloudflare.Path.Zone.SpeedApi.Pages.Item {
    public func test(_ testId: String) -> Cloudflare.Path.Zone.SpeedApi.Pages.Item.Test { .init(contract: contract, zoneId: zoneId, url: url, testId: testId) }
}

extension Cloudflare.Path.Zone.SpeedApi.Pages.Item.Test {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ObservatoryPageTestResponseSingle {
        try await self.contract.zones.speedApi.pages.tests.get(zoneId: self.zoneId, url: self.url, testId: self.testId)
    }
}

extension Cloudflare.Path.Zone.SpeedApi {
    public struct Schedule: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SpeedApi {
    public var schedule: Cloudflare.Path.Zone.SpeedApi.Schedule { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SpeedApi.Schedule {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let url: String
    }
}

extension Cloudflare.Path.Zone.SpeedApi.Schedule {
    public func callAsFunction(_ url: String) -> Cloudflare.Path.Zone.SpeedApi.Schedule.Item { .init(contract: contract, zoneId: zoneId, url: url) }
}

extension Cloudflare.Path.Zone.SpeedApi.Schedule.Item {
    public func get(region: CloudflareContracts41.Zones.SpeedApi.Schedule.Request.GetQuery.Region? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ObservatoryScheduleResponseSingle {
        try await self.contract.zones.speedApi.schedule.get(zoneId: self.zoneId, url: self.url, CloudflareContracts41.Zones.SpeedApi.Schedule.Request.GetQuery(region: region))
    }

    public func update(
        region: CloudflareContracts41.Zones.SpeedApi.Schedule.Request.UpdateQuery.Region? = nil,
        frequency: CloudflareContracts41.Zones.SpeedApi.Schedule.Request.UpdateQuery.Frequency? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ObservatoryCreateScheduleResponse {
        try await self.contract.zones.speedApi.schedule.update(
            zoneId: self.zoneId,
            url: self.url,
            CloudflareContracts41.Zones.SpeedApi.Schedule.Request.UpdateQuery(region: region, frequency: frequency)
        )
    }

    public func delete(region: CloudflareContracts41.Zones.SpeedApi.Schedule.Request.DeleteQuery.Region? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ObservatoryCountResponse {
        try await self.contract.zones.speedApi.schedule.delete(zoneId: self.zoneId, url: self.url, CloudflareContracts41.Zones.SpeedApi.Schedule.Request.DeleteQuery(region: region))
    }
}

extension Cloudflare.Path.Zone {
    public struct Ssl: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var ssl: Cloudflare.Path.Zone.Ssl { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Ssl {
    public struct Analyze: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Ssl {
    public var analyze: Cloudflare.Path.Zone.Ssl.Analyze { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Ssl.Analyze {
    public func create(
        bundleMethod: CloudflareContracts42.Zones.Ssl.Analyze.Request.Create.BundleMethod? = nil,
        certificate: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateAnalyzeResponse {
        try await self.contract.zones.ssl.analyze.create(zoneId: self.zoneId, CloudflareContracts42.Zones.Ssl.Analyze.Request.Create(bundleMethod: bundleMethod, certificate: certificate))
    }
}

extension Cloudflare.Path.Zone.Ssl {
    public struct CertificatePacks: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Ssl {
    public var certificatePacks: Cloudflare.Path.Zone.Ssl.CertificatePacks { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Ssl.CertificatePacks {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        status: String? = nil,
        deploy: CloudflareContracts42.Zones.Ssl.CertificatePacks.Request.ListQuery.Deploy? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificatePackResponseCollection {
        try await self.contract.zones.ssl.certificatePacks.list(
            zoneId: self.zoneId,
            CloudflareContracts42.Zones.Ssl.CertificatePacks.Request.ListQuery(page: page, perPage: perPage, status: status, deploy: deploy)
        )
    }
}

extension Cloudflare.Path.Zone.Ssl.CertificatePacks {
    public struct Order: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Ssl.CertificatePacks {
    public var order: Cloudflare.Path.Zone.Ssl.CertificatePacks.Order { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Ssl.CertificatePacks.Order {
    public func create(
        certificateAuthority: CloudflareContracts42.Zones.Ssl.CertificatePacks.Order.Request.Create.CertificateAuthority,
        hosts: [String],
        validationMethod: CloudflareContracts42.Zones.Ssl.CertificatePacks.Order.Request.Create.ValidationMethod,
        validityDays: Int64,
        cloudflareBranding: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrderResponseSingle {
        try await self.contract.zones.ssl.certificatePacks.order.create(
            zoneId: self.zoneId,
            CloudflareContracts42.Zones.Ssl.CertificatePacks.Order.Request.Create(
                certificateAuthority: certificateAuthority,
                hosts: hosts,
                validationMethod: validationMethod,
                validityDays: validityDays,
                cloudflareBranding: cloudflareBranding
            )
        )
    }
}
