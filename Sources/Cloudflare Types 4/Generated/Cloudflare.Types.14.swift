public import Cloudflare_Namespace
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectAccessApplication: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectAccessApplication.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(etag: String, id: String, name: String, tags: [String: String], tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .accessApplication
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectAccessApplication.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAccessApplication.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAccessApplication {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accessApplication = "access_application"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectAccessApplicationPolicy: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectAccessApplicationPolicy.TypeValue
        public var accessApplicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var zoneId: String
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            accessApplicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            zoneId: String,
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.accessApplicationId = accessApplicationId
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.zoneId = zoneId
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .accessApplicationPolicy
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectAccessApplicationPolicy.TypeValue,
            accessApplicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            zoneId: String,
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.accessApplicationId = accessApplicationId
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.zoneId = zoneId
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAccessApplicationPolicy.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAccessApplicationPolicy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accessApplicationPolicy = "access_application_policy"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectAccessGroup: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectAccessGroup.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(etag: String, id: String, name: String, tags: [String: String], tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .accessGroup
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectAccessGroup.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAccessGroup.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAccessGroup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accessGroup = "access_group"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectAccessServiceToken: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectAccessServiceToken.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(etag: String, id: String, name: String, tags: [String: String], tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .accessServiceToken
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectAccessServiceToken.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAccessServiceToken.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAccessServiceToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accessServiceToken = "access_service_token"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectAccount: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectAccount.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(etag: String, id: String, name: String, tags: [String: String], tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .account
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectAccount.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAccount.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAccount {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case account
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectAccountRuleset: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectAccountRuleset.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(etag: String, id: String, name: String, tags: [String: String], tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .accountRuleset
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectAccountRuleset.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAccountRuleset.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAccountRuleset {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountRuleset = "account_ruleset"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectAiGateway: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectAiGateway.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(etag: String, id: String, name: String, tags: [String: String], tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .aiGateway
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectAiGateway.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAiGateway.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAiGateway {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiGateway = "ai_gateway"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectAiSearchInstance: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectAiSearchInstance.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(etag: String, id: String, name: String, tags: [String: String], tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .aiSearchInstance
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectAiSearchInstance.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAiSearchInstance.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAiSearchInstance {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiSearchInstance = "ai_search_instance"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectAiSearchNamespace: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectAiSearchNamespace.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(etag: String, id: String, name: String, tags: [String: String], tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .aiSearchNamespace
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectAiSearchNamespace.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAiSearchNamespace.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAiSearchNamespace {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiSearchNamespace = "ai_search_namespace"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectAlertingPolicy: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectAlertingPolicy.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(etag: String, id: String, name: String, tags: [String: String], tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .alertingPolicy
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectAlertingPolicy.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAlertingPolicy.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAlertingPolicy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case alertingPolicy = "alerting_policy"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectAlertingWebhook: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectAlertingWebhook.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(etag: String, id: String, name: String, tags: [String: String], tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .alertingWebhook
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectAlertingWebhook.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAlertingWebhook.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAlertingWebhook {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case alertingWebhook = "alerting_webhook"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectApiGatewayOperation: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectApiGatewayOperation.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var zoneId: String
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(etag: String, id: String, name: String, tags: [String: String], zoneId: String, tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.zoneId = zoneId
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .apiGatewayOperation
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectApiGatewayOperation.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            zoneId: String,
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.zoneId = zoneId
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectApiGatewayOperation.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectApiGatewayOperation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiGatewayOperation = "api_gateway_operation"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectAppLibraryApplication: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectAppLibraryApplication.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(etag: String, id: String, name: String, tags: [String: String], tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .appLibraryApplication
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectAppLibraryApplication.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAppLibraryApplication.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectAppLibraryApplication {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appLibraryApplication = "app_library_application"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectCloudflaredTunnel: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectCloudflaredTunnel.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(etag: String, id: String, name: String, tags: [String: String], tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .cloudflaredTunnel
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectCloudflaredTunnel.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectCloudflaredTunnel.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectCloudflaredTunnel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cloudflaredTunnel = "cloudflared_tunnel"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectCustomCertificate: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectCustomCertificate.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var zoneId: String
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(etag: String, id: String, name: String, tags: [String: String], zoneId: String, tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.zoneId = zoneId
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .customCertificate
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectCustomCertificate.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            zoneId: String,
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.zoneId = zoneId
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectCustomCertificate.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectCustomCertificate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customCertificate = "custom_certificate"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectCustomHostname: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectCustomHostname.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var zoneId: String
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(etag: String, id: String, name: String, tags: [String: String], zoneId: String, tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.zoneId = zoneId
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .customHostname
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectCustomHostname.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            zoneId: String,
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.zoneId = zoneId
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectCustomHostname.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectCustomHostname {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customHostname = "custom_hostname"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectCwsDeployment: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectCwsDeployment.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(etag: String, id: String, name: String, tags: [String: String], tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .cwsDeployment
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectCwsDeployment.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectCwsDeployment.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectCwsDeployment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cwsDeployment = "cws_deployment"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectCwsPolicy: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectCwsPolicy.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(etag: String, id: String, name: String, tags: [String: String], tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .cwsPolicy
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectCwsPolicy.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectCwsPolicy.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectCwsPolicy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cwsPolicy = "cws_policy"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectCwsPolicySet: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectCwsPolicySet.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(etag: String, id: String, name: String, tags: [String: String], tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .cwsPolicySet
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectCwsPolicySet.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectCwsPolicySet.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectCwsPolicySet {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cwsPolicySet = "cws_policy_set"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectCwsWorkload: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectCwsWorkload.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(etag: String, id: String, name: String, tags: [String: String], tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .cwsWorkload
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectCwsWorkload.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectCwsWorkload.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectCwsWorkload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cwsWorkload = "cws_workload"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectD1Database: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectD1Database.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(etag: String, id: String, name: String, tags: [String: String], tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .d1Database
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectD1Database.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectD1Database.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectD1Database {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case d1Database = "d1_database"
    }
}
