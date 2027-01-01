public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_19
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Contracts_6
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Cloudflare.Path.Account.DnsSettings {
    public struct NameserverSet: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let nameserverSetId: String
    }
}

extension Cloudflare.Path.Account.DnsSettings {
    public func nameserverSet(_ nameserverSetId: String) -> Cloudflare.Path.Account.DnsSettings.NameserverSet { .init(contract: contract, accountId: accountId, nameserverSetId: nameserverSetId) }
}

extension Cloudflare.Path.Account.DnsSettings.NameserverSet {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsNameserverSetResponseSingle {
        try await self.contract.accounts.dnsSettings.nameserverSets.get(accountId: self.accountId, nameserverSetId: self.nameserverSetId)
    }

    public func update(name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsNameserverSetResponseSingle {
        try await self.contract.accounts.dnsSettings.nameserverSets.update(
            accountId: self.accountId,
            nameserverSetId: self.nameserverSetId,
            CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Request.Update(name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsNameserverSetDeleteResponse {
        try await self.contract.accounts.dnsSettings.nameserverSets.delete(accountId: self.accountId, nameserverSetId: self.nameserverSetId)
    }
}

extension Cloudflare.Path.Account.DnsSettings {
    public struct View: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let viewId: String
    }
}

extension Cloudflare.Path.Account.DnsSettings {
    public func view(_ viewId: String) -> Cloudflare.Path.Account.DnsSettings.View { .init(contract: contract, accountId: accountId, viewId: viewId) }
}

extension Cloudflare.Path.Account.DnsSettings.View {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsDnsViewResponseSingle {
        try await self.contract.accounts.dnsSettings.views.get(accountId: self.accountId, viewId: self.viewId)
    }

    public func update(
        createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        name: String? = nil,
        zones: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsDnsViewResponseSingle {
        try await self.contract.accounts.dnsSettings.views.update(
            accountId: self.accountId,
            viewId: self.viewId,
            CloudflareContracts19.Accounts.DnsSettings.Views.Request.Update(createdTime: createdTime, modifiedTime: modifiedTime, name: name, zones: zones)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.DnsSettings.Views.Reply.Delete {
        try await self.contract.accounts.dnsSettings.views.delete(accountId: self.accountId, viewId: self.viewId)
    }
}

extension Cloudflare.Path.Account {
    public struct EmailSecurity: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var emailSecurity: Cloudflare.Path.Account.EmailSecurity { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity {
    public struct Analytics: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity {
    public var analytics: Cloudflare.Path.Account.EmailSecurity.Analytics { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Analytics {
    public struct MonthlyReport: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Analytics {
    public var monthlyReport: Cloudflare.Path.Account.EmailSecurity.Analytics.MonthlyReport { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Analytics.MonthlyReport {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Analytics.MonthlyReport.Reply.Get {
        try await self.contract.accounts.emailSecurity.analytics.monthlyReport.get(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.EmailSecurity {
    public struct Investigate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity {
    public var investigate: Cloudflare.Path.Account.EmailSecurity.Investigate { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Investigate {
    public func list(
        start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        query: String? = nil,
        detectionsOnly: Bool? = nil,
        finalDisposition: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.ListQuery.FinalDisposition? = nil,
        metric: String? = nil,
        messageAction: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.ListQuery.MessageAction? = nil,
        recipient: String? = nil,
        sender: String? = nil,
        smtpHeloIp: String? = nil,
        alertId: String? = nil,
        domain: String? = nil,
        messageId: String? = nil,
        subject: String? = nil,
        deliveryStatus: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.ListQuery.DeliveryStatus? = nil,
        cursor: String? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.ListReply {
        try await self.contract.accounts.emailSecurity.investigate.list(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.ListQuery(
                start: start,
                end: end,
                query: query,
                detectionsOnly: detectionsOnly,
                finalDisposition: finalDisposition,
                metric: metric,
                messageAction: messageAction,
                recipient: recipient,
                sender: sender,
                smtpHeloIp: smtpHeloIp,
                alertId: alertId,
                domain: domain,
                messageId: messageId,
                subject: subject,
                deliveryStatus: deliveryStatus,
                cursor: cursor,
                perPage: perPage,
                page: page
            )
        ).body
    }

    public func listReply(
        start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        query: String? = nil,
        detectionsOnly: Bool? = nil,
        finalDisposition: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.ListQuery.FinalDisposition? = nil,
        metric: String? = nil,
        messageAction: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.ListQuery.MessageAction? = nil,
        recipient: String? = nil,
        sender: String? = nil,
        smtpHeloIp: String? = nil,
        alertId: String? = nil,
        domain: String? = nil,
        messageId: String? = nil,
        subject: String? = nil,
        deliveryStatus: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.ListQuery.DeliveryStatus? = nil,
        cursor: String? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(Cloudflare.Failure)
        -> HTTP.Reply.Message<CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.ListHeaders, CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.ListReply>
    {
        try await self.contract.accounts.emailSecurity.investigate.list(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.ListQuery(
                start: start,
                end: end,
                query: query,
                detectionsOnly: detectionsOnly,
                finalDisposition: finalDisposition,
                metric: metric,
                messageAction: messageAction,
                recipient: recipient,
                sender: sender,
                smtpHeloIp: smtpHeloIp,
                alertId: alertId,
                domain: domain,
                messageId: messageId,
                subject: subject,
                deliveryStatus: deliveryStatus,
                cursor: cursor,
                perPage: perPage,
                page: page
            )
        )
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Investigate {
    public struct Bulk: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Investigate {
    public var bulk: Cloudflare.Path.Account.EmailSecurity.Investigate.Bulk { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Investigate.Bulk {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        actionType: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.ListQuery.ActionType? = nil,
        status: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.ListQuery.Status? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.List {
        try await self.contract.accounts.emailSecurity.investigate.bulk.list(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.ListQuery(page: page, perPage: perPage, actionType: actionType, status: status)
        )
    }

    public func create(
        action: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.Create.Action,
        searchParams: Cloudflare.EmailSecurityBulkSearchParams,
        comment: String? = nil,
        destination: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.Create.Destination? = nil,
        expectedDisposition: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.Create.ExpectedDisposition? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Create {
        try await self.contract.accounts.emailSecurity.investigate.bulk.create(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.Create(
                action: action,
                searchParams: searchParams,
                comment: comment,
                destination: destination,
                expectedDisposition: expectedDisposition
            )
        )
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Investigate {
    public struct Move: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Investigate {
    public var move: Cloudflare.Path.Account.EmailSecurity.Investigate.Move { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Investigate.Move {
    public func create(
        destination: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Request.Create.Destination,
        ids: [String],
        expectedDisposition: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Request.Create.ExpectedDisposition? = nil,
        postfixIds: [String]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Reply.Create {
        try await self.contract.accounts.emailSecurity.investigate.move.create(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Request.Create(destination: destination, ids: ids, expectedDisposition: expectedDisposition, postfixIds: postfixIds)
        )
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Investigate {
    public struct Preview: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Investigate {
    public var preview: Cloudflare.Path.Account.EmailSecurity.Investigate.Preview { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Investigate.Preview {
    public func create(id: String) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Reply.Create {
        try await self.contract.accounts.emailSecurity.investigate.preview.create(accountId: self.accountId, CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Request.Create(id: id))
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Investigate {
    public struct Release: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Investigate {
    public var release: Cloudflare.Path.Account.EmailSecurity.Investigate.Release { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Investigate.Release {
    public func create(ids: [String]) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Release.Reply.Create {
        try await self.contract.accounts.emailSecurity.investigate.release.create(accountId: self.accountId, CloudflareContracts6.Accounts.EmailSecurity.Investigate.Release.Request.Create(ids: ids))
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Investigate {
    public struct Job: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let jobId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Investigate {
    public func job(_ jobId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.EmailSecurity.Investigate.Job { .init(contract: contract, accountId: accountId, jobId: jobId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Investigate.Job {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Get {
        try await self.contract.accounts.emailSecurity.investigate.bulk.get(accountId: self.accountId, jobId: self.jobId)
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Delete {
        try await self.contract.accounts.emailSecurity.investigate.bulk.delete(accountId: self.accountId, jobId: self.jobId)
    }

    public func cancel() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Cancel {
        try await self.contract.accounts.emailSecurity.investigate.bulk.cancel(accountId: self.accountId, jobId: self.jobId)
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Investigate.Job {
    public struct Messages: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let jobId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Investigate.Job {
    public var messages: Cloudflare.Path.Account.EmailSecurity.Investigate.Job.Messages { .init(contract: contract, accountId: accountId, jobId: jobId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Investigate.Job.Messages {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        status: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages.Request.ListQuery.Status? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages.Reply.List {
        try await self.contract.accounts.emailSecurity.investigate.bulk.messages.list(
            accountId: self.accountId,
            jobId: self.jobId,
            CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages.Request.ListQuery(page: page, perPage: perPage, status: status)
        )
    }
}

extension Cloudflare.Path.Account.EmailSecurity {
    public struct Phishguard: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity {
    public var phishguard: Cloudflare.Path.Account.EmailSecurity.Phishguard { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Phishguard {
    public struct Reports: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Phishguard {
    public var reports: Cloudflare.Path.Account.EmailSecurity.Phishguard.Reports { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Phishguard.Reports {
    public func list(
        start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        fromDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        toDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Phishguard.Reports.Reply.List {
        try await self.contract.accounts.emailSecurity.phishguard.reports.list(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Phishguard.Reports.Request.ListQuery(start: start, end: end, fromDate: fromDate, toDate: toDate, page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.EmailSecurity {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity {
    public var settings: Cloudflare.Path.Account.EmailSecurity.Settings { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public struct AllowPolicies: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public var allowPolicies: Cloudflare.Path.Account.EmailSecurity.Settings.AllowPolicies { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.AllowPolicies {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        search: String? = nil,
        order: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.ListQuery.Direction? = nil,
        isExemptRecipient: Bool? = nil,
        isTrustedSender: Bool? = nil,
        isAcceptableSender: Bool? = nil,
        verifySender: Bool? = nil,
        patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.ListQuery.PatternType? = nil,
        pattern: String? = nil,
        expired: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.List {
        try await self.contract.accounts.emailSecurity.settings.allowPolicies.list(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.ListQuery(
                page: page,
                perPage: perPage,
                search: search,
                order: order,
                direction: direction,
                isExemptRecipient: isExemptRecipient,
                isTrustedSender: isTrustedSender,
                isAcceptableSender: isAcceptableSender,
                verifySender: verifySender,
                patternType: patternType,
                pattern: pattern,
                expired: expired
            )
        )
    }

    public func create(
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        isAcceptableSender: Bool,
        isExemptRecipient: Bool,
        isRegex: Bool,
        isTrustedSender: Bool,
        lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        pattern: String,
        patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Create.PatternType,
        verifySender: Bool,
        comments: String? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        isRecipient: Bool? = nil,
        isSender: Bool? = nil,
        isSpoof: Bool? = nil,
        modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Create {
        try await self.contract.accounts.emailSecurity.settings.allowPolicies.create(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Create(
                createdAt: createdAt,
                id: id,
                isAcceptableSender: isAcceptableSender,
                isExemptRecipient: isExemptRecipient,
                isRegex: isRegex,
                isTrustedSender: isTrustedSender,
                lastModified: lastModified,
                pattern: pattern,
                patternType: patternType,
                verifySender: verifySender,
                comments: comments,
                expiresAt: expiresAt,
                isRecipient: isRecipient,
                isSender: isSender,
                isSpoof: isSpoof,
                modifiedAt: modifiedAt
            )
        )
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.AllowPolicies {
    public struct Batch: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.AllowPolicies {
    public var batch: Cloudflare.Path.Account.EmailSecurity.Settings.AllowPolicies.Batch { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.AllowPolicies.Batch {
    public func create(
        deletes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request.Create.Deletes],
        patches: [CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request.Create.Patches],
        posts: [Cloudflare.EmailSecurityCreateAllowPolicy],
        puts: [CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request.Create.Puts]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Reply.Create {
        try await self.contract.accounts.emailSecurity.settings.allowPolicies.batch.create(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request.Create(deletes: deletes, patches: patches, posts: posts, puts: puts)
        )
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.AllowPolicies {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.AllowPolicies {
    public func callAsFunction(_ policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.EmailSecurity.Settings.AllowPolicies.Item {
        .init(contract: contract, accountId: accountId, policyId: policyId)
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.AllowPolicies.Item {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Get {
        try await self.contract.accounts.emailSecurity.settings.allowPolicies.get(accountId: self.accountId, policyId: self.policyId)
    }

    public func replace(
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        isAcceptableSender: Bool,
        isExemptRecipient: Bool,
        isRegex: Bool,
        isTrustedSender: Bool,
        lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        pattern: String,
        patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Replace.PatternType,
        verifySender: Bool,
        comments: String? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        isRecipient: Bool? = nil,
        isSender: Bool? = nil,
        isSpoof: Bool? = nil,
        modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Replace {
        try await self.contract.accounts.emailSecurity.settings.allowPolicies.replace(
            accountId: self.accountId,
            policyId: self.policyId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Replace(
                createdAt: createdAt,
                id: id,
                isAcceptableSender: isAcceptableSender,
                isExemptRecipient: isExemptRecipient,
                isRegex: isRegex,
                isTrustedSender: isTrustedSender,
                lastModified: lastModified,
                pattern: pattern,
                patternType: patternType,
                verifySender: verifySender,
                comments: comments,
                expiresAt: expiresAt,
                isRecipient: isRecipient,
                isSender: isSender,
                isSpoof: isSpoof,
                modifiedAt: modifiedAt
            )
        )
    }

    public func update(
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        comments: String? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        isAcceptableSender: Bool? = nil,
        isExemptRecipient: Bool? = nil,
        isRecipient: Bool? = nil,
        isRegex: Bool? = nil,
        isSender: Bool? = nil,
        isSpoof: Bool? = nil,
        isTrustedSender: Bool? = nil,
        modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pattern: String? = nil,
        patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Update.PatternType? = nil,
        verifySender: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Update {
        try await self.contract.accounts.emailSecurity.settings.allowPolicies.update(
            accountId: self.accountId,
            policyId: self.policyId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Update(
                createdAt: createdAt,
                id: id,
                lastModified: lastModified,
                comments: comments,
                expiresAt: expiresAt,
                isAcceptableSender: isAcceptableSender,
                isExemptRecipient: isExemptRecipient,
                isRecipient: isRecipient,
                isRegex: isRegex,
                isSender: isSender,
                isSpoof: isSpoof,
                isTrustedSender: isTrustedSender,
                modifiedAt: modifiedAt,
                pattern: pattern,
                patternType: patternType,
                verifySender: verifySender
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Delete {
        try await self.contract.accounts.emailSecurity.settings.allowPolicies.delete(accountId: self.accountId, policyId: self.policyId)
    }
}
