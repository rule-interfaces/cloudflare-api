public import Cloudflare_Calls_1
public import Cloudflare_Contracts_37
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import Coder
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import IETF_RFC_3339

extension Cloudflare.Path.Zone.DnsAnalytics {
    public struct Report: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.DnsAnalytics {
    public var report: Cloudflare.Path.Zone.DnsAnalytics.Report { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.DnsAnalytics.Report {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        metrics: String? = nil,
        dimensions: String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        limit: Int64? = nil,
        sort: String? = nil,
        filters: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts37.Zones.DnsAnalytics.Report.Reply.Get {
        try await self.contract.zones.dnsAnalytics.report.get(
            zoneId: self.zoneId,
            CloudflareContracts37.Zones.DnsAnalytics.Report.Request.GetQuery(metrics: metrics, dimensions: dimensions, since: since, until: until, limit: limit, sort: sort, filters: filters)
        )
    }
}

extension Cloudflare.Path.Zone.DnsAnalytics.Report {
    public struct Bytime: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.DnsAnalytics.Report {
    public var bytime: Cloudflare.Path.Zone.DnsAnalytics.Report.Bytime { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.DnsAnalytics.Report.Bytime {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        metrics: String? = nil,
        dimensions: String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        limit: Int64? = nil,
        sort: String? = nil,
        filters: String? = nil,
        timeDelta: CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime.Request.GetQuery.TimeDelta? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime.Reply.Get {
        try await self.contract.zones.dnsAnalytics.report.bytime.get(
            zoneId: self.zoneId,
            CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime.Request.GetQuery(
                metrics: metrics,
                dimensions: dimensions,
                since: since,
                until: until,
                limit: limit,
                sort: sort,
                filters: filters,
                timeDelta: timeDelta
            )
        )
    }
}

extension Cloudflare.Path.Zone {
    public struct DnsRecords: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var dnsRecords: Cloudflare.Path.Zone.DnsRecords { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.DnsRecords {
    public func list(
        name: String? = nil,
        nameExact: String? = nil,
        nameContains: String? = nil,
        nameStartswith: String? = nil,
        nameEndswith: String? = nil,
        type: CloudflareContracts37.Zones.DnsRecords.Request.ListQuery.TypeValue? = nil,
        content: String? = nil,
        contentExact: String? = nil,
        contentContains: String? = nil,
        contentStartswith: String? = nil,
        contentEndswith: String? = nil,
        proxied: Bool? = nil,
        match: CloudflareContracts37.Zones.DnsRecords.Request.ListQuery.Match? = nil,
        comment: String? = nil,
        commentPresent: String? = nil,
        commentAbsent: String? = nil,
        commentExact: String? = nil,
        commentContains: String? = nil,
        commentStartswith: String? = nil,
        commentEndswith: String? = nil,
        tag: String? = nil,
        tagPresent: String? = nil,
        tagAbsent: String? = nil,
        tagExact: String? = nil,
        tagContains: String? = nil,
        tagStartswith: String? = nil,
        tagEndswith: String? = nil,
        search: String? = nil,
        tagMatch: CloudflareContracts37.Zones.DnsRecords.Request.ListQuery.TagMatch? = nil,
        cursor: String? = nil,
        prevCursor: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts37.Zones.DnsRecords.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts37.Zones.DnsRecords.Request.ListQuery.Direction? = nil,
        includeShadowMetadata: Bool? = nil,
        shadowedByName: String? = nil,
        shadowingName: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseList {
        try await self.contract.zones.dnsRecords.list(
            zoneId: self.zoneId,
            CloudflareContracts37.Zones.DnsRecords.Request.ListQuery(
                name: name,
                nameExact: nameExact,
                nameContains: nameContains,
                nameStartswith: nameStartswith,
                nameEndswith: nameEndswith,
                type: type,
                content: content,
                contentExact: contentExact,
                contentContains: contentContains,
                contentStartswith: contentStartswith,
                contentEndswith: contentEndswith,
                proxied: proxied,
                match: match,
                comment: comment,
                commentPresent: commentPresent,
                commentAbsent: commentAbsent,
                commentExact: commentExact,
                commentContains: commentContains,
                commentStartswith: commentStartswith,
                commentEndswith: commentEndswith,
                tag: tag,
                tagPresent: tagPresent,
                tagAbsent: tagAbsent,
                tagExact: tagExact,
                tagContains: tagContains,
                tagStartswith: tagStartswith,
                tagEndswith: tagEndswith,
                search: search,
                tagMatch: tagMatch,
                cursor: cursor,
                prevCursor: prevCursor,
                page: page,
                perPage: perPage,
                order: order,
                direction: direction,
                includeShadowMetadata: includeShadowMetadata,
                shadowedByName: shadowedByName,
                shadowingName: shadowingName
            )
        )
    }

    public func create(
        _ query: CloudflareContracts37.Zones.DnsRecords.Request.CreateQuery,
        _ request: Cloudflare.DnsRecordsDnsRecordPost
    ) async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseSingle {
        try await self.contract.zones.dnsRecords.create(zoneId: self.zoneId, query, request)
    }
}

extension Cloudflare.Path.Zone.DnsRecords {
    public struct Batch: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.DnsRecords {
    public var batch: Cloudflare.Path.Zone.DnsRecords.Batch { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.DnsRecords.Batch {
    public func create(
        includeShadowMetadata: Bool? = nil,
        deletes: [Cloudflare.DnsRecordsDnsRecordBatchDelete]? = nil,
        patches: [Cloudflare.DnsRecordsDnsRecordBatchPatch]? = nil,
        posts: [Cloudflare.DnsRecordsDnsRecordBatchPost]? = nil,
        puts: [Cloudflare.DnsRecordsDnsRecordBatchPut]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseBatch {
        try await self.contract.zones.dnsRecords.batch.create(
            zoneId: self.zoneId,
            CloudflareContracts37.Zones.DnsRecords.Batch.Request.CreateQuery(includeShadowMetadata: includeShadowMetadata),
            CloudflareContracts37.Zones.DnsRecords.Batch.Request.Create(deletes: deletes, patches: patches, posts: posts, puts: puts)
        )
    }
}

extension Cloudflare.Path.Zone.DnsRecords {
    public struct Export: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.DnsRecords {
    public var export: Cloudflare.Path.Zone.DnsRecords.Export { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.DnsRecords.Export {
    public func get(
        includeGeneratedRecords: Bool? = nil,
        name: String? = nil,
        nameExact: String? = nil,
        nameContains: String? = nil,
        nameStartswith: String? = nil,
        nameEndswith: String? = nil,
        type: CloudflareContracts37.Zones.DnsRecords.Export.Request.GetQuery.TypeValue? = nil,
        content: String? = nil,
        contentExact: String? = nil,
        contentContains: String? = nil,
        contentStartswith: String? = nil,
        contentEndswith: String? = nil,
        proxied: Bool? = nil,
        match: CloudflareContracts37.Zones.DnsRecords.Export.Request.GetQuery.Match? = nil,
        comment: String? = nil,
        commentPresent: String? = nil,
        commentAbsent: String? = nil,
        commentExact: String? = nil,
        commentContains: String? = nil,
        commentStartswith: String? = nil,
        commentEndswith: String? = nil,
        tag: String? = nil,
        tagPresent: String? = nil,
        tagAbsent: String? = nil,
        tagExact: String? = nil,
        tagContains: String? = nil,
        tagStartswith: String? = nil,
        tagEndswith: String? = nil,
        search: String? = nil,
        tagMatch: CloudflareContracts37.Zones.DnsRecords.Export.Request.GetQuery.TagMatch? = nil,
        includeShadowMetadata: Bool? = nil,
        shadowedByName: String? = nil,
        shadowingName: String? = nil
    ) async throws(Cloudflare.Failure) -> String {
        try await self.contract.zones.dnsRecords.export.get(
            zoneId: self.zoneId,
            CloudflareContracts37.Zones.DnsRecords.Export.Request.GetQuery(
                includeGeneratedRecords: includeGeneratedRecords,
                name: name,
                nameExact: nameExact,
                nameContains: nameContains,
                nameStartswith: nameStartswith,
                nameEndswith: nameEndswith,
                type: type,
                content: content,
                contentExact: contentExact,
                contentContains: contentContains,
                contentStartswith: contentStartswith,
                contentEndswith: contentEndswith,
                proxied: proxied,
                match: match,
                comment: comment,
                commentPresent: commentPresent,
                commentAbsent: commentAbsent,
                commentExact: commentExact,
                commentContains: commentContains,
                commentStartswith: commentStartswith,
                commentEndswith: commentEndswith,
                tag: tag,
                tagPresent: tagPresent,
                tagAbsent: tagAbsent,
                tagExact: tagExact,
                tagContains: tagContains,
                tagStartswith: tagStartswith,
                tagEndswith: tagEndswith,
                search: search,
                tagMatch: tagMatch,
                includeShadowMetadata: includeShadowMetadata,
                shadowedByName: shadowedByName,
                shadowingName: shadowingName
            )
        )
    }
}

extension Cloudflare.Path.Zone.DnsRecords {
    public struct Import: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.DnsRecords {
    public var `import`: Cloudflare.Path.Zone.DnsRecords.Import { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.DnsRecords.Import {
    public func create(file: HTTP.Body.Multipart.File, proxied: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseImportScan {
        try await self.contract.zones.dnsRecords.`import`.create(zoneId: self.zoneId, CloudflareContracts37.Zones.DnsRecords.Import.Request.Create(file: file, proxied: proxied))
    }
}

extension Cloudflare.Path.Zone.DnsRecords {
    public struct Scan: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.DnsRecords {
    public var scan: Cloudflare.Path.Zone.DnsRecords.Scan { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.DnsRecords.Scan {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create() async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseImportScan { try await self.contract.zones.dnsRecords.scan.create(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.DnsRecords.Scan {
    public struct Review: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.DnsRecords.Scan {
    public var review: Cloudflare.Path.Zone.DnsRecords.Scan.Review { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.DnsRecords.Scan.Review {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseCollection { try await self.contract.zones.dnsRecords.scan.review.list(zoneId: self.zoneId) }

    public func create(
        accepts: [Cloudflare.DnsRecordsDnsRecordScanBatchAccept]? = nil,
        rejects: [Cloudflare.DnsRecordsDnsRecordScanBatchReject]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseReviewScan {
        try await self.contract.zones.dnsRecords.scan.review.create(zoneId: self.zoneId, CloudflareContracts37.Zones.DnsRecords.Scan.Review.Request.Create(accepts: accepts, rejects: rejects))
    }
}

extension Cloudflare.Path.Zone.DnsRecords.Scan {
    public struct Trigger: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.DnsRecords.Scan {
    public var trigger: Cloudflare.Path.Zone.DnsRecords.Scan.Trigger { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.DnsRecords.Scan.Trigger {
    public func create() async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseTriggerScan { try await self.contract.zones.dnsRecords.scan.trigger.create(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.DnsRecords {
    public struct Usage: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.DnsRecords {
    public var usage: Cloudflare.Path.Zone.DnsRecords.Usage { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.DnsRecords.Usage {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseZoneUsage { try await self.contract.zones.dnsRecords.usage.get(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone {
    public struct DnsSettings: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var dnsSettings: Cloudflare.Path.Zone.DnsSettings { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.DnsSettings {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsDnsResponseSingle2 { try await self.contract.zones.dnsSettings.get(zoneId: self.zoneId) }

    public func update(
        flattenAllCnames: Bool? = nil,
        internalDns: Cloudflare.DnsSettingsInternalDnsBase? = nil,
        multiProvider: Bool? = nil,
        nsTtl: Int64? = nil,
        secondaryOverrides: Bool? = nil,
        soa: Cloudflare.DnsSettingsSoaBase? = nil,
        zoneMode: CloudflareContracts37.Zones.DnsSettings.Request.Update.ZoneMode? = nil,
        nameservers: CloudflareContracts37.Zones.DnsSettings.Request.Update.Nameservers? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsDnsResponseSingle2 {
        try await self.contract.zones.dnsSettings.update(
            zoneId: self.zoneId,
            CloudflareContracts37.Zones.DnsSettings.Request.Update(
                flattenAllCnames: flattenAllCnames,
                internalDns: internalDns,
                multiProvider: multiProvider,
                nsTtl: nsTtl,
                secondaryOverrides: secondaryOverrides,
                soa: soa,
                zoneMode: zoneMode,
                nameservers: nameservers
            )
        )
    }
}

extension Cloudflare.Path.Zone {
    public struct Dnssec: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var dnssec: Cloudflare.Path.Zone.Dnssec { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Dnssec {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.DnssecDnssecResponseSingle { try await self.contract.zones.dnssec.get(zoneId: self.zoneId) }

    public func update(
        dnssecMultiSigner: Bool? = nil,
        dnssecPresigned: Bool? = nil,
        dnssecUseNsec3: Bool? = nil,
        status: CloudflareContracts37.Zones.Dnssec.Request.Update.Status? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.DnssecDnssecResponseSingle {
        try await self.contract.zones.dnssec.update(
            zoneId: self.zoneId,
            CloudflareContracts37.Zones.Dnssec.Request.Update(dnssecMultiSigner: dnssecMultiSigner, dnssecPresigned: dnssecPresigned, dnssecUseNsec3: dnssecUseNsec3, status: status)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DnssecDeleteDnssecResponseSingle { try await self.contract.zones.dnssec.delete(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.Dnssec {
    public struct Zsk: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Dnssec {
    public var zsk: Cloudflare.Path.Zone.Dnssec.Zsk { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Dnssec.Zsk {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.DnssecDnssecZskResponseCollection { try await self.contract.zones.dnssec.zsk.list(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone {
    public struct Email: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var email: Cloudflare.Path.Zone.Email { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Email {
    public struct Auth: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Email {
    public var auth: Cloudflare.Path.Zone.Email.Auth { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Email.Auth {
    public struct DmarcReports: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Email.Auth {
    public var dmarcReports: Cloudflare.Path.Zone.Email.Auth.DmarcReports { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Email.Auth.DmarcReports {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts37.Zones.Email.Auth.DmarcReports.Reply.Get {
        try await self.contract.zones.email.auth.dmarcReports.get(zoneId: self.zoneId)
    }

    public func update(enabled: Bool? = nil, skipWizard: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts37.Zones.Email.Auth.DmarcReports.Reply.Update {
        try await self.contract.zones.email.auth.dmarcReports.update(zoneId: self.zoneId, CloudflareContracts37.Zones.Email.Auth.DmarcReports.Request.Update(enabled: enabled, skipWizard: skipWizard))
    }
}

extension Cloudflare.Path.Zone.Email.Auth {
    public struct Spf: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Email.Auth {
    public var spf: Cloudflare.Path.Zone.Email.Auth.Spf { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Email.Auth.Spf {
    public struct Inspect: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Email.Auth.Spf {
    public var inspect: Cloudflare.Path.Zone.Email.Auth.Spf.Inspect { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Email.Auth.Spf.Inspect {
    public func get(id: String) async throws(Cloudflare.Failure) -> CloudflareContracts37.Zones.Email.Auth.Spf.Inspect.Reply.Get {
        try await self.contract.zones.email.auth.spf.inspect.get(zoneId: self.zoneId, CloudflareContracts37.Zones.Email.Auth.Spf.Inspect.Request.GetQuery(id: id))
    }
}

extension Cloudflare.Path.Zone.Email {
    public struct Routing: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Email {
    public var routing: Cloudflare.Path.Zone.Email.Routing { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Email.Routing {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.EmailEmailSettingsResponseSingle { try await self.contract.zones.email.routing.get(zoneId: self.zoneId) }

    public func replace(enabled: Bool? = nil, skipWizard: Bool? = nil, supportSubaddress: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.EmailEmailSettingsResponseSingle {
        try await self.contract.zones.email.routing.replace(
            zoneId: self.zoneId,
            CloudflareContracts37.Zones.Email.Routing.Request.Replace(enabled: enabled, skipWizard: skipWizard, supportSubaddress: supportSubaddress)
        )
    }

    public func update(enabled: Bool? = nil, skipWizard: Bool? = nil, supportSubaddress: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.EmailEmailSettingsResponseSingle {
        try await self.contract.zones.email.routing.update(
            zoneId: self.zoneId,
            CloudflareContracts37.Zones.Email.Routing.Request.Update(enabled: enabled, skipWizard: skipWizard, supportSubaddress: supportSubaddress)
        )
    }
}

extension Cloudflare.Path.Zone.Email.Routing {
    public struct Disable: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Email.Routing {
    public var disable: Cloudflare.Path.Zone.Email.Routing.Disable { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Email.Routing.Disable {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create() async throws(Cloudflare.Failure) -> Cloudflare.EmailEmailSettingsResponseSingle { try await self.contract.zones.email.routing.disable.create(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.Email.Routing {
    public struct Dns: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Email.Routing {
    public var dns: Cloudflare.Path.Zone.Email.Routing.Dns { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Email.Routing.Dns {
    public func list(subdomain: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.EmailDnsSettingsResponseCollection {
        try await self.contract.zones.email.routing.dns.list(zoneId: self.zoneId, CloudflareContracts37.Zones.Email.Routing.Dns.Request.ListQuery(subdomain: subdomain))
    }

    public func create(name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.EmailEmailSettingsResponseSingle {
        try await self.contract.zones.email.routing.dns.create(zoneId: self.zoneId, CloudflareContracts37.Zones.Email.Routing.Dns.Request.Create(name: name))
    }

    public func update(name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.EmailEmailSettingsResponseSingle {
        try await self.contract.zones.email.routing.dns.update(zoneId: self.zoneId, CloudflareContracts37.Zones.Email.Routing.Dns.Request.Update(name: name))
    }

    public func delete(name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.EmailEmailSettingsResponseSingle {
        try await self.contract.zones.email.routing.dns.delete(zoneId: self.zoneId, CloudflareContracts37.Zones.Email.Routing.Dns.Request.Delete(name: name))
    }
}

extension Cloudflare.Path.Zone.Email.Routing {
    public struct Enable: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Email.Routing {
    public var enable: Cloudflare.Path.Zone.Email.Routing.Enable { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Email.Routing.Enable {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create() async throws(Cloudflare.Failure) -> Cloudflare.EmailEmailSettingsResponseSingle { try await self.contract.zones.email.routing.enable.create(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.Email.Routing {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Email.Routing {
    public var rules: Cloudflare.Path.Zone.Email.Routing.Rules { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Email.Routing.Rules {
    public func list(page: Int64? = nil, perPage: Int64? = nil, enabled: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.EmailRulesResponseCollection {
        try await self.contract.zones.email.routing.rules.list(zoneId: self.zoneId, CloudflareContracts37.Zones.Email.Routing.Rules.Request.ListQuery(page: page, perPage: perPage, enabled: enabled))
    }

    public func create(
        actions: [Cloudflare.EmailRuleAction],
        matchers: [Cloudflare.EmailRuleMatcher],
        enabled: Bool? = nil,
        name: String? = nil,
        ownerWorkerTag: String? = nil,
        priority: Int64? = nil,
        source: CloudflareContracts37.Zones.Email.Routing.Rules.Request.Create.Source? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.EmailRuleResponseSingle {
        try await self.contract.zones.email.routing.rules.create(
            zoneId: self.zoneId,
            CloudflareContracts37.Zones.Email.Routing.Rules.Request.Create(
                actions: actions,
                matchers: matchers,
                enabled: enabled,
                name: name,
                ownerWorkerTag: ownerWorkerTag,
                priority: priority,
                source: source
            )
        )
    }
}
