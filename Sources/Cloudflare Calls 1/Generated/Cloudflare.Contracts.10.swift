public import Cloudflare_Contracts_32
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Radar.Ct {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ct {
    public var summary: Cloudflare.Path.Radar.Ct.Summary { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ct.Summary {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Ct.Summary {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Ct.Summary.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Ct.Summary.Item {
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        limitPerGroup: Int64? = nil,
        ca: [String]? = nil,
        caOwner: [String]? = nil,
        duration: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.Duration]? = nil,
        entryType: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.EntryType]? = nil,
        expirationStatus: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.ExpirationStatus]? = nil,
        hasIps: [Bool]? = nil,
        hasWildcards: [Bool]? = nil,
        log: [String]? = nil,
        logApi: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.LogApi]? = nil,
        logOperator: [String]? = nil,
        publicKeyAlgorithm: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.PublicKeyAlgorithm]? = nil,
        signatureAlgorithm: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.SignatureAlgorithm]? = nil,
        tld: [String]? = nil,
        validationLevel: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.ValidationLevel]? = nil,
        uniqueEntries: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.UniqueEntries]? = nil,
        normalization: CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.Normalization? = nil,
        format: CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Ct.Summary.Reply.Get {
        try await self.contract.radar.ct.summary.get(
            dimension: self.dimension,
            CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                limitPerGroup: limitPerGroup,
                ca: ca,
                caOwner: caOwner,
                duration: duration,
                entryType: entryType,
                expirationStatus: expirationStatus,
                hasIps: hasIps,
                hasWildcards: hasWildcards,
                log: log,
                logApi: logApi,
                logOperator: logOperator,
                publicKeyAlgorithm: publicKeyAlgorithm,
                signatureAlgorithm: signatureAlgorithm,
                tld: tld,
                validationLevel: validationLevel,
                uniqueEntries: uniqueEntries,
                normalization: normalization,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Ct {
    public struct Timeseries: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ct {
    public var timeseries: Cloudflare.Path.Radar.Ct.Timeseries { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ct.Timeseries {
    public func get(
        aggInterval: CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        ca: [String]? = nil,
        caOwner: [String]? = nil,
        duration: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.Duration]? = nil,
        entryType: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.EntryType]? = nil,
        expirationStatus: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.ExpirationStatus]? = nil,
        hasIps: [Bool]? = nil,
        hasWildcards: [Bool]? = nil,
        log: [String]? = nil,
        logApi: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.LogApi]? = nil,
        logOperator: [String]? = nil,
        publicKeyAlgorithm: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.PublicKeyAlgorithm]? = nil,
        signatureAlgorithm: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.SignatureAlgorithm]? = nil,
        tld: [String]? = nil,
        validationLevel: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.ValidationLevel]? = nil,
        uniqueEntries: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.UniqueEntries]? = nil,
        format: CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesReply {
        try await self.contract.radar.ct.timeseries.get(
            CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                ca: ca,
                caOwner: caOwner,
                duration: duration,
                entryType: entryType,
                expirationStatus: expirationStatus,
                hasIps: hasIps,
                hasWildcards: hasWildcards,
                log: log,
                logApi: logApi,
                logOperator: logOperator,
                publicKeyAlgorithm: publicKeyAlgorithm,
                signatureAlgorithm: signatureAlgorithm,
                tld: tld,
                validationLevel: validationLevel,
                uniqueEntries: uniqueEntries,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Ct {
    public struct TimeseriesGroups: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ct {
    public var timeseriesGroups: Cloudflare.Path.Radar.Ct.TimeseriesGroups { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ct.TimeseriesGroups {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Ct.TimeseriesGroups {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Ct.TimeseriesGroups.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Ct.TimeseriesGroups.Item {
    public func get(
        aggInterval: CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        limitPerGroup: Int64? = nil,
        ca: [String]? = nil,
        caOwner: [String]? = nil,
        duration: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.Duration]? = nil,
        entryType: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.EntryType]? = nil,
        expirationStatus: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.ExpirationStatus]? = nil,
        hasIps: [Bool]? = nil,
        hasWildcards: [Bool]? = nil,
        log: [String]? = nil,
        logApi: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.LogApi]? = nil,
        logOperator: [String]? = nil,
        publicKeyAlgorithm: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.PublicKeyAlgorithm]? = nil,
        signatureAlgorithm: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.SignatureAlgorithm]? = nil,
        validationLevel: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.ValidationLevel]? = nil,
        tld: [String]? = nil,
        normalization: CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.Normalization? = nil,
        uniqueEntries: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.UniqueEntries]? = nil,
        format: CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get {
        try await self.contract.radar.ct.timeseriesGroups.get(
            dimension: self.dimension,
            CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                limitPerGroup: limitPerGroup,
                ca: ca,
                caOwner: caOwner,
                duration: duration,
                entryType: entryType,
                expirationStatus: expirationStatus,
                hasIps: hasIps,
                hasWildcards: hasWildcards,
                log: log,
                logApi: logApi,
                logOperator: logOperator,
                publicKeyAlgorithm: publicKeyAlgorithm,
                signatureAlgorithm: signatureAlgorithm,
                validationLevel: validationLevel,
                tld: tld,
                normalization: normalization,
                uniqueEntries: uniqueEntries,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Ct {
    public struct Ca: Sendable {
        package let contract: CloudflareContracts.API
        package let caSlug: String
    }
}

extension Cloudflare.Path.Radar.Ct {
    public func ca(_ caSlug: String) -> Cloudflare.Path.Radar.Ct.Ca { .init(contract: contract, caSlug: caSlug) }
}

extension Cloudflare.Path.Radar.Ct.Ca {
    public func get(
        format: CloudflareContracts32.Radar.Ct.Authorities.Request.GetCaSlugQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug {
        try await self.contract.radar.ct.authorities.get(caSlug: self.caSlug, CloudflareContracts32.Radar.Ct.Authorities.Request.GetCaSlugQuery(format: format))
    }
}

extension Cloudflare.Path.Radar.Ct {
    public struct Log: Sendable {
        package let contract: CloudflareContracts.API
        package let logSlug: String
    }
}

extension Cloudflare.Path.Radar.Ct {
    public func log(_ logSlug: String) -> Cloudflare.Path.Radar.Ct.Log { .init(contract: contract, logSlug: logSlug) }
}

extension Cloudflare.Path.Radar.Ct.Log {
    public func get(format: CloudflareContracts32.Radar.Ct.Logs.Request.GetLogSlugQuery.Format? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug {
        try await self.contract.radar.ct.logs.get(logSlug: self.logSlug, CloudflareContracts32.Radar.Ct.Logs.Request.GetLogSlugQuery(format: format))
    }
}

extension Cloudflare.Path.Radar {
    public struct Cves: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var cves: Cloudflare.Path.Radar.Cves { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Cves {
    public func get(
        query: String? = nil,
        severity: [CloudflareContracts32.Radar.Cves.Request.GetQuery.Severity]? = nil,
        state: [CloudflareContracts32.Radar.Cves.Request.GetQuery.State]? = nil,
        kev: Bool? = nil,
        assigner: [String]? = nil,
        cvssSource: [String]? = nil,
        scoreMin: Double? = nil,
        scoreMax: Double? = nil,
        dateRange: String? = nil,
        dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortBy: CloudflareContracts32.Radar.Cves.Request.GetQuery.SortBy? = nil,
        sortOrder: CloudflareContracts32.Radar.Cves.Request.GetQuery.SortOrder? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        format: CloudflareContracts32.Radar.Cves.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Cves.Reply.GetQuery {
        try await self.contract.radar.cves.get(
            CloudflareContracts32.Radar.Cves.Request.GetQuery(
                query: query,
                severity: severity,
                state: state,
                kev: kev,
                assigner: assigner,
                cvssSource: cvssSource,
                scoreMin: scoreMin,
                scoreMax: scoreMax,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                sortBy: sortBy,
                sortOrder: sortOrder,
                limit: limit,
                offset: offset,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Cves {
    public struct Capecs: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Cves {
    public var capecs: Cloudflare.Path.Radar.Cves.Capecs { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Cves {
    public struct Cwes: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Cves {
    public var cwes: Cloudflare.Path.Radar.Cves.Cwes { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Cves {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Cves {
    public var summary: Cloudflare.Path.Radar.Cves.Summary { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Cves.Summary {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Cves.Summary {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Cves.Summary.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Cves.Summary.Item {
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        severity: [CloudflareContracts32.Radar.Cves.Summary.Request.GetQuery.Severity]? = nil,
        state: [CloudflareContracts32.Radar.Cves.Summary.Request.GetQuery.State]? = nil,
        kev: Bool? = nil,
        assigner: [String]? = nil,
        cvssSource: [String]? = nil,
        limitPerGroup: Int64? = nil,
        normalization: CloudflareContracts32.Radar.Cves.Summary.Request.GetQuery.Normalization? = nil,
        format: CloudflareContracts32.Radar.Cves.Summary.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Cves.Summary.Reply.Get {
        try await self.contract.radar.cves.summary.get(
            dimension: self.dimension,
            CloudflareContracts32.Radar.Cves.Summary.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                severity: severity,
                state: state,
                kev: kev,
                assigner: assigner,
                cvssSource: cvssSource,
                limitPerGroup: limitPerGroup,
                normalization: normalization,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Cves {
    public struct Timeseries: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Cves {
    public var timeseries: Cloudflare.Path.Radar.Cves.Timeseries { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Cves.Timeseries {
    public func get(
        aggInterval: CloudflareContracts32.Radar.Cves.Timeseries.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        severity: [CloudflareContracts32.Radar.Cves.Timeseries.Request.GetQuery.Severity]? = nil,
        state: [CloudflareContracts32.Radar.Cves.Timeseries.Request.GetQuery.State]? = nil,
        kev: Bool? = nil,
        assigner: [String]? = nil,
        cvssSource: [String]? = nil,
        format: CloudflareContracts32.Radar.Cves.Timeseries.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Cves.Timeseries.Reply.Get {
        try await self.contract.radar.cves.timeseries.get(
            CloudflareContracts32.Radar.Cves.Timeseries.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                severity: severity,
                state: state,
                kev: kev,
                assigner: assigner,
                cvssSource: cvssSource,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Cves {
    public struct TimeseriesGroups: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Cves {
    public var timeseriesGroups: Cloudflare.Path.Radar.Cves.TimeseriesGroups { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Cves.TimeseriesGroups {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Cves.TimeseriesGroups {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Cves.TimeseriesGroups.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Cves.TimeseriesGroups.Item {
    public func get(
        aggInterval: CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        severity: [CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery.Severity]? = nil,
        state: [CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery.State]? = nil,
        kev: Bool? = nil,
        assigner: [String]? = nil,
        cvssSource: [String]? = nil,
        limitPerGroup: Int64? = nil,
        normalization: CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery.Normalization? = nil,
        format: CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Cves.TimeseriesGroups.Reply.Get {
        try await self.contract.radar.cves.timeseriesGroups.get(
            dimension: self.dimension,
            CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                severity: severity,
                state: state,
                kev: kev,
                assigner: assigner,
                cvssSource: cvssSource,
                limitPerGroup: limitPerGroup,
                normalization: normalization,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Cves {
    public struct Capec: Sendable {
        package let contract: CloudflareContracts.API
        package let capecId: String
    }
}

extension Cloudflare.Path.Radar.Cves {
    public func capec(_ capecId: String) -> Cloudflare.Path.Radar.Cves.Capec { .init(contract: contract, capecId: capecId) }
}

extension Cloudflare.Path.Radar.Cves.Capec {
    public func get(format: CloudflareContracts32.Radar.Cves.Capecs.Request.GetQuery.Format? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Cves.Capecs.Reply.Get {
        try await self.contract.radar.cves.capecs.get(capecId: self.capecId, CloudflareContracts32.Radar.Cves.Capecs.Request.GetQuery(format: format))
    }
}

extension Cloudflare.Path.Radar.Cves {
    public struct Cwe: Sendable {
        package let contract: CloudflareContracts.API
        package let cweId: String
    }
}

extension Cloudflare.Path.Radar.Cves {
    public func cwe(_ cweId: String) -> Cloudflare.Path.Radar.Cves.Cwe { .init(contract: contract, cweId: cweId) }
}

extension Cloudflare.Path.Radar.Cves.Cwe {
    public func get(format: CloudflareContracts32.Radar.Cves.Cwes.Request.GetQuery.Format? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Cves.Cwes.Reply.Get {
        try await self.contract.radar.cves.cwes.get(cweId: self.cweId, CloudflareContracts32.Radar.Cves.Cwes.Request.GetQuery(format: format))
    }
}

extension Cloudflare.Path.Radar {
    public struct Datasets: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var datasets: Cloudflare.Path.Radar.Datasets { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Datasets {
    public func get(
        limit: Int64? = nil,
        offset: Int64? = nil,
        datasetType: CloudflareContracts32.Radar.Datasets.Request.GetQuery.DatasetType? = nil,
        date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        format: CloudflareContracts32.Radar.Datasets.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Datasets.Reply.GetQuery {
        try await self.contract.radar.datasets.get(CloudflareContracts32.Radar.Datasets.Request.GetQuery(limit: limit, offset: offset, datasetType: datasetType, date: date, format: format))
    }
}

extension Cloudflare.Path.Radar.Datasets {
    public struct Download: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Datasets {
    public var download: Cloudflare.Path.Radar.Datasets.Download { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Datasets.Download {
    public func create(
        datasetId: Int64,
        format: CloudflareContracts32.Radar.Datasets.Download.Request.CreateQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Datasets.Download.Reply.Create {
        try await self.contract.radar.datasets.download.create(
            CloudflareContracts32.Radar.Datasets.Download.Request.CreateQuery(format: format),
            CloudflareContracts32.Radar.Datasets.Download.Request.Create(datasetId: datasetId)
        )
    }
}

extension Cloudflare.Path.Radar {
    public struct Dns: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var dns: Cloudflare.Path.Radar.Dns { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns {
    public var summary: Cloudflare.Path.Radar.Dns.Summary { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.Summary {
    public struct CacheHit: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns.Summary {
    public var cacheHit: Cloudflare.Path.Radar.Dns.Summary.CacheHit { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.Summary.CacheHit {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        tld: [String]? = nil,
        queryType: [CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request.GetQuery.ResponseCode]? = nil,
        nodata: [Bool]? = nil,
        format: CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsSummaryByCacheHitStatusReply {
        try await self.contract.radar.dns.summary.cacheHit.get(
            CloudflareContracts32.Radar.Dns.Summary.CacheHit.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                tld: tld,
                queryType: queryType,
                protocol: `protocol`,
                responseCode: responseCode,
                nodata: nodata,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Dns.Summary {
    public struct Dnssec: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns.Summary {
    public var dnssec: Cloudflare.Path.Radar.Dns.Summary.Dnssec { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.Summary.Dnssec {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        tld: [String]? = nil,
        queryType: [CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request.GetQuery.ResponseCode]? = nil,
        nodata: [Bool]? = nil,
        format: CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Dns.Summary.Dnssec.Reply.Get {
        try await self.contract.radar.dns.summary.dnssec.get(
            CloudflareContracts32.Radar.Dns.Summary.Dnssec.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                tld: tld,
                queryType: queryType,
                protocol: `protocol`,
                responseCode: responseCode,
                nodata: nodata,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Dns.Summary {
    public struct DnssecAware: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns.Summary {
    public var dnssecAware: Cloudflare.Path.Radar.Dns.Summary.DnssecAware { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.Summary.DnssecAware {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        tld: [String]? = nil,
        queryType: [CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request.GetQuery.ResponseCode]? = nil,
        nodata: [Bool]? = nil,
        format: CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesByDnssecReply {
        try await self.contract.radar.dns.summary.dnssecAware.get(
            CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                tld: tld,
                queryType: queryType,
                protocol: `protocol`,
                responseCode: responseCode,
                nodata: nodata,
                format: format
            )
        )
    }
}
