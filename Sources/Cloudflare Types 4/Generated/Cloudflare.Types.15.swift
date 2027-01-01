public import Cloudflare_Namespace
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectDevice: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectDevice.TypeValue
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
            self.type = .device
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectDevice.TypeValue,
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

extension Cloudflare.ResourceTaggingTaggedResourceObjectDevice.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectDevice {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case device
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectDnsRecord: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectDnsRecord.TypeValue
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
            self.type = .dnsRecord
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectDnsRecord.TypeValue,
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

extension Cloudflare.ResourceTaggingTaggedResourceObjectDnsRecord.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectDnsRecord {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dnsRecord = "dns_record"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectDurableObjectNamespace: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectDurableObjectNamespace.TypeValue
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
            self.type = .durableObjectNamespace
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectDurableObjectNamespace.TypeValue,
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

extension Cloudflare.ResourceTaggingTaggedResourceObjectDurableObjectNamespace.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectDurableObjectNamespace {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case durableObjectNamespace = "durable_object_namespace"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectGatewayList: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectGatewayList.TypeValue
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
            self.type = .gatewayList
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectGatewayList.TypeValue,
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

extension Cloudflare.ResourceTaggingTaggedResourceObjectGatewayList.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectGatewayList {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gatewayList = "gateway_list"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectGatewayRule: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectGatewayRule.TypeValue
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
            self.type = .gatewayRule
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectGatewayRule.TypeValue,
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

extension Cloudflare.ResourceTaggingTaggedResourceObjectGatewayRule.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectGatewayRule {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gatewayRule = "gateway_rule"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectHealthcheck: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectHealthcheck.TypeValue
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
            self.type = .healthcheck
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectHealthcheck.TypeValue,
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

extension Cloudflare.ResourceTaggingTaggedResourceObjectHealthcheck.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectHealthcheck {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case healthcheck
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectImage: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectImage.TypeValue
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
            self.type = .image
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectImage.TypeValue,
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

extension Cloudflare.ResourceTaggingTaggedResourceObjectImage.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectImage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case image
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectInfrastructureTarget: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectInfrastructureTarget.TypeValue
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
            self.type = .infrastructureTarget
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectInfrastructureTarget.TypeValue,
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

extension Cloudflare.ResourceTaggingTaggedResourceObjectInfrastructureTarget.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectInfrastructureTarget {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case infrastructureTarget = "infrastructure_target"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectKvNamespace: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectKvNamespace.TypeValue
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
            self.type = .kvNamespace
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectKvNamespace.TypeValue,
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

extension Cloudflare.ResourceTaggingTaggedResourceObjectKvNamespace.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectKvNamespace {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case kvNamespace = "kv_namespace"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectLoadBalancer: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectLoadBalancer.TypeValue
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
            self.type = .loadBalancer
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectLoadBalancer.TypeValue,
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

extension Cloudflare.ResourceTaggingTaggedResourceObjectLoadBalancer.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectLoadBalancer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case loadBalancer = "load_balancer"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectLoadBalancerMonitor: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectLoadBalancerMonitor.TypeValue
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
            self.type = .loadBalancerMonitor
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectLoadBalancerMonitor.TypeValue,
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

extension Cloudflare.ResourceTaggingTaggedResourceObjectLoadBalancerMonitor.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectLoadBalancerMonitor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case loadBalancerMonitor = "load_balancer_monitor"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectLoadBalancerPool: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectLoadBalancerPool.TypeValue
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
            self.type = .loadBalancerPool
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectLoadBalancerPool.TypeValue,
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

extension Cloudflare.ResourceTaggingTaggedResourceObjectLoadBalancerPool.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectLoadBalancerPool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case loadBalancerPool = "load_balancer_pool"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectManagedClientCertificate: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectManagedClientCertificate.TypeValue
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
            self.type = .managedClientCertificate
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectManagedClientCertificate.TypeValue,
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

extension Cloudflare.ResourceTaggingTaggedResourceObjectManagedClientCertificate.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectManagedClientCertificate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case managedClientCertificate = "managed_client_certificate"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectPagesProject: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectPagesProject.TypeValue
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
            self.type = .pagesProject
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectPagesProject.TypeValue,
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

extension Cloudflare.ResourceTaggingTaggedResourceObjectPagesProject.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectPagesProject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pagesProject = "pages_project"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectQueue: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectQueue.TypeValue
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
            self.type = .queue
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectQueue.TypeValue,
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

extension Cloudflare.ResourceTaggingTaggedResourceObjectQueue.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectQueue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queue
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectR2Bucket: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectR2Bucket.TypeValue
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
            self.type = .r2Bucket
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectR2Bucket.TypeValue,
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

extension Cloudflare.ResourceTaggingTaggedResourceObjectR2Bucket.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectR2Bucket {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case r2Bucket = "r2_bucket"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectResourceShare: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectResourceShare.TypeValue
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
            self.type = .resourceShare
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectResourceShare.TypeValue,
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

extension Cloudflare.ResourceTaggingTaggedResourceObjectResourceShare.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectResourceShare {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resourceShare = "resource_share"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectStreamLiveInput: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectStreamLiveInput.TypeValue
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
            self.type = .streamLiveInput
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectStreamLiveInput.TypeValue,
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

extension Cloudflare.ResourceTaggingTaggedResourceObjectStreamLiveInput.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectStreamLiveInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case streamLiveInput = "stream_live_input"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectStreamVideo: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectStreamVideo.TypeValue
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
            self.type = .streamVideo
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectStreamVideo.TypeValue,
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

extension Cloudflare.ResourceTaggingTaggedResourceObjectStreamVideo.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectStreamVideo {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case streamVideo = "stream_video"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectVectorizeIndex: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectVectorizeIndex.TypeValue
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
            self.type = .vectorizeIndex
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectVectorizeIndex.TypeValue,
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

extension Cloudflare.ResourceTaggingTaggedResourceObjectVectorizeIndex.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectVectorizeIndex {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vectorizeIndex = "vectorize_index"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectWorker: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectWorker.TypeValue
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
            self.type = .worker
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectWorker.TypeValue,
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

extension Cloudflare.ResourceTaggingTaggedResourceObjectWorker.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectWorker {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case worker
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectWorkerRoute: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectWorkerRoute.TypeValue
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
            self.type = .workerRoute
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectWorkerRoute.TypeValue,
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

extension Cloudflare.ResourceTaggingTaggedResourceObjectWorkerRoute.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectWorkerRoute {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workerRoute = "worker_route"
    }
}
