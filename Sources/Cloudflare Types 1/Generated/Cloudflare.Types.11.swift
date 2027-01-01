public import Cloudflare_Namespace
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArtAPIMessage: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var message: String?

        public init(code: Int64? = nil, message: String? = nil) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArtSummaryResult: Hashable, Sendable, JSON.Coded {
        @Named("currentTotal")
        public var currentTotal: [JSON]
        @Named("previousTotal")
        public var previousTotal: [JSON]

        public init(currentTotal: [JSON], previousTotal: [JSON]) {
            self.currentTotal = currentTotal
            self.previousTotal = previousTotal
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArtDataSecurityFindingsTimeseriesResult: Hashable, Sendable, JSON.Coded {
        public var slots: [JSON]
        public var resolution: String?

        public init(slots: [JSON], resolution: String? = nil) {
            self.slots = slots
            self.resolution = resolution
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArtTimeseriesResult: Hashable, Sendable, JSON.Coded {
        public var resolution: String
        public var slots: [JSON]

        public init(resolution: String, slots: [JSON]) {
            self.resolution = resolution
            self.slots = slots
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalyticsSqlSqlQueryStatistics: Hashable, Sendable, JSON.Coded {
        public var abrMultiplier: Double
        public var bytesRead: Int64
        public var elapsedMs: Int64
        public var rowsRead: Int64

        public init(abrMultiplier: Double, bytesRead: Int64, elapsedMs: Int64, rowsRead: Int64) {
            self.abrMultiplier = abrMultiplier
            self.bytesRead = bytesRead
            self.elapsedMs = elapsedMs
            self.rowsRead = rowsRead
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalyticsSqlSqlQueryAccountScope: Hashable, Sendable, JSON.Coded {
        @Named("accountTag")
        public var accountTag: String

        public init(accountTag: String) {
            self.accountTag = accountTag
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalyticsSqlSqlQueryZoneScope: Hashable, Sendable, JSON.Coded {
        @Named("zoneTag")
        public var zoneTag: String

        public init(zoneTag: String) {
            self.zoneTag = zoneTag
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Author: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var name: String

        public init(email: String, name: String) {
            self.email = email
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillableUsageApiMessage: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillableUsageApiUsageRecord: Hashable, Sendable, JSON.Coded {
        @Named("BilledCost")
        public var billedCost: Double
        @Named("BillingAccountId")
        public var billingAccountId: String
        @Named("BillingCurrency")
        public var billingCurrency: String
        @Named("BillingPeriodStart")
        public var billingPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("ChargeCategory")
        public let chargeCategory: Cloudflare.BillableUsageApiUsageRecord.ChargeCategory
        @Named("ChargePeriodEnd")
        public var chargePeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("ChargePeriodStart")
        public var chargePeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("ConsumedQuantity")
        public var consumedQuantity: Double
        @Named("ConsumedUnit")
        public var consumedUnit: String
        @Named("ContractedCost")
        public var contractedCost: Double
        @Named("CumulatedContractedCost")
        public var cumulatedContractedCost: Double
        @Named("CumulatedPricingQuantity")
        public var cumulatedPricingQuantity: Int64
        @Named("EffectiveCost")
        public var effectiveCost: Double
        @Named("HostProviderName")
        public var hostProviderName: String
        @Named("InvoiceIssuerName")
        public var invoiceIssuerName: String
        @Named("ListCost")
        public var listCost: Double
        @Named("PricingQuantity")
        public var pricingQuantity: Int64
        @Named("PricingUnit")
        public var pricingUnit: String
        @Named("ServiceName")
        public var serviceName: String
        @Named("ServiceProviderName")
        public var serviceProviderName: String
        @Named("BillingAccountName")
        public var billingAccountName: String?
        @Named("ChargeClass")
        public var chargeClass: String?
        @Named("ChargeDescription")
        public var chargeDescription: String?
        @Named("ServiceFamilyName")
        public var serviceFamilyName: String?
        @Named("SubscriptionId")
        public var subscriptionId: String?
        @Named("ZoneId")
        public var zoneId: String?
        @Named("ZoneName")
        public var zoneName: String?

        public init(
            billedCost: Double,
            billingAccountId: String,
            billingCurrency: String,
            billingPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            chargePeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            chargePeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            consumedQuantity: Double,
            consumedUnit: String,
            contractedCost: Double,
            cumulatedContractedCost: Double,
            cumulatedPricingQuantity: Int64,
            effectiveCost: Double,
            hostProviderName: String,
            invoiceIssuerName: String,
            listCost: Double,
            pricingQuantity: Int64,
            pricingUnit: String,
            serviceName: String,
            serviceProviderName: String,
            billingAccountName: String? = nil,
            chargeClass: String? = nil,
            chargeDescription: String? = nil,
            serviceFamilyName: String? = nil,
            subscriptionId: String? = nil,
            zoneId: String? = nil,
            zoneName: String? = nil
        ) {
            self.billedCost = billedCost
            self.billingAccountId = billingAccountId
            self.billingCurrency = billingCurrency
            self.billingPeriodStart = billingPeriodStart
            self.chargePeriodEnd = chargePeriodEnd
            self.chargePeriodStart = chargePeriodStart
            self.consumedQuantity = consumedQuantity
            self.consumedUnit = consumedUnit
            self.contractedCost = contractedCost
            self.cumulatedContractedCost = cumulatedContractedCost
            self.cumulatedPricingQuantity = cumulatedPricingQuantity
            self.effectiveCost = effectiveCost
            self.hostProviderName = hostProviderName
            self.invoiceIssuerName = invoiceIssuerName
            self.listCost = listCost
            self.pricingQuantity = pricingQuantity
            self.pricingUnit = pricingUnit
            self.serviceName = serviceName
            self.serviceProviderName = serviceProviderName
            self.billingAccountName = billingAccountName
            self.chargeClass = chargeClass
            self.chargeDescription = chargeDescription
            self.serviceFamilyName = serviceFamilyName
            self.subscriptionId = subscriptionId
            self.zoneId = zoneId
            self.zoneName = zoneName
            self.chargeCategory = .usage
        }

        private init(
            billedCost: Double,
            billingAccountId: String,
            billingCurrency: String,
            billingPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            chargeCategory: Cloudflare.BillableUsageApiUsageRecord.ChargeCategory,
            chargePeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            chargePeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            consumedQuantity: Double,
            consumedUnit: String,
            contractedCost: Double,
            cumulatedContractedCost: Double,
            cumulatedPricingQuantity: Int64,
            effectiveCost: Double,
            hostProviderName: String,
            invoiceIssuerName: String,
            listCost: Double,
            pricingQuantity: Int64,
            pricingUnit: String,
            serviceName: String,
            serviceProviderName: String,
            billingAccountName: String?,
            chargeClass: String?,
            chargeDescription: String?,
            serviceFamilyName: String?,
            subscriptionId: String?,
            zoneId: String?,
            zoneName: String?
        ) {
            self.billedCost = billedCost
            self.billingAccountId = billingAccountId
            self.billingCurrency = billingCurrency
            self.billingPeriodStart = billingPeriodStart
            self.chargeCategory = chargeCategory
            self.chargePeriodEnd = chargePeriodEnd
            self.chargePeriodStart = chargePeriodStart
            self.consumedQuantity = consumedQuantity
            self.consumedUnit = consumedUnit
            self.contractedCost = contractedCost
            self.cumulatedContractedCost = cumulatedContractedCost
            self.cumulatedPricingQuantity = cumulatedPricingQuantity
            self.effectiveCost = effectiveCost
            self.hostProviderName = hostProviderName
            self.invoiceIssuerName = invoiceIssuerName
            self.listCost = listCost
            self.pricingQuantity = pricingQuantity
            self.pricingUnit = pricingUnit
            self.serviceName = serviceName
            self.serviceProviderName = serviceProviderName
            self.billingAccountName = billingAccountName
            self.chargeClass = chargeClass
            self.chargeDescription = chargeDescription
            self.serviceFamilyName = serviceFamilyName
            self.subscriptionId = subscriptionId
            self.zoneId = zoneId
            self.zoneName = zoneName
        }
    }
}

extension Cloudflare.BillableUsageApiUsageRecord.ChargeCategory {
    public var description: String { rawValue }
}

extension Cloudflare.BillableUsageApiUsageRecord {
    public enum ChargeCategory: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usage = "Usage"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillableUsageApiCostAndUsageData: Hashable, Sendable, JSON.Coded {
        @Named("ChargeCategory")
        public let chargeCategory: Cloudflare.BillableUsageApiCostAndUsageData.ChargeCategory
        @Named("ChargeDescription")
        public var chargeDescription: String
        @Named("ChargeFrequency")
        public let chargeFrequency: Cloudflare.BillableUsageApiCostAndUsageData.ChargeFrequency
        @Named("ChargePeriodEnd")
        public var chargePeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("ChargePeriodStart")
        public var chargePeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("ConsumedUnit")
        public var consumedUnit: String
        @Named("HostProviderName")
        public var hostProviderName: String
        @Named("InvoiceIssuerName")
        public var invoiceIssuerName: String
        @Named("ServiceProviderName")
        public var serviceProviderName: String
        @Named("x_BillableMetricId")
        public var xBillableMetricId: String
        @Named("BilledCost")
        public var billedCost: Double?
        @Named("BillingAccountId")
        public var billingAccountId: String?
        @Named("BillingAccountName")
        public var billingAccountName: String?
        @Named("BillingCurrency")
        public var billingCurrency: String?
        @Named("BillingPeriodEnd")
        public var billingPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("BillingPeriodStart")
        public var billingPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("ChargeClass")
        public var chargeClass: String?
        @Named("ConsumedQuantity")
        public var consumedQuantity: Double?
        @Named("ContractedCost")
        public var contractedCost: Double?
        @Named("ContractedUnitPrice")
        public var contractedUnitPrice: Double?
        @Named("EffectiveCost")
        public var effectiveCost: Double?
        @Named("ListCost")
        public var listCost: Double?
        @Named("ListUnitPrice")
        public var listUnitPrice: Double?
        @Named("PricingQuantity")
        public var pricingQuantity: Double?
        @Named("PricingUnit")
        public var pricingUnit: String?
        @Named("RegionId")
        public var regionId: String?
        @Named("RegionName")
        public var regionName: String?
        @Named("SubAccountId")
        public var subAccountId: String?
        @Named("SubAccountName")
        public var subAccountName: String?
        @Named("Tags")
        public var tags: [String: Cloudflare.BillableUsageApiCostAndUsageData.Tags]?
        @Named("x_BillableMetricName")
        public var xBillableMetricName: String?
        @Named("x_ProductCategoryName")
        public var xProductCategoryName: String?
        @Named("x_ProductFamilyId")
        public var xProductFamilyId: String?
        @Named("x_ProductFamilyName")
        public var xProductFamilyName: String?
        @Named("x_ZoneId")
        public var xZoneId: String?
        @Named("x_ZoneName")
        public var xZoneName: String?

        public init(
            chargeDescription: String,
            chargePeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            chargePeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            consumedUnit: String,
            hostProviderName: String,
            invoiceIssuerName: String,
            serviceProviderName: String,
            xBillableMetricId: String,
            billedCost: Double? = nil,
            billingAccountId: String? = nil,
            billingAccountName: String? = nil,
            billingCurrency: String? = nil,
            billingPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            billingPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            chargeClass: String? = nil,
            consumedQuantity: Double? = nil,
            contractedCost: Double? = nil,
            contractedUnitPrice: Double? = nil,
            effectiveCost: Double? = nil,
            listCost: Double? = nil,
            listUnitPrice: Double? = nil,
            pricingQuantity: Double? = nil,
            pricingUnit: String? = nil,
            regionId: String? = nil,
            regionName: String? = nil,
            subAccountId: String? = nil,
            subAccountName: String? = nil,
            tags: [String: Cloudflare.BillableUsageApiCostAndUsageData.Tags]? = nil,
            xBillableMetricName: String? = nil,
            xProductCategoryName: String? = nil,
            xProductFamilyId: String? = nil,
            xProductFamilyName: String? = nil,
            xZoneId: String? = nil,
            xZoneName: String? = nil
        ) {
            self.chargeDescription = chargeDescription
            self.chargePeriodEnd = chargePeriodEnd
            self.chargePeriodStart = chargePeriodStart
            self.consumedUnit = consumedUnit
            self.hostProviderName = hostProviderName
            self.invoiceIssuerName = invoiceIssuerName
            self.serviceProviderName = serviceProviderName
            self.xBillableMetricId = xBillableMetricId
            self.billedCost = billedCost
            self.billingAccountId = billingAccountId
            self.billingAccountName = billingAccountName
            self.billingCurrency = billingCurrency
            self.billingPeriodEnd = billingPeriodEnd
            self.billingPeriodStart = billingPeriodStart
            self.chargeClass = chargeClass
            self.consumedQuantity = consumedQuantity
            self.contractedCost = contractedCost
            self.contractedUnitPrice = contractedUnitPrice
            self.effectiveCost = effectiveCost
            self.listCost = listCost
            self.listUnitPrice = listUnitPrice
            self.pricingQuantity = pricingQuantity
            self.pricingUnit = pricingUnit
            self.regionId = regionId
            self.regionName = regionName
            self.subAccountId = subAccountId
            self.subAccountName = subAccountName
            self.tags = tags
            self.xBillableMetricName = xBillableMetricName
            self.xProductCategoryName = xProductCategoryName
            self.xProductFamilyId = xProductFamilyId
            self.xProductFamilyName = xProductFamilyName
            self.xZoneId = xZoneId
            self.xZoneName = xZoneName
            self.chargeCategory = .usage
            self.chargeFrequency = .usageBased
        }

        private init(
            chargeCategory: Cloudflare.BillableUsageApiCostAndUsageData.ChargeCategory,
            chargeDescription: String,
            chargeFrequency: Cloudflare.BillableUsageApiCostAndUsageData.ChargeFrequency,
            chargePeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            chargePeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            consumedUnit: String,
            hostProviderName: String,
            invoiceIssuerName: String,
            serviceProviderName: String,
            xBillableMetricId: String,
            billedCost: Double?,
            billingAccountId: String?,
            billingAccountName: String?,
            billingCurrency: String?,
            billingPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            billingPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            chargeClass: String?,
            consumedQuantity: Double?,
            contractedCost: Double?,
            contractedUnitPrice: Double?,
            effectiveCost: Double?,
            listCost: Double?,
            listUnitPrice: Double?,
            pricingQuantity: Double?,
            pricingUnit: String?,
            regionId: String?,
            regionName: String?,
            subAccountId: String?,
            subAccountName: String?,
            tags: [String: Cloudflare.BillableUsageApiCostAndUsageData.Tags]?,
            xBillableMetricName: String?,
            xProductCategoryName: String?,
            xProductFamilyId: String?,
            xProductFamilyName: String?,
            xZoneId: String?,
            xZoneName: String?
        ) {
            self.chargeCategory = chargeCategory
            self.chargeDescription = chargeDescription
            self.chargeFrequency = chargeFrequency
            self.chargePeriodEnd = chargePeriodEnd
            self.chargePeriodStart = chargePeriodStart
            self.consumedUnit = consumedUnit
            self.hostProviderName = hostProviderName
            self.invoiceIssuerName = invoiceIssuerName
            self.serviceProviderName = serviceProviderName
            self.xBillableMetricId = xBillableMetricId
            self.billedCost = billedCost
            self.billingAccountId = billingAccountId
            self.billingAccountName = billingAccountName
            self.billingCurrency = billingCurrency
            self.billingPeriodEnd = billingPeriodEnd
            self.billingPeriodStart = billingPeriodStart
            self.chargeClass = chargeClass
            self.consumedQuantity = consumedQuantity
            self.contractedCost = contractedCost
            self.contractedUnitPrice = contractedUnitPrice
            self.effectiveCost = effectiveCost
            self.listCost = listCost
            self.listUnitPrice = listUnitPrice
            self.pricingQuantity = pricingQuantity
            self.pricingUnit = pricingUnit
            self.regionId = regionId
            self.regionName = regionName
            self.subAccountId = subAccountId
            self.subAccountName = subAccountName
            self.tags = tags
            self.xBillableMetricName = xBillableMetricName
            self.xProductCategoryName = xProductCategoryName
            self.xProductFamilyId = xProductFamilyId
            self.xProductFamilyName = xProductFamilyName
            self.xZoneId = xZoneId
            self.xZoneName = xZoneName
        }
    }
}

extension Cloudflare.BillableUsageApiCostAndUsageData.ChargeCategory {
    public var description: String { rawValue }
}

extension Cloudflare.BillableUsageApiCostAndUsageData.ChargeFrequency {
    public var description: String { rawValue }
}

extension Cloudflare.BillableUsageApiCostAndUsageData.Tags {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.BillableUsageApiCostAndUsageData {
    public enum ChargeCategory: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usage = "Usage"
    }
}

extension Cloudflare.BillableUsageApiCostAndUsageData {
    public enum ChargeFrequency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usageBased = "Usage-Based"
    }
}

extension Cloudflare.BillableUsageApiCostAndUsageData {
    public enum Tags: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillableUsageApiV2DimensionFilter: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: String
        @Named("Values")
        public var values: [String]

        public init(key: String, values: [String]) {
            self.key = key
            self.values = values
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillableUsageApiV2TagFilter: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: String
        @Named("Values")
        public var values: [String]

        public init(key: String, values: [String]) {
            self.key = key
            self.values = values
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsAccountBillingHistory: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var amount: Double?
        public var amountToPay: Double?
        public var currency: String?
        public var description: String?
        public var externalInvoiceId: String?
        public var hostedInvoiceUrl: String?
        public var id: String?
        public var invoiceId: String?
        public var occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var receiptId: String?
        public var source: String?
        public var sourceInvoiceId: String?
        public var status: String?
        public var type: String?

        public init(
            action: String? = nil,
            amount: Double? = nil,
            amountToPay: Double? = nil,
            currency: String? = nil,
            description: String? = nil,
            externalInvoiceId: String? = nil,
            hostedInvoiceUrl: String? = nil,
            id: String? = nil,
            invoiceId: String? = nil,
            occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            receiptId: String? = nil,
            source: String? = nil,
            sourceInvoiceId: String? = nil,
            status: String? = nil,
            type: String? = nil
        ) {
            self.action = action
            self.amount = amount
            self.amountToPay = amountToPay
            self.currency = currency
            self.description = description
            self.externalInvoiceId = externalInvoiceId
            self.hostedInvoiceUrl = hostedInvoiceUrl
            self.id = id
            self.invoiceId = invoiceId
            self.occurredAt = occurredAt
            self.receiptId = receiptId
            self.source = source
            self.sourceInvoiceId = sourceInvoiceId
            self.status = status
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingSpendPoliciesMessage: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingSpendPoliciesPolicyAuditEntry: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.BillingSpendPoliciesPolicyAuditEntry.Action
        public var balanceCents: Int64
        public var billingPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var billingPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var policyVersion: Int64
        public var reason: String
        public var source: Cloudflare.BillingSpendPoliciesPolicyAuditEntry.Source
        public var thresholdCents: Int64
        public var trigger: String

        public init(
            action: Cloudflare.BillingSpendPoliciesPolicyAuditEntry.Action,
            balanceCents: Int64,
            billingPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            billingPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            policyVersion: Int64,
            reason: String,
            source: Cloudflare.BillingSpendPoliciesPolicyAuditEntry.Source,
            thresholdCents: Int64,
            trigger: String
        ) {
            self.action = action
            self.balanceCents = balanceCents
            self.billingPeriodEnd = billingPeriodEnd
            self.billingPeriodStart = billingPeriodStart
            self.createdAt = createdAt
            self.policyVersion = policyVersion
            self.reason = reason
            self.source = source
            self.thresholdCents = thresholdCents
            self.trigger = trigger
        }
    }
}

extension Cloudflare.BillingSpendPoliciesPolicyAuditEntry.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "notification": .notification
            case "usage_block": .usageBlock
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notification: "notification"
        case .usageBlock: "usage_block"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BillingSpendPoliciesPolicyAuditEntry.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "kafka": .kafka
            case "policy_revision": .policyRevision
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .kafka: "kafka"
        case .policyRevision: "policy_revision"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BillingSpendPoliciesPolicyAuditEntry {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notification
        case usageBlock
        case other(String)
    }
}

extension Cloudflare.BillingSpendPoliciesPolicyAuditEntry {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case kafka
        case policyRevision
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrexApiMessage: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var message: String?

        public init(code: Int64? = nil, message: String? = nil) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct BrexPaginationInfo: Hashable, Sendable, JSON.Coded {
        public var perPage: Int64
        public var cursor: String?

        public init(perPage: Int64, cursor: String? = nil) {
            self.perPage = perPage
            self.cursor = cursor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrexExtensionEventLogRow: Hashable, Sendable, JSON.Coded {
        public var action: String?
        @Named("durationMs")
        public var durationMs: Double?
        @Named("eventId")
        public var eventId: String?
        @Named("eventName")
        public var eventName: String?
        @Named("inventoryExtensionId")
        public var inventoryExtensionId: String?
        @Named("inventoryExtensionName")
        public var inventoryExtensionName: String?
        @Named("inventoryExtensionVersion")
        public var inventoryExtensionVersion: String?
        @Named("matchedDlpProfiles")
        public var matchedDlpProfiles: [String]?
        @Named("policyId")
        public var policyId: String?
        @Named("registrationId")
        public var registrationId: String?
        public var timestamp: String?
        public var url: String?
        @Named("userEmail")
        public var userEmail: String?

        public init(
            action: String? = nil,
            durationMs: Double? = nil,
            eventId: String? = nil,
            eventName: String? = nil,
            inventoryExtensionId: String? = nil,
            inventoryExtensionName: String? = nil,
            inventoryExtensionVersion: String? = nil,
            matchedDlpProfiles: [String]? = nil,
            policyId: String? = nil,
            registrationId: String? = nil,
            timestamp: String? = nil,
            url: String? = nil,
            userEmail: String? = nil
        ) {
            self.action = action
            self.durationMs = durationMs
            self.eventId = eventId
            self.eventName = eventName
            self.inventoryExtensionId = inventoryExtensionId
            self.inventoryExtensionName = inventoryExtensionName
            self.inventoryExtensionVersion = inventoryExtensionVersion
            self.matchedDlpProfiles = matchedDlpProfiles
            self.policyId = policyId
            self.registrationId = registrationId
            self.timestamp = timestamp
            self.url = url
            self.userEmail = userEmail
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrexPagePaginationInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var page: Int64
        public var perPage: Int64
        public var totalCount: Int64?

        public init(count: Int64, page: Int64, perPage: Int64, totalCount: Int64? = nil) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrexBrowserExtensionConfig: Hashable, Sendable, JSON.Coded {
        public var teamDomain: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var minExtensionVersion: String?

        public init(teamDomain: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, minExtensionVersion: String? = nil) {
            self.teamDomain = teamDomain
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.minExtensionVersion = minExtensionVersion
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrapiSerializedAXNode: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var autocomplete: String?
        public var checked: Cloudflare.BrapiSerializedAXNode.Checked?
        public var children: [Cloudflare.BrapiSerializedAXNode]?
        public var description: String?
        public var disabled: Bool?
        public var expanded: Bool?
        public var focused: Bool?
        public var haspopup: String?
        public var invalid: String?
        public var keyshortcuts: String?
        public var level: Double?
        public var modal: Bool?
        public var multiline: Bool?
        public var multiselectable: Bool?
        public var name: String?
        public var orientation: String?
        public var pressed: Cloudflare.BrapiSerializedAXNode.Pressed?
        public var readonly: Bool?
        public var required: Bool?
        public var roledescription: String?
        public var selected: Bool?
        public var value: Cloudflare.BrapiSerializedAXNode.Value?
        public var valuemax: Double?
        public var valuemin: Double?
        public var valuetext: String?

        public init(
            role: String,
            autocomplete: String? = nil,
            checked: Cloudflare.BrapiSerializedAXNode.Checked? = nil,
            children: [Cloudflare.BrapiSerializedAXNode]? = nil,
            description: String? = nil,
            disabled: Bool? = nil,
            expanded: Bool? = nil,
            focused: Bool? = nil,
            haspopup: String? = nil,
            invalid: String? = nil,
            keyshortcuts: String? = nil,
            level: Double? = nil,
            modal: Bool? = nil,
            multiline: Bool? = nil,
            multiselectable: Bool? = nil,
            name: String? = nil,
            orientation: String? = nil,
            pressed: Cloudflare.BrapiSerializedAXNode.Pressed? = nil,
            readonly: Bool? = nil,
            required: Bool? = nil,
            roledescription: String? = nil,
            selected: Bool? = nil,
            value: Cloudflare.BrapiSerializedAXNode.Value? = nil,
            valuemax: Double? = nil,
            valuemin: Double? = nil,
            valuetext: String? = nil
        ) {
            self.role = role
            self.autocomplete = autocomplete
            self.checked = checked
            self.children = children
            self.description = description
            self.disabled = disabled
            self.expanded = expanded
            self.focused = focused
            self.haspopup = haspopup
            self.invalid = invalid
            self.keyshortcuts = keyshortcuts
            self.level = level
            self.modal = modal
            self.multiline = multiline
            self.multiselectable = multiselectable
            self.name = name
            self.orientation = orientation
            self.pressed = pressed
            self.readonly = readonly
            self.required = required
            self.roledescription = roledescription
            self.selected = selected
            self.value = value
            self.valuemax = valuemax
            self.valuemin = valuemin
            self.valuetext = valuetext
        }
    }
}

extension Cloudflare.BrapiSerializedAXNode.Checked {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("mixed")].contains(json) { return .mixed(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .mixed(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.BrapiSerializedAXNode.Pressed {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("mixed")].contains(json) { return .mixed(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .mixed(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.BrapiSerializedAXNode.Value {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.BrapiSerializedAXNode {
    public enum Checked: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case mixed(String)
        case other(JSON)
    }
}

extension Cloudflare.BrapiSerializedAXNode {
    public enum Pressed: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case mixed(String)
        case other(JSON)
    }
}

extension Cloudflare.BrapiSerializedAXNode {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}
