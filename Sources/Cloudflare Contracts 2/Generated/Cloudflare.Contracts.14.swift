public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Populate: Populate.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Reply.Create
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/datasets/populate"
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate {
    public enum Reply {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var properties: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Reply.Create.Properties
        public var type: String

        @inline(never)
        public init(properties: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Reply.Create.Properties, type: String) {
            self.properties = properties
            self.type = type
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Reply.Create.Properties.Datasets.Items {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var attackers: Cloudflare.Attackers
        public var categories: Cloudflare.Attackers
        @Named("datasetId")
        public var datasetId: Cloudflare.Items
        @Named("indicatorTypes")
        public var indicatorTypes: Cloudflare.Attackers
        @Named("processingTimeMs")
        public var processingTimeMs: Cloudflare.Items
        @Named("targetIndustries")
        public var targetIndustries: Cloudflare.Attackers
        @Named("totalProcessed")
        public var totalProcessed: Cloudflare.Items

        public init(
            attackers: Cloudflare.Attackers,
            categories: Cloudflare.Attackers,
            datasetId: Cloudflare.Items,
            indicatorTypes: Cloudflare.Attackers,
            processingTimeMs: Cloudflare.Items,
            targetIndustries: Cloudflare.Attackers,
            totalProcessed: Cloudflare.Items
        ) {
            self.attackers = attackers
            self.categories = categories
            self.datasetId = datasetId
            self.indicatorTypes = indicatorTypes
            self.processingTimeMs = processingTimeMs
            self.targetIndustries = targetIndustries
            self.totalProcessed = totalProcessed
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Reply.Create.Properties.Datasets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var properties: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Reply.Create.Properties.Datasets.Items.Properties
        public var type: String

        public init(properties: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Reply.Create.Properties.Datasets.Items.Properties, type: String) {
            self.properties = properties
            self.type = type
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Reply.Create.Properties.Summary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        @Named("failedDatasets")
        public var failedDatasets: Cloudflare.Items
        @Named("successfulDatasets")
        public var successfulDatasets: Cloudflare.Items
        @Named("totalDatasets")
        public var totalDatasets: Cloudflare.Items
        @Named("totalIndicatorTypes")
        public var totalIndicatorTypes: Cloudflare.Items
        @Named("totalProcessingTimeMs")
        public var totalProcessingTimeMs: Cloudflare.Items

        public init(
            failedDatasets: Cloudflare.Items,
            successfulDatasets: Cloudflare.Items,
            totalDatasets: Cloudflare.Items,
            totalIndicatorTypes: Cloudflare.Items,
            totalProcessingTimeMs: Cloudflare.Items
        ) {
            self.failedDatasets = failedDatasets
            self.successfulDatasets = successfulDatasets
            self.totalDatasets = totalDatasets
            self.totalIndicatorTypes = totalIndicatorTypes
            self.totalProcessingTimeMs = totalProcessingTimeMs
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Reply.Create.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Datasets: Hashable, Sendable, JSON.Coded {
        public var items: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Reply.Create.Properties.Datasets.Items
        public var type: String

        public init(items: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Reply.Create.Properties.Datasets.Items, type: String) {
            self.items = items
            self.type = type
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Reply.Create.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary: Hashable, Sendable, JSON.Coded {
        public var properties: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Reply.Create.Properties.Summary.Properties
        public var type: String

        public init(properties: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Reply.Create.Properties.Summary.Properties, type: String) {
            self.properties = properties
            self.type = type
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: Cloudflare.Items
        public var datasets: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Reply.Create.Properties.Datasets
        public var errors: Cloudflare.GetAttackerListReply
        public var summary: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Reply.Create.Properties.Summary

        @inline(never)
        public init(
            accountId: Cloudflare.Items,
            datasets: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Reply.Create.Properties.Datasets,
            errors: Cloudflare.GetAttackerListReply,
            summary: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Reply.Create.Properties.Summary
        ) {
            self.accountId = accountId
            self.datasets = datasets
            self.errors = errors
            self.summary = summary
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preferences: Preferences.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.GetDatasetPreferencesReadReply
            func replace(
                accountId: String,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetDatasetPreferencesReadReply
            func delete(
                accountId: String,
                _ query: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Request.DeleteQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetDatasetPreferencesReadReply
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/datasets/preferences"
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/datasets/preferences"
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Request.Replace.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/datasets/preferences"
        HTTP.Query.form(CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Request.DeleteQuery.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("datasetIds")
        public var datasetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var scope: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Request.Replace.Scope

        public init(datasetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], scope: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Request.Replace.Scope) {
            self.datasetIds = datasetIds
            self.scope = scope
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var scope: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Request.DeleteQuery.Scope

        public init(scope: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Request.DeleteQuery.Scope) {
            self.scope = scope
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Request.Replace.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "account": .account
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .account: "account"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Request.Replace {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case account
        case other(String)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Request.DeleteQuery.Scope {
    public var description: String { rawValue }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Request.DeleteQuery {
    public enum Scope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case user
        case account
    }
}
