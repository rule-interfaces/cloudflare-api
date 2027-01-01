public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_13
public import Cloudflare_Contracts_14
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_6
public import Cloudflare_Types_9
public import Coder
public import Email
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Cloudflare.Path.Account.BasinCatalog.Item.Namespace {
    public struct Table: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
        package let namespace: String
        package let tableName: String
    }
}

extension Cloudflare.Path.Account.BasinCatalog.Item.Namespace {
    public func table(_ tableName: String) -> Cloudflare.Path.Account.BasinCatalog.Item.Namespace.Table {
        .init(contract: contract, accountId: accountId, bucketName: bucketName, namespace: namespace, tableName: tableName)
    }
}

extension Cloudflare.Path.Account.BasinCatalog.Item.Namespace.Table {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.Reply.GetAccountIdBucketNameNamespaceTableName {
        try await self.contract.accounts.basinCatalog.namespaces.tables.get(accountId: self.accountId, bucketName: self.bucketName, namespace: self.namespace, tableName: self.tableName)
    }
}

extension Cloudflare.Path.Account.BasinCatalog.Item.Namespace.Table {
    public struct MaintenanceConfigs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
        package let namespace: String
        package let tableName: String
    }
}

extension Cloudflare.Path.Account.BasinCatalog.Item.Namespace.Table {
    public var maintenanceConfigs: Cloudflare.Path.Account.BasinCatalog.Item.Namespace.Table.MaintenanceConfigs {
        .init(contract: contract, accountId: accountId, bucketName: bucketName, namespace: namespace, tableName: tableName)
    }
}

extension Cloudflare.Path.Account.BasinCatalog.Item.Namespace.Table.MaintenanceConfigs {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceConfigs.Reply.Get {
        try await self.contract.accounts.basinCatalog.namespaces.tables.maintenanceConfigs.get(
            accountId: self.accountId,
            bucketName: self.bucketName,
            namespace: self.namespace,
            tableName: self.tableName
        )
    }

    public func create(
        compaction: Cloudflare.R2DataCatalogTableCompactionUpdateParams? = nil,
        snapshotExpiration: Cloudflare.R2DataCatalogSnapshotExpirationUpdateParams? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceConfigs.Reply.Create {
        try await self.contract.accounts.basinCatalog.namespaces.tables.maintenanceConfigs.create(
            accountId: self.accountId,
            bucketName: self.bucketName,
            namespace: self.namespace,
            tableName: self.tableName,
            CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceConfigs.Request.Create(compaction: compaction, snapshotExpiration: snapshotExpiration)
        )
    }
}

extension Cloudflare.Path.Account.BasinCatalog.Item.Namespace.Table {
    public struct MaintenanceRuns: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
        package let namespace: String
        package let tableName: String
    }
}

extension Cloudflare.Path.Account.BasinCatalog.Item.Namespace.Table {
    public var maintenanceRuns: Cloudflare.Path.Account.BasinCatalog.Item.Namespace.Table.MaintenanceRuns {
        .init(contract: contract, accountId: accountId, bucketName: bucketName, namespace: namespace, tableName: tableName)
    }
}

extension Cloudflare.Path.Account.BasinCatalog.Item.Namespace.Table.MaintenanceRuns {
    public func get(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceRuns.Reply.Get {
        try await self.contract.accounts.basinCatalog.namespaces.tables.maintenanceRuns.get(
            accountId: self.accountId,
            bucketName: self.bucketName,
            namespace: self.namespace,
            tableName: self.tableName,
            CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceRuns.Request.GetQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }
}

extension Cloudflare.Path.Account.BasinCatalog.Item.Namespace.Table {
    public struct ConfigurationType: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
        package let namespace: String
        package let tableName: String
        package let configurationType: String
    }
}

extension Cloudflare.Path.Account.BasinCatalog.Item.Namespace.Table {
    public func configurationType(_ configurationType: String) -> Cloudflare.Path.Account.BasinCatalog.Item.Namespace.Table.ConfigurationType {
        .init(contract: contract, accountId: accountId, bucketName: bucketName, namespace: namespace, tableName: tableName, configurationType: configurationType)
    }
}

extension Cloudflare.Path.Account.BasinCatalog.Item.Namespace.Table.ConfigurationType {
    public func queue(
        requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceConfigs.Reply.Queue {
        try await self.contract.accounts.basinCatalog.namespaces.tables.maintenanceConfigs.queue(
            accountId: self.accountId,
            bucketName: self.bucketName,
            namespace: self.namespace,
            tableName: self.tableName,
            configurationType: self.configurationType,
            CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceConfigs.Request.Queue(requestId: requestId)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct BillableUsage: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var billableUsage: Cloudflare.Path.Account.BillableUsage { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BillableUsage {
    public func list(
        from: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        to: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillableUsageApiUsageResponse {
        try await self.contract.accounts.billableUsage.list(accountId: self.accountId, CloudflareContracts13.Accounts.BillableUsage.Request.ListQuery(from: from, to: to))
    }
}

extension Cloudflare.Path.Account.BillableUsage {
    public struct Info: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BillableUsage {
    public var info: Cloudflare.Path.Account.BillableUsage.Info { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BillableUsage.Info {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.BillableUsageApiUsageInfoResponse { try await self.contract.accounts.billableUsage.info.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account {
    public struct Billable: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var billable: Cloudflare.Path.Account.Billable { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Billable {
    public struct Usage: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Billable {
    public var usage: Cloudflare.Path.Account.Billable.Usage { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Billable.Usage {
    public func list(
        from: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        to: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillableUsageApiV2UsageResponse {
        try await self.contract.accounts.billable.usage.list(accountId: self.accountId, CloudflareContracts13.Accounts.Billable.Usage.Request.ListQuery(from: from, to: to))
    }

    public func create(
        filterBy: Cloudflare.BillableUsageApiV2FilterBy? = nil,
        granularity: CloudflareContracts13.Accounts.Billable.Usage.Request.Create.Granularity? = nil,
        groupBy: [Cloudflare.BillableUsageApiV2GroupBy]? = nil,
        metric: CloudflareContracts13.Accounts.Billable.Usage.Request.Create.Metric? = nil,
        timePeriod: Cloudflare.BillableUsageApiV2TimePeriod? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillableUsageApiV2UsageResponse {
        try await self.contract.accounts.billable.usage.create(
            accountId: self.accountId,
            CloudflareContracts13.Accounts.Billable.Usage.Request.Create(filterBy: filterBy, granularity: granularity, groupBy: groupBy, metric: metric, timePeriod: timePeriod)
        )
    }
}

extension Cloudflare.Path.Account.Billable.Usage {
    public struct BillableMetrics: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Billable.Usage {
    public var billableMetrics: Cloudflare.Path.Account.Billable.Usage.BillableMetrics { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Billable.Usage.BillableMetrics {
    public func list(
        from: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        to: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillableUsageApiV2AccountBillableMetricsResponse {
        try await self.contract.accounts.billable.usage.billableMetrics.list(
            accountId: self.accountId,
            CloudflareContracts13.Accounts.Billable.Usage.BillableMetrics.Request.ListQuery(from: from, to: to)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct Billing: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var billing: Cloudflare.Path.Account.Billing { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Billing {
    public struct BadDebt: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Billing {
    public var badDebt: Cloudflare.Path.Account.Billing.BadDebt { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Billing.BadDebt {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.BillSubsBadDebtResponseSingle { try await self.contract.accounts.billing.badDebt.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Billing {
    public struct Credits: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Billing {
    public var credits: Cloudflare.Path.Account.Billing.Credits { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Billing.Credits {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.BillSubsAccountCreditsResponse { try await self.contract.accounts.billing.credits.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Billing {
    public struct History: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Billing {
    public var history: Cloudflare.Path.Account.Billing.History { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Billing.History {
    public func list(page: Int64? = nil, perPage: Int64? = nil, status: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsAccountBillingHistoryCollection {
        try await self.contract.accounts.billing.history.list(accountId: self.accountId, CloudflareContracts14.Accounts.Billing.History.Request.ListQuery(page: page, perPage: perPage, status: status))
    }
}

extension Cloudflare.Path.Account.Billing {
    public struct Profile: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Billing {
    public var profile: Cloudflare.Path.Account.Billing.Profile { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Billing.Profile {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.BillSubsBillingResponseSingle { try await self.contract.accounts.billing.profile.get(accountId: self.accountId) }

    public func create(
        address: String? = nil,
        address2: String? = nil,
        billingEmail: String? = nil,
        buyingRatePlan: String? = nil,
        captchaChallengeJwt: String? = nil,
        cfTurnstileResponse: String? = nil,
        city: String? = nil,
        company: String? = nil,
        country: String? = nil,
        firstName: String? = nil,
        hCaptchaResponse: String? = nil,
        lastName: String? = nil,
        preferredLocale: String? = nil,
        secondaryBillingEmail: String? = nil,
        state: String? = nil,
        taxIdType: String? = nil,
        telephone: String? = nil,
        vat: String? = nil,
        zipcode: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsBillingResponseSingle {
        try await self.contract.accounts.billing.profile.create(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.Billing.Profile.Request.Create(
                address: address,
                address2: address2,
                billingEmail: billingEmail,
                buyingRatePlan: buyingRatePlan,
                captchaChallengeJwt: captchaChallengeJwt,
                cfTurnstileResponse: cfTurnstileResponse,
                city: city,
                company: company,
                country: country,
                firstName: firstName,
                hCaptchaResponse: hCaptchaResponse,
                lastName: lastName,
                preferredLocale: preferredLocale,
                secondaryBillingEmail: secondaryBillingEmail,
                state: state,
                taxIdType: taxIdType,
                telephone: telephone,
                vat: vat,
                zipcode: zipcode
            )
        )
    }

    public func replace(
        address: String? = nil,
        address2: String? = nil,
        billingEmail: String? = nil,
        buyingRatePlan: String? = nil,
        captchaChallengeJwt: String? = nil,
        cfTurnstileResponse: String? = nil,
        city: String? = nil,
        company: String? = nil,
        country: String? = nil,
        firstName: String? = nil,
        hCaptchaResponse: String? = nil,
        lastName: String? = nil,
        preferredLocale: String? = nil,
        secondaryBillingEmail: String? = nil,
        state: String? = nil,
        taxIdType: String? = nil,
        telephone: String? = nil,
        vat: String? = nil,
        zipcode: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsBillingResponseSingle {
        try await self.contract.accounts.billing.profile.replace(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.Billing.Profile.Request.Replace(
                address: address,
                address2: address2,
                billingEmail: billingEmail,
                buyingRatePlan: buyingRatePlan,
                captchaChallengeJwt: captchaChallengeJwt,
                cfTurnstileResponse: cfTurnstileResponse,
                city: city,
                company: company,
                country: country,
                firstName: firstName,
                hCaptchaResponse: hCaptchaResponse,
                lastName: lastName,
                preferredLocale: preferredLocale,
                secondaryBillingEmail: secondaryBillingEmail,
                state: state,
                taxIdType: taxIdType,
                telephone: telephone,
                vat: vat,
                zipcode: zipcode
            )
        )
    }

    public func update(billingEmail: String? = nil, preferredLocale: String? = nil, secondaryBillingEmail: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsBillingResponseSingle {
        try await self.contract.accounts.billing.profile.update(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.Billing.Profile.Request.Update(billingEmail: billingEmail, preferredLocale: preferredLocale, secondaryBillingEmail: secondaryBillingEmail)
        )
    }

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.accounts.billing.profile.delete(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Billing.Profile {
    public struct PaymentMethod: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Billing.Profile {
    public var paymentMethod: Cloudflare.Path.Account.Billing.Profile.PaymentMethod { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Billing.Profile.PaymentMethod {
    public func create() async throws(Cloudflare.Failure) -> Cloudflare.BillSubsPaymentIntentResponseSingle {
        try await self.contract.accounts.billing.profile.paymentMethod.create(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Billing {
    public struct SpendPolicies: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Billing {
    public var spendPolicies: Cloudflare.Path.Account.Billing.SpendPolicies { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Billing.SpendPolicies {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.BillingSpendPoliciesPolicyListResponse { try await self.contract.accounts.billing.spendPolicies.list(accountId: self.accountId) }

    public func create(
        action: CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Create.Action,
        enabled: Bool,
        name: String,
        productId: CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Create.ProductId,
        thresholdCents: Int64,
        notificationEmail: Coder::Coder.Text<Email::Email.Address>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillingSpendPoliciesPolicyResponse {
        try await self.contract.accounts.billing.spendPolicies.create(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Create(
                action: action,
                enabled: enabled,
                name: name,
                productId: productId,
                thresholdCents: thresholdCents,
                notificationEmail: notificationEmail
            )
        ).body
    }

    public func createReply(
        action: CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Create.Action,
        enabled: Bool,
        name: String,
        productId: CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Create.ProductId,
        thresholdCents: Int64,
        notificationEmail: Coder::Coder.Text<Email::Email.Address>? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts14.Accounts.Billing.SpendPolicies.Reply.CreateHeaders, Cloudflare.BillingSpendPoliciesPolicyResponse> {
        try await self.contract.accounts.billing.spendPolicies.create(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Create(
                action: action,
                enabled: enabled,
                name: name,
                productId: productId,
                thresholdCents: thresholdCents,
                notificationEmail: notificationEmail
            )
        )
    }
}

extension Cloudflare.Path.Account.Billing.SpendPolicies {
    public struct Activity: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Billing.SpendPolicies {
    public var activity: Cloudflare.Path.Account.Billing.SpendPolicies.Activity { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Billing.SpendPolicies.Activity {
    public func list(
        limit: Int64? = nil,
        period: CloudflareContracts14.Accounts.Billing.SpendPolicies.Activity.Request.ListQuery.Period? = nil,
        cursor: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillingSpendPoliciesPolicyActivityResponse {
        try await self.contract.accounts.billing.spendPolicies.activity.list(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.Billing.SpendPolicies.Activity.Request.ListQuery(limit: limit, period: period, cursor: cursor)
        )
    }
}

extension Cloudflare.Path.Account.Billing {
    public struct UnpaidInvoice: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Billing {
    public var unpaidInvoice: Cloudflare.Path.Account.Billing.UnpaidInvoice { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Billing.UnpaidInvoice {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.BillSubsUnpaidInvoicesResponseSingle { try await self.contract.accounts.billing.unpaidInvoice.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Billing {
    public struct Usage: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Billing {
    public var usage: Cloudflare.Path.Account.Billing.Usage { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Billing.Usage {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        metrics: String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        timeDelta: CloudflareContracts14.Accounts.Billing.Usage.Request.ListQuery.TimeDelta? = nil,
        limit: Int64? = nil,
        filters: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.UsageAnalyticsBillingUsageResponse {
        try await self.contract.accounts.billing.usage.list(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.Billing.Usage.Request.ListQuery(metrics: metrics, since: since, until: until, timeDelta: timeDelta, limit: limit, filters: filters)
        )
    }
}

extension Cloudflare.Path.Account.Billing {
    public struct Policy: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Billing {
    public func policy(_ policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Billing.Policy { .init(contract: contract, accountId: accountId, policyId: policyId) }
}

extension Cloudflare.Path.Account.Billing.Policy {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.BillingSpendPoliciesPolicyResponse {
        try await self.contract.accounts.billing.spendPolicies.get(accountId: self.accountId, policyId: self.policyId).body
    }

    public func replace(
        action: CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Replace.Action,
        enabled: Bool,
        name: String,
        productId: CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Replace.ProductId,
        thresholdCents: Int64,
        ifMatch: String,
        notificationEmail: Coder::Coder.Text<Email::Email.Address>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillingSpendPoliciesPolicyResponse {
        try await self.contract.accounts.billing.spendPolicies.replace(
            accountId: self.accountId,
            policyId: self.policyId,
            CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.ReplaceHeaders(ifMatch: ifMatch),
            CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Replace(
                action: action,
                enabled: enabled,
                name: name,
                productId: productId,
                thresholdCents: thresholdCents,
                notificationEmail: notificationEmail
            )
        ).body
    }

    public func delete(ifMatch: String) async throws(Cloudflare.Failure) -> Cloudflare.BillingSpendPoliciesPolicyDeleteResponse {
        try await self.contract.accounts.billing.spendPolicies.delete(
            accountId: self.accountId,
            policyId: self.policyId,
            CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.DeleteHeaders(ifMatch: ifMatch)
        )
    }

    public func getReply() async throws(Cloudflare.Failure)
        -> HTTP.Reply.Message<CloudflareContracts14.Accounts.Billing.SpendPolicies.Reply.GetHeaders, Cloudflare.BillingSpendPoliciesPolicyResponse>
    {
        try await self.contract.accounts.billing.spendPolicies.get(accountId: self.accountId, policyId: self.policyId)
    }

    public func replaceReply(
        action: CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Replace.Action,
        enabled: Bool,
        name: String,
        productId: CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Replace.ProductId,
        thresholdCents: Int64,
        ifMatch: String,
        notificationEmail: Coder::Coder.Text<Email::Email.Address>? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts14.Accounts.Billing.SpendPolicies.Reply.ReplaceHeaders, Cloudflare.BillingSpendPoliciesPolicyResponse> {
        try await self.contract.accounts.billing.spendPolicies.replace(
            accountId: self.accountId,
            policyId: self.policyId,
            CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.ReplaceHeaders(ifMatch: ifMatch),
            CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Replace(
                action: action,
                enabled: enabled,
                name: name,
                productId: productId,
                thresholdCents: thresholdCents,
                notificationEmail: notificationEmail
            )
        )
    }
}
