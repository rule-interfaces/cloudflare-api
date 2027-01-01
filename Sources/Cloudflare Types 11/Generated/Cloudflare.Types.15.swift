public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    public enum ResourceTaggingTaggedResourceObject: Hashable, Sendable, JSON.Coded {
        indirect case resourceTaggingTaggedResourceObjectAccessApplication(Cloudflare.ResourceTaggingTaggedResourceObjectAccessApplication)
        indirect case resourceTaggingTaggedResourceObjectAccessApplicationPolicy(Cloudflare.ResourceTaggingTaggedResourceObjectAccessApplicationPolicy)
        indirect case resourceTaggingTaggedResourceObjectAccessGroup(Cloudflare.ResourceTaggingTaggedResourceObjectAccessGroup)
        indirect case resourceTaggingTaggedResourceObjectAccessServiceToken(Cloudflare.ResourceTaggingTaggedResourceObjectAccessServiceToken)
        indirect case resourceTaggingTaggedResourceObjectAccount(Cloudflare.ResourceTaggingTaggedResourceObjectAccount)
        indirect case resourceTaggingTaggedResourceObjectAccountRuleset(Cloudflare.ResourceTaggingTaggedResourceObjectAccountRuleset)
        indirect case resourceTaggingTaggedResourceObjectAiGateway(Cloudflare.ResourceTaggingTaggedResourceObjectAiGateway)
        indirect case resourceTaggingTaggedResourceObjectAiSearchInstance(Cloudflare.ResourceTaggingTaggedResourceObjectAiSearchInstance)
        indirect case resourceTaggingTaggedResourceObjectAiSearchNamespace(Cloudflare.ResourceTaggingTaggedResourceObjectAiSearchNamespace)
        indirect case resourceTaggingTaggedResourceObjectAlertingPolicy(Cloudflare.ResourceTaggingTaggedResourceObjectAlertingPolicy)
        indirect case resourceTaggingTaggedResourceObjectAlertingWebhook(Cloudflare.ResourceTaggingTaggedResourceObjectAlertingWebhook)
        indirect case resourceTaggingTaggedResourceObjectApiGatewayOperation(Cloudflare.ResourceTaggingTaggedResourceObjectApiGatewayOperation)
        indirect case resourceTaggingTaggedResourceObjectAppLibraryApplication(Cloudflare.ResourceTaggingTaggedResourceObjectAppLibraryApplication)
        indirect case resourceTaggingTaggedResourceObjectCloudflaredTunnel(Cloudflare.ResourceTaggingTaggedResourceObjectCloudflaredTunnel)
        indirect case resourceTaggingTaggedResourceObjectCustomCertificate(Cloudflare.ResourceTaggingTaggedResourceObjectCustomCertificate)
        indirect case resourceTaggingTaggedResourceObjectCustomHostname(Cloudflare.ResourceTaggingTaggedResourceObjectCustomHostname)
        indirect case resourceTaggingTaggedResourceObjectCwsDeployment(Cloudflare.ResourceTaggingTaggedResourceObjectCwsDeployment)
        indirect case resourceTaggingTaggedResourceObjectCwsPolicy(Cloudflare.ResourceTaggingTaggedResourceObjectCwsPolicy)
        indirect case resourceTaggingTaggedResourceObjectCwsPolicySet(Cloudflare.ResourceTaggingTaggedResourceObjectCwsPolicySet)
        indirect case resourceTaggingTaggedResourceObjectCwsWorkload(Cloudflare.ResourceTaggingTaggedResourceObjectCwsWorkload)
        indirect case resourceTaggingTaggedResourceObjectD1Database(Cloudflare.ResourceTaggingTaggedResourceObjectD1Database)
        indirect case resourceTaggingTaggedResourceObjectDevice(Cloudflare.ResourceTaggingTaggedResourceObjectDevice)
        indirect case resourceTaggingTaggedResourceObjectDnsRecord(Cloudflare.ResourceTaggingTaggedResourceObjectDnsRecord)
        indirect case resourceTaggingTaggedResourceObjectDurableObjectNamespace(Cloudflare.ResourceTaggingTaggedResourceObjectDurableObjectNamespace)
        indirect case resourceTaggingTaggedResourceObjectGatewayList(Cloudflare.ResourceTaggingTaggedResourceObjectGatewayList)
        indirect case resourceTaggingTaggedResourceObjectGatewayRule(Cloudflare.ResourceTaggingTaggedResourceObjectGatewayRule)
        indirect case resourceTaggingTaggedResourceObjectHealthcheck(Cloudflare.ResourceTaggingTaggedResourceObjectHealthcheck)
        indirect case resourceTaggingTaggedResourceObjectImage(Cloudflare.ResourceTaggingTaggedResourceObjectImage)
        indirect case resourceTaggingTaggedResourceObjectInfrastructureTarget(Cloudflare.ResourceTaggingTaggedResourceObjectInfrastructureTarget)
        indirect case resourceTaggingTaggedResourceObjectKvNamespace(Cloudflare.ResourceTaggingTaggedResourceObjectKvNamespace)
        indirect case resourceTaggingTaggedResourceObjectLoadBalancer(Cloudflare.ResourceTaggingTaggedResourceObjectLoadBalancer)
        indirect case resourceTaggingTaggedResourceObjectLoadBalancerMonitor(Cloudflare.ResourceTaggingTaggedResourceObjectLoadBalancerMonitor)
        indirect case resourceTaggingTaggedResourceObjectLoadBalancerPool(Cloudflare.ResourceTaggingTaggedResourceObjectLoadBalancerPool)
        indirect case resourceTaggingTaggedResourceObjectManagedClientCertificate(Cloudflare.ResourceTaggingTaggedResourceObjectManagedClientCertificate)
        indirect case resourceTaggingTaggedResourceObjectNamespaceWorker(Cloudflare.ResourceTaggingTaggedResourceObjectNamespaceWorker)
        indirect case resourceTaggingTaggedResourceObjectPagesProject(Cloudflare.ResourceTaggingTaggedResourceObjectPagesProject)
        indirect case resourceTaggingTaggedResourceObjectQueue(Cloudflare.ResourceTaggingTaggedResourceObjectQueue)
        indirect case resourceTaggingTaggedResourceObjectR2Bucket(Cloudflare.ResourceTaggingTaggedResourceObjectR2Bucket)
        indirect case resourceTaggingTaggedResourceObjectResourceShare(Cloudflare.ResourceTaggingTaggedResourceObjectResourceShare)
        indirect case resourceTaggingTaggedResourceObjectStreamLiveInput(Cloudflare.ResourceTaggingTaggedResourceObjectStreamLiveInput)
        indirect case resourceTaggingTaggedResourceObjectStreamVideo(Cloudflare.ResourceTaggingTaggedResourceObjectStreamVideo)
        indirect case resourceTaggingTaggedResourceObjectVectorizeIndex(Cloudflare.ResourceTaggingTaggedResourceObjectVectorizeIndex)
        indirect case resourceTaggingTaggedResourceObjectWorker(Cloudflare.ResourceTaggingTaggedResourceObjectWorker)
        indirect case resourceTaggingTaggedResourceObjectWorkerRoute(Cloudflare.ResourceTaggingTaggedResourceObjectWorkerRoute)
        indirect case resourceTaggingTaggedResourceObjectWorkerVersion(Cloudflare.ResourceTaggingTaggedResourceObjectWorkerVersion)
        indirect case resourceTaggingTaggedResourceObjectZone(Cloudflare.ResourceTaggingTaggedResourceObjectZone)
        indirect case resourceTaggingTaggedResourceObjectZoneRuleset(Cloudflare.ResourceTaggingTaggedResourceObjectZoneRuleset)
        case other(JSON)
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObject {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("access_application_policy") {
                    return .resourceTaggingTaggedResourceObjectAccessApplicationPolicy(try Cloudflare.ResourceTaggingTaggedResourceObjectAccessApplicationPolicy.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("api_gateway_operation") {
                    return .resourceTaggingTaggedResourceObjectApiGatewayOperation(try Cloudflare.ResourceTaggingTaggedResourceObjectApiGatewayOperation.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("custom_certificate") {
                    return .resourceTaggingTaggedResourceObjectCustomCertificate(try Cloudflare.ResourceTaggingTaggedResourceObjectCustomCertificate.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("custom_hostname") {
                    return .resourceTaggingTaggedResourceObjectCustomHostname(try Cloudflare.ResourceTaggingTaggedResourceObjectCustomHostname.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("dns_record") {
                    return .resourceTaggingTaggedResourceObjectDnsRecord(try Cloudflare.ResourceTaggingTaggedResourceObjectDnsRecord.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("healthcheck") {
                    return .resourceTaggingTaggedResourceObjectHealthcheck(try Cloudflare.ResourceTaggingTaggedResourceObjectHealthcheck.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("load_balancer") {
                    return .resourceTaggingTaggedResourceObjectLoadBalancer(try Cloudflare.ResourceTaggingTaggedResourceObjectLoadBalancer.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("managed_client_certificate") {
                    return .resourceTaggingTaggedResourceObjectManagedClientCertificate(try Cloudflare.ResourceTaggingTaggedResourceObjectManagedClientCertificate.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("worker_route") {
                    return .resourceTaggingTaggedResourceObjectWorkerRoute(try Cloudflare.ResourceTaggingTaggedResourceObjectWorkerRoute.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("worker_version") {
                    return .resourceTaggingTaggedResourceObjectWorkerVersion(try Cloudflare.ResourceTaggingTaggedResourceObjectWorkerVersion.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("zone") { return .resourceTaggingTaggedResourceObjectZone(try Cloudflare.ResourceTaggingTaggedResourceObjectZone.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("zone_ruleset") {
                    return .resourceTaggingTaggedResourceObjectZoneRuleset(try Cloudflare.ResourceTaggingTaggedResourceObjectZoneRuleset.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("access_application") {
                    return .resourceTaggingTaggedResourceObjectAccessApplication(try Cloudflare.ResourceTaggingTaggedResourceObjectAccessApplication.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("access_group") {
                    return .resourceTaggingTaggedResourceObjectAccessGroup(try Cloudflare.ResourceTaggingTaggedResourceObjectAccessGroup.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("access_service_token") {
                    return .resourceTaggingTaggedResourceObjectAccessServiceToken(try Cloudflare.ResourceTaggingTaggedResourceObjectAccessServiceToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("account") {
                    return .resourceTaggingTaggedResourceObjectAccount(try Cloudflare.ResourceTaggingTaggedResourceObjectAccount.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("account_ruleset") {
                    return .resourceTaggingTaggedResourceObjectAccountRuleset(try Cloudflare.ResourceTaggingTaggedResourceObjectAccountRuleset.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("ai_gateway") {
                    return .resourceTaggingTaggedResourceObjectAiGateway(try Cloudflare.ResourceTaggingTaggedResourceObjectAiGateway.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("ai_search_instance") {
                    return .resourceTaggingTaggedResourceObjectAiSearchInstance(try Cloudflare.ResourceTaggingTaggedResourceObjectAiSearchInstance.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("ai_search_namespace") {
                    return .resourceTaggingTaggedResourceObjectAiSearchNamespace(try Cloudflare.ResourceTaggingTaggedResourceObjectAiSearchNamespace.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("alerting_policy") {
                    return .resourceTaggingTaggedResourceObjectAlertingPolicy(try Cloudflare.ResourceTaggingTaggedResourceObjectAlertingPolicy.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("alerting_webhook") {
                    return .resourceTaggingTaggedResourceObjectAlertingWebhook(try Cloudflare.ResourceTaggingTaggedResourceObjectAlertingWebhook.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("app_library_application") {
                    return .resourceTaggingTaggedResourceObjectAppLibraryApplication(try Cloudflare.ResourceTaggingTaggedResourceObjectAppLibraryApplication.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("cloudflared_tunnel") {
                    return .resourceTaggingTaggedResourceObjectCloudflaredTunnel(try Cloudflare.ResourceTaggingTaggedResourceObjectCloudflaredTunnel.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("cws_deployment") {
                    return .resourceTaggingTaggedResourceObjectCwsDeployment(try Cloudflare.ResourceTaggingTaggedResourceObjectCwsDeployment.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("cws_policy") {
                    return .resourceTaggingTaggedResourceObjectCwsPolicy(try Cloudflare.ResourceTaggingTaggedResourceObjectCwsPolicy.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("cws_policy_set") {
                    return .resourceTaggingTaggedResourceObjectCwsPolicySet(try Cloudflare.ResourceTaggingTaggedResourceObjectCwsPolicySet.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("cws_workload") {
                    return .resourceTaggingTaggedResourceObjectCwsWorkload(try Cloudflare.ResourceTaggingTaggedResourceObjectCwsWorkload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("d1_database") {
                    return .resourceTaggingTaggedResourceObjectD1Database(try Cloudflare.ResourceTaggingTaggedResourceObjectD1Database.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("device") {
                    return .resourceTaggingTaggedResourceObjectDevice(try Cloudflare.ResourceTaggingTaggedResourceObjectDevice.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("durable_object_namespace") {
                    return .resourceTaggingTaggedResourceObjectDurableObjectNamespace(try Cloudflare.ResourceTaggingTaggedResourceObjectDurableObjectNamespace.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("gateway_list") {
                    return .resourceTaggingTaggedResourceObjectGatewayList(try Cloudflare.ResourceTaggingTaggedResourceObjectGatewayList.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("gateway_rule") {
                    return .resourceTaggingTaggedResourceObjectGatewayRule(try Cloudflare.ResourceTaggingTaggedResourceObjectGatewayRule.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("image") {
                    return .resourceTaggingTaggedResourceObjectImage(try Cloudflare.ResourceTaggingTaggedResourceObjectImage.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("infrastructure_target") {
                    return .resourceTaggingTaggedResourceObjectInfrastructureTarget(try Cloudflare.ResourceTaggingTaggedResourceObjectInfrastructureTarget.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("kv_namespace") {
                    return .resourceTaggingTaggedResourceObjectKvNamespace(try Cloudflare.ResourceTaggingTaggedResourceObjectKvNamespace.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("load_balancer_monitor") {
                    return .resourceTaggingTaggedResourceObjectLoadBalancerMonitor(try Cloudflare.ResourceTaggingTaggedResourceObjectLoadBalancerMonitor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("load_balancer_pool") {
                    return .resourceTaggingTaggedResourceObjectLoadBalancerPool(try Cloudflare.ResourceTaggingTaggedResourceObjectLoadBalancerPool.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("namespace_worker") {
                    return .resourceTaggingTaggedResourceObjectNamespaceWorker(try Cloudflare.ResourceTaggingTaggedResourceObjectNamespaceWorker.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("pages_project") {
                    return .resourceTaggingTaggedResourceObjectPagesProject(try Cloudflare.ResourceTaggingTaggedResourceObjectPagesProject.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("queue") {
                    return .resourceTaggingTaggedResourceObjectQueue(try Cloudflare.ResourceTaggingTaggedResourceObjectQueue.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("r2_bucket") {
                    return .resourceTaggingTaggedResourceObjectR2Bucket(try Cloudflare.ResourceTaggingTaggedResourceObjectR2Bucket.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("resource_share") {
                    return .resourceTaggingTaggedResourceObjectResourceShare(try Cloudflare.ResourceTaggingTaggedResourceObjectResourceShare.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("stream_live_input") {
                    return .resourceTaggingTaggedResourceObjectStreamLiveInput(try Cloudflare.ResourceTaggingTaggedResourceObjectStreamLiveInput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("stream_video") {
                    return .resourceTaggingTaggedResourceObjectStreamVideo(try Cloudflare.ResourceTaggingTaggedResourceObjectStreamVideo.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("vectorize_index") {
                    return .resourceTaggingTaggedResourceObjectVectorizeIndex(try Cloudflare.ResourceTaggingTaggedResourceObjectVectorizeIndex.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("worker") {
                    return .resourceTaggingTaggedResourceObjectWorker(try Cloudflare.ResourceTaggingTaggedResourceObjectWorker.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .resourceTaggingTaggedResourceObjectAccessApplication(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectAccessApplication.coder.json(value)
                case .resourceTaggingTaggedResourceObjectAccessApplicationPolicy(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectAccessApplicationPolicy.coder.json(value)
                case .resourceTaggingTaggedResourceObjectAccessGroup(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectAccessGroup.coder.json(value)
                case .resourceTaggingTaggedResourceObjectAccessServiceToken(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectAccessServiceToken.coder.json(value)
                case .resourceTaggingTaggedResourceObjectAccount(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectAccount.coder.json(value)
                case .resourceTaggingTaggedResourceObjectAccountRuleset(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectAccountRuleset.coder.json(value)
                case .resourceTaggingTaggedResourceObjectAiGateway(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectAiGateway.coder.json(value)
                case .resourceTaggingTaggedResourceObjectAiSearchInstance(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectAiSearchInstance.coder.json(value)
                case .resourceTaggingTaggedResourceObjectAiSearchNamespace(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectAiSearchNamespace.coder.json(value)
                case .resourceTaggingTaggedResourceObjectAlertingPolicy(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectAlertingPolicy.coder.json(value)
                case .resourceTaggingTaggedResourceObjectAlertingWebhook(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectAlertingWebhook.coder.json(value)
                case .resourceTaggingTaggedResourceObjectApiGatewayOperation(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectApiGatewayOperation.coder.json(value)
                case .resourceTaggingTaggedResourceObjectAppLibraryApplication(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectAppLibraryApplication.coder.json(value)
                case .resourceTaggingTaggedResourceObjectCloudflaredTunnel(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectCloudflaredTunnel.coder.json(value)
                case .resourceTaggingTaggedResourceObjectCustomCertificate(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectCustomCertificate.coder.json(value)
                case .resourceTaggingTaggedResourceObjectCustomHostname(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectCustomHostname.coder.json(value)
                case .resourceTaggingTaggedResourceObjectCwsDeployment(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectCwsDeployment.coder.json(value)
                case .resourceTaggingTaggedResourceObjectCwsPolicy(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectCwsPolicy.coder.json(value)
                case .resourceTaggingTaggedResourceObjectCwsPolicySet(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectCwsPolicySet.coder.json(value)
                case .resourceTaggingTaggedResourceObjectCwsWorkload(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectCwsWorkload.coder.json(value)
                case .resourceTaggingTaggedResourceObjectD1Database(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectD1Database.coder.json(value)
                case .resourceTaggingTaggedResourceObjectDevice(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectDevice.coder.json(value)
                case .resourceTaggingTaggedResourceObjectDnsRecord(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectDnsRecord.coder.json(value)
                case .resourceTaggingTaggedResourceObjectDurableObjectNamespace(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectDurableObjectNamespace.coder.json(value)
                case .resourceTaggingTaggedResourceObjectGatewayList(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectGatewayList.coder.json(value)
                case .resourceTaggingTaggedResourceObjectGatewayRule(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectGatewayRule.coder.json(value)
                case .resourceTaggingTaggedResourceObjectHealthcheck(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectHealthcheck.coder.json(value)
                case .resourceTaggingTaggedResourceObjectImage(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectImage.coder.json(value)
                case .resourceTaggingTaggedResourceObjectInfrastructureTarget(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectInfrastructureTarget.coder.json(value)
                case .resourceTaggingTaggedResourceObjectKvNamespace(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectKvNamespace.coder.json(value)
                case .resourceTaggingTaggedResourceObjectLoadBalancer(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectLoadBalancer.coder.json(value)
                case .resourceTaggingTaggedResourceObjectLoadBalancerMonitor(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectLoadBalancerMonitor.coder.json(value)
                case .resourceTaggingTaggedResourceObjectLoadBalancerPool(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectLoadBalancerPool.coder.json(value)
                case .resourceTaggingTaggedResourceObjectManagedClientCertificate(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectManagedClientCertificate.coder.json(value)
                case .resourceTaggingTaggedResourceObjectNamespaceWorker(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectNamespaceWorker.coder.json(value)
                case .resourceTaggingTaggedResourceObjectPagesProject(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectPagesProject.coder.json(value)
                case .resourceTaggingTaggedResourceObjectQueue(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectQueue.coder.json(value)
                case .resourceTaggingTaggedResourceObjectR2Bucket(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectR2Bucket.coder.json(value)
                case .resourceTaggingTaggedResourceObjectResourceShare(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectResourceShare.coder.json(value)
                case .resourceTaggingTaggedResourceObjectStreamLiveInput(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectStreamLiveInput.coder.json(value)
                case .resourceTaggingTaggedResourceObjectStreamVideo(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectStreamVideo.coder.json(value)
                case .resourceTaggingTaggedResourceObjectVectorizeIndex(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectVectorizeIndex.coder.json(value)
                case .resourceTaggingTaggedResourceObjectWorker(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectWorker.coder.json(value)
                case .resourceTaggingTaggedResourceObjectWorkerRoute(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectWorkerRoute.coder.json(value)
                case .resourceTaggingTaggedResourceObjectWorkerVersion(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectWorkerVersion.coder.json(value)
                case .resourceTaggingTaggedResourceObjectZone(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectZone.coder.json(value)
                case .resourceTaggingTaggedResourceObjectZoneRuleset(let value): try Cloudflare.ResourceTaggingTaggedResourceObjectZoneRuleset.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamTokenBase: Hashable, Sendable, JSON.Coded {
        public var condition: Cloudflare.IamCondition?
        public var creatorEmailAtCreation: String?
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var issuedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastUsedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var policies: [Cloudflare.IamPolicyWithPermissionGroupsAndResources]?
        public var provisionerId: String?
        public var provisionerType: String?
        public var status: Cloudflare.IamTokenBase.Status?
        public var tokenPrefix: String?
        public var tokenSuffix: String?

        public init(
            condition: Cloudflare.IamCondition? = nil,
            creatorEmailAtCreation: String? = nil,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            issuedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUsedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            policies: [Cloudflare.IamPolicyWithPermissionGroupsAndResources]? = nil,
            provisionerId: String? = nil,
            provisionerType: String? = nil,
            status: Cloudflare.IamTokenBase.Status? = nil,
            tokenPrefix: String? = nil,
            tokenSuffix: String? = nil
        ) {
            self.condition = condition
            self.creatorEmailAtCreation = creatorEmailAtCreation
            self.expiresOn = expiresOn
            self.id = id
            self.issuedOn = issuedOn
            self.lastUsedOn = lastUsedOn
            self.modifiedOn = modifiedOn
            self.name = name
            self.notBefore = notBefore
            self.policies = policies
            self.provisionerId = provisionerId
            self.provisionerType = provisionerType
            self.status = status
            self.tokenPrefix = tokenPrefix
            self.tokenSuffix = tokenSuffix
        }
    }
}

extension Cloudflare.IamTokenBase.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "disabled": .disabled
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .disabled: "disabled"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamTokenBase {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case disabled
        case expired
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamTokenWithValue: Hashable, Sendable, JSON.Coded {
        public var condition: Cloudflare.IamCondition?
        public var creatorEmailAtCreation: String?
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var issuedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastUsedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var policies: [Cloudflare.IamPolicyWithPermissionGroupsAndResources]?
        public var provisionerId: String?
        public var provisionerType: String?
        public var status: Cloudflare.IamTokenWithValue.Status?
        public var tokenPrefix: String?
        public var tokenSuffix: String?
        public var value: String?

        public init(
            condition: Cloudflare.IamCondition? = nil,
            creatorEmailAtCreation: String? = nil,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            issuedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUsedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            policies: [Cloudflare.IamPolicyWithPermissionGroupsAndResources]? = nil,
            provisionerId: String? = nil,
            provisionerType: String? = nil,
            status: Cloudflare.IamTokenWithValue.Status? = nil,
            tokenPrefix: String? = nil,
            tokenSuffix: String? = nil,
            value: String? = nil
        ) {
            self.condition = condition
            self.creatorEmailAtCreation = creatorEmailAtCreation
            self.expiresOn = expiresOn
            self.id = id
            self.issuedOn = issuedOn
            self.lastUsedOn = lastUsedOn
            self.modifiedOn = modifiedOn
            self.name = name
            self.notBefore = notBefore
            self.policies = policies
            self.provisionerId = provisionerId
            self.provisionerType = provisionerType
            self.status = status
            self.tokenPrefix = tokenPrefix
            self.tokenSuffix = tokenSuffix
            self.value = value
        }
    }
}

extension Cloudflare.IamTokenWithValue.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "disabled": .disabled
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .disabled: "disabled"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamTokenWithValue {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case disabled
        case expired
        case other(String)
    }
}

extension Cloudflare.IamTokenWithValue: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "condition": condition as Any,
                "creatorEmailAtCreation": creatorEmailAtCreation as Any,
                "expiresOn": expiresOn as Any,
                "id": id as Any,
                "issuedOn": issuedOn as Any,
                "lastUsedOn": lastUsedOn as Any,
                "modifiedOn": modifiedOn as Any,
                "name": name as Any,
                "notBefore": notBefore as Any,
                "policies": policies as Any,
                "provisionerId": provisionerId as Any,
                "provisionerType": provisionerType as Any,
                "status": status as Any,
                "tokenPrefix": tokenPrefix as Any,
                "tokenSuffix": tokenSuffix as Any,
                "value": value.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamMembership: Hashable, Sendable, JSON.Coded {
        public var account: Cloudflare.IamSchemasAccount?
        public var apiAccessEnabled: Bool?
        public var id: String?
        public var permissions: Cloudflare.IamPermissions?
        public var roles: [String]?
        public var status: Cloudflare.IamMembership.Status?

        public init(
            account: Cloudflare.IamSchemasAccount? = nil,
            apiAccessEnabled: Bool? = nil,
            id: String? = nil,
            permissions: Cloudflare.IamPermissions? = nil,
            roles: [String]? = nil,
            status: Cloudflare.IamMembership.Status? = nil
        ) {
            self.account = account
            self.apiAccessEnabled = apiAccessEnabled
            self.id = id
            self.permissions = permissions
            self.roles = roles
            self.status = status
        }
    }
}

extension Cloudflare.IamMembership.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accepted": .accepted
            case "pending": .pending
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "accepted"
        case .pending: "pending"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamMembership {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case pending
        case rejected
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationPoliciesPolicyDetail: Hashable, Sendable, JSON.Coded {
        public var calculatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var canEnable: Bool
        public var effectivePolicy: Cloudflare.OrganizationPoliciesEffectivePolicy
        public var id: Cloudflare.OrganizationPoliciesPolicyDetail.Id
        public var revision: Int64
        public var blockedReason: Cloudflare.OrganizationPoliciesPolicyDetail.BlockedReason?
        public var coverage: Cloudflare.OrganizationPoliciesPolicyCoverage?
        public var lastCompletedScopeSync: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var localPolicy: Cloudflare.OrganizationPoliciesLocalPolicy?
        public var progressStatus: Cloudflare.OrganizationPoliciesPolicyDetail.ProgressStatus?

        public init(
            calculatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            canEnable: Bool,
            effectivePolicy: Cloudflare.OrganizationPoliciesEffectivePolicy,
            id: Cloudflare.OrganizationPoliciesPolicyDetail.Id,
            revision: Int64,
            blockedReason: Cloudflare.OrganizationPoliciesPolicyDetail.BlockedReason? = nil,
            coverage: Cloudflare.OrganizationPoliciesPolicyCoverage? = nil,
            lastCompletedScopeSync: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            localPolicy: Cloudflare.OrganizationPoliciesLocalPolicy? = nil,
            progressStatus: Cloudflare.OrganizationPoliciesPolicyDetail.ProgressStatus? = nil
        ) {
            self.calculatedAt = calculatedAt
            self.canEnable = canEnable
            self.effectivePolicy = effectivePolicy
            self.id = id
            self.revision = revision
            self.blockedReason = blockedReason
            self.coverage = coverage
            self.lastCompletedScopeSync = lastCompletedScopeSync
            self.localPolicy = localPolicy
            self.progressStatus = progressStatus
        }
    }
}

extension Cloudflare.OrganizationPoliciesPolicyDetail.BlockedReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unavailable": .unavailable
            case "overlapping_policy": .overlappingPolicy
            case "organization_path_changed": .organizationPathChanged
            case "cleanup_pending": .cleanupPending
            case "permission_denied": .permissionDenied
            case "root_organization_required": .rootOrganizationRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unavailable: "unavailable"
        case .overlappingPolicy: "overlapping_policy"
        case .organizationPathChanged: "organization_path_changed"
        case .cleanupPending: "cleanup_pending"
        case .permissionDenied: "permission_denied"
        case .rootOrganizationRequired: "root_organization_required"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OrganizationPoliciesPolicyDetail.Id {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default-deny": .defaultDeny
            case "enforce-twofactor": .enforceTwofactor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .defaultDeny: "default-deny"
        case .enforceTwofactor: "enforce-twofactor"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OrganizationPoliciesPolicyDetail.ProgressStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "unknown": .unknown
            case "applying": .applying
            case "removing": .removing
            case "up_to_date": .upToDate
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .unknown: "unknown"
        case .applying: "applying"
        case .removing: "removing"
        case .upToDate: "up_to_date"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OrganizationPoliciesPolicyDetail {
    public enum BlockedReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unavailable
        case overlappingPolicy
        case organizationPathChanged
        case cleanupPending
        case permissionDenied
        case rootOrganizationRequired
        case other(String)
    }
}

extension Cloudflare.OrganizationPoliciesPolicyDetail {
    public enum Id: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case defaultDeny
        case enforceTwofactor
        case other(String)
    }
}

extension Cloudflare.OrganizationPoliciesPolicyDetail {
    public enum ProgressStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case unknown
        case applying
        case removing
        case upToDate
        case off
        case other(String)
    }
}
