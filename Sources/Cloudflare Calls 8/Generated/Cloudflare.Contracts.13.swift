public import Cloudflare_Calls_1
public import Cloudflare_Contracts_36
public import Cloudflare_Contracts_37
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_5
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import Coder
public import Email
public import IETF_RFC_3986

extension Cloudflare.Path.Zone {
    public struct ClientCertificates: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var clientCertificates: Cloudflare.Path.Zone.ClientCertificates { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ClientCertificates {
    public func list(
        status: CloudflareContracts36.Zones.ClientCertificates.Request.ListQuery.Status? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseCollection {
        try await self.contract.zones.clientCertificates.list(
            zoneId: self.zoneId,
            CloudflareContracts36.Zones.ClientCertificates.Request.ListQuery(status: status, page: page, perPage: perPage, limit: limit, offset: offset)
        )
    }

    public func create(csr: String, validityDays: Int64) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseSingle {
        try await self.contract.zones.clientCertificates.create(zoneId: self.zoneId, CloudflareContracts36.Zones.ClientCertificates.Request.Create(csr: csr, validityDays: validityDays))
    }
}

extension Cloudflare.Path.Zone {
    public struct CloudConnector: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var cloudConnector: Cloudflare.Path.Zone.CloudConnector { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.CloudConnector {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.CloudConnector {
    public var rules: Cloudflare.Path.Zone.CloudConnector.Rules { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.CloudConnector.Rules {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts37.Zones.CloudConnector.Rules.Reply.List { try await self.contract.zones.cloudConnector.rules.list(zoneId: self.zoneId) }

    public func replace(_ request: [Cloudflare.CloudConnectorRule]) async throws(Cloudflare.Failure) -> CloudflareContracts37.Zones.CloudConnector.Rules.Reply.Replace {
        try await self.contract.zones.cloudConnector.rules.replace(zoneId: self.zoneId, request)
    }
}

extension Cloudflare.Path.Zone {
    public struct ContentUploadScan: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var contentUploadScan: Cloudflare.Path.Zone.ContentUploadScan { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ContentUploadScan {
    public struct Disable: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.ContentUploadScan {
    public var disable: Cloudflare.Path.Zone.ContentUploadScan.Disable { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ContentUploadScan.Disable {
    public func create() async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseToggle { try await self.contract.zones.contentUploadScan.disable.create(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.ContentUploadScan {
    public struct Enable: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.ContentUploadScan {
    public var enable: Cloudflare.Path.Zone.ContentUploadScan.Enable { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ContentUploadScan.Enable {
    public func create() async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseToggle { try await self.contract.zones.contentUploadScan.enable.create(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.ContentUploadScan {
    public struct Payloads: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.ContentUploadScan {
    public var payloads: Cloudflare.Path.Zone.ContentUploadScan.Payloads { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ContentUploadScan.Payloads {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseCustomScanCollection { try await self.contract.zones.contentUploadScan.payloads.list(zoneId: self.zoneId) }

    public func create(_ request: [CloudflareContracts37.Zones.ContentUploadScan.Payloads.Request.CreateBody]) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseCustomScanCollection {
        try await self.contract.zones.contentUploadScan.payloads.create(zoneId: self.zoneId, request)
    }
}

extension Cloudflare.Path.Zone.ContentUploadScan {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.ContentUploadScan {
    public var settings: Cloudflare.Path.Zone.ContentUploadScan.Settings { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ContentUploadScan.Settings {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseStatus2 { try await self.contract.zones.contentUploadScan.settings.get(zoneId: self.zoneId) }

    public func replace(value: CloudflareContracts37.Zones.ContentUploadScan.Settings.Request.Replace.Value) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseStatus2 {
        try await self.contract.zones.contentUploadScan.settings.replace(zoneId: self.zoneId, CloudflareContracts37.Zones.ContentUploadScan.Settings.Request.Replace(value: value))
    }
}

extension Cloudflare.Path.Zone.ContentUploadScan {
    public struct Expression: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let expressionId: String
    }
}

extension Cloudflare.Path.Zone.ContentUploadScan {
    public func expression(_ expressionId: String) -> Cloudflare.Path.Zone.ContentUploadScan.Expression { .init(contract: contract, zoneId: zoneId, expressionId: expressionId) }
}

extension Cloudflare.Path.Zone.ContentUploadScan.Expression {
    public func update(payload: String) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseCustomScanCollection {
        try await self.contract.zones.contentUploadScan.payloads.update(
            zoneId: self.zoneId,
            expressionId: self.expressionId,
            CloudflareContracts37.Zones.ContentUploadScan.Payloads.Request.Update(payload: payload)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseCustomScanCollection {
        try await self.contract.zones.contentUploadScan.payloads.delete(zoneId: self.zoneId, expressionId: self.expressionId)
    }
}

extension Cloudflare.Path.Zone {
    public struct Ct: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var ct: Cloudflare.Path.Zone.Ct { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Ct {
    public struct Alerting: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Ct {
    public var alerting: Cloudflare.Path.Zone.Ct.Alerting { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Ct.Alerting {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCtAlertingSubscriptionResponseSingle {
        try await self.contract.zones.ct.alerting.get(zoneId: self.zoneId)
    }

    public func update(
        enabled: Bool,
        emails: [Coder::Coder.Text<Email::Email.Address>]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCtAlertingSubscriptionResponseSingle {
        try await self.contract.zones.ct.alerting.update(zoneId: self.zoneId, CloudflareContracts37.Zones.Ct.Alerting.Request.Update(enabled: enabled, emails: emails))
    }
}

extension Cloudflare.Path.Zone {
    public struct CustomCertificates: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var customCertificates: Cloudflare.Path.Zone.CustomCertificates { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.CustomCertificates {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        match: CloudflareContracts37.Zones.CustomCertificates.Request.ListQuery.Match? = nil,
        status: CloudflareContracts37.Zones.CustomCertificates.Request.ListQuery.Status? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection {
        try await self.contract.zones.customCertificates.list(
            zoneId: self.zoneId,
            CloudflareContracts37.Zones.CustomCertificates.Request.ListQuery(page: page, perPage: perPage, match: match, status: status)
        )
    }

    public func create(
        certificate: String,
        bundleMethod: CloudflareContracts37.Zones.CustomCertificates.Request.Create.BundleMethod? = nil,
        customCsrId: String? = nil,
        deploy: CloudflareContracts37.Zones.CustomCertificates.Request.Create.Deploy? = nil,
        geoRestrictions: Cloudflare.TlsCertificatesAndHostnamesGeoRestrictions? = nil,
        policy: String? = nil,
        privateKey: String? = nil,
        type: CloudflareContracts37.Zones.CustomCertificates.Request.Create.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle {
        try await self.contract.zones.customCertificates.create(
            zoneId: self.zoneId,
            CloudflareContracts37.Zones.CustomCertificates.Request.Create(
                certificate: certificate,
                bundleMethod: bundleMethod,
                customCsrId: customCsrId,
                deploy: deploy,
                geoRestrictions: geoRestrictions,
                policy: policy,
                privateKey: privateKey,
                type: type
            )
        )
    }
}

extension Cloudflare.Path.Zone.CustomCertificates {
    public struct Prioritize: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.CustomCertificates {
    public var prioritize: Cloudflare.Path.Zone.CustomCertificates.Prioritize { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.CustomCertificates.Prioritize {
    public func replace(
        certificates: [CloudflareContracts37.Zones.CustomCertificates.Prioritize.Request.Replace.Certificates]
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection {
        try await self.contract.zones.customCertificates.prioritize.replace(zoneId: self.zoneId, CloudflareContracts37.Zones.CustomCertificates.Prioritize.Request.Replace(certificates: certificates))
    }
}

extension Cloudflare.Path.Zone {
    public struct CustomCsrs: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var customCsrs: Cloudflare.Path.Zone.CustomCsrs { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.CustomCsrs {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseCollection {
        try await self.contract.zones.customCsrs.list(zoneId: self.zoneId, CloudflareContracts37.Zones.CustomCsrs.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(
        commonName: String,
        country: String,
        locality: String,
        organization: String,
        sans: [String],
        state: String,
        keyType: CloudflareContracts37.Zones.CustomCsrs.Request.Create.KeyType? = nil,
        organizationalUnit: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle {
        try await self.contract.zones.customCsrs.create(
            zoneId: self.zoneId,
            CloudflareContracts37.Zones.CustomCsrs.Request.Create(
                commonName: commonName,
                country: country,
                locality: locality,
                organization: organization,
                sans: sans,
                state: state,
                keyType: keyType,
                organizationalUnit: organizationalUnit
            )
        )
    }
}

extension Cloudflare.Path.Zone {
    public struct CustomHostnames: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var customHostnames: Cloudflare.Path.Zone.CustomHostnames { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.CustomHostnames {
    public func list(
        hostname: String? = nil,
        hostnameExact: String? = nil,
        hostnameStartsWith: String? = nil,
        hostnameContain: String? = nil,
        id: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery.Direction? = nil,
        sslStatus: CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery.SslStatus? = nil,
        hostnameStatus: CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery.HostnameStatus? = nil,
        certificateAuthority: CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery.CertificateAuthority? = nil,
        wildcard: Bool? = nil,
        customOriginServer: String? = nil,
        ssl: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseCollection {
        try await self.contract.zones.customHostnames.list(
            zoneId: self.zoneId,
            CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery(
                hostname: hostname,
                hostnameExact: hostnameExact,
                hostnameStartsWith: hostnameStartsWith,
                hostnameContain: hostnameContain,
                id: id,
                page: page,
                perPage: perPage,
                order: order,
                direction: direction,
                sslStatus: sslStatus,
                hostnameStatus: hostnameStatus,
                certificateAuthority: certificateAuthority,
                wildcard: wildcard,
                customOriginServer: customOriginServer,
                ssl: ssl
            )
        )
    }

    public func create(
        hostname: String,
        customMetadata: [String: String]? = nil,
        customOriginServer: String? = nil,
        customOriginSni: String? = nil,
        ssl: CloudflareContracts37.Zones.CustomHostnames.Request.Create.Ssl? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle {
        try await self.contract.zones.customHostnames.create(
            zoneId: self.zoneId,
            CloudflareContracts37.Zones.CustomHostnames.Request.Create(
                hostname: hostname,
                customMetadata: customMetadata,
                customOriginServer: customOriginServer,
                customOriginSni: customOriginSni,
                ssl: ssl
            )
        )
    }
}

extension Cloudflare.Path.Zone.CustomHostnames {
    public struct FallbackOrigin: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.CustomHostnames {
    public var fallbackOrigin: Cloudflare.Path.Zone.CustomHostnames.FallbackOrigin { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.CustomHostnames.FallbackOrigin {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesFallbackOriginResponse {
        try await self.contract.zones.customHostnames.fallbackOrigin.get(zoneId: self.zoneId)
    }

    public func replace(origin: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesFallbackOriginResponse {
        try await self.contract.zones.customHostnames.fallbackOrigin.replace(zoneId: self.zoneId, CloudflareContracts37.Zones.CustomHostnames.FallbackOrigin.Request.Replace(origin: origin))
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesFallbackOriginResponse {
        try await self.contract.zones.customHostnames.fallbackOrigin.delete(zoneId: self.zoneId)
    }
}

extension Cloudflare.Path.Zone.CustomHostnames {
    public struct Quota: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.CustomHostnames {
    public var quota: Cloudflare.Path.Zone.CustomHostnames.Quota { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.CustomHostnames.Quota {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomHostnameQuotaResponse {
        try await self.contract.zones.customHostnames.quota.get(zoneId: self.zoneId)
    }
}

extension Cloudflare.Path.Zone {
    public struct CustomNs: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var customNs: Cloudflare.Path.Zone.CustomNs { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.CustomNs {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.DnsCustomNameserversGetResponse { try await self.contract.zones.customNs.get(zoneId: self.zoneId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(enabled: Bool? = nil, nsSet: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.DnsCustomNameserversEmptyResponse2 {
        try await self.contract.zones.customNs.replace(zoneId: self.zoneId, CloudflareContracts37.Zones.CustomNs.Request.Replace(enabled: enabled, nsSet: nsSet))
    }
}

extension Cloudflare.Path.Zone {
    public struct CustomPages: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var customPages: Cloudflare.Path.Zone.CustomPages { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.CustomPages {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomPageResultList { try await self.contract.zones.customPages.list(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.CustomPages {
    public struct Assets: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.CustomPages {
    public var assets: Cloudflare.Path.Zone.CustomPages.Assets { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.CustomPages.Assets {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResultList {
        try await self.contract.zones.customPages.assets.list(zoneId: self.zoneId, CloudflareContracts37.Zones.CustomPages.Assets.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(description: String, name: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResult {
        try await self.contract.zones.customPages.assets.create(zoneId: self.zoneId, CloudflareContracts37.Zones.CustomPages.Assets.Request.Create(description: description, name: name, url: url))
    }
}

extension Cloudflare.Path.Zone.CustomPages {
    public struct PreviewTokens: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.CustomPages {
    public var previewTokens: Cloudflare.Path.Zone.CustomPages.PreviewTokens { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.CustomPages.PreviewTokens {
    public func create(act: String, target: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesPreviewTokenResult {
        try await self.contract.zones.customPages.previewTokens.create(zoneId: self.zoneId, CloudflareContracts37.Zones.CustomPages.PreviewTokens.Request.Create(act: act, target: target, url: url))
    }
}

extension Cloudflare.Path.Zone.CustomPages {
    public struct Asset: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let assetName: String
    }
}

extension Cloudflare.Path.Zone.CustomPages {
    public func asset(_ assetName: String) -> Cloudflare.Path.Zone.CustomPages.Asset { .init(contract: contract, zoneId: zoneId, assetName: assetName) }
}

extension Cloudflare.Path.Zone.CustomPages.Asset {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResult {
        try await self.contract.zones.customPages.assets.get(zoneId: self.zoneId, assetName: self.assetName)
    }

    public func replace(description: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResult {
        try await self.contract.zones.customPages.assets.replace(
            zoneId: self.zoneId,
            assetName: self.assetName,
            CloudflareContracts37.Zones.CustomPages.Assets.Request.Replace(description: description, url: url)
        )
    }

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.zones.customPages.assets.delete(zoneId: self.zoneId, assetName: self.assetName) }
}

extension Cloudflare.Path.Zone {
    public struct DcvDelegation: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var dcvDelegation: Cloudflare.Path.Zone.DcvDelegation { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.DcvDelegation {
    public struct Uuid: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.DcvDelegation {
    public var uuid: Cloudflare.Path.Zone.DcvDelegation.Uuid { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.DcvDelegation.Uuid {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesDcvDelegationResponse { try await self.contract.zones.dcvDelegation.uuid.get(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone {
    public struct Devices: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var devices: Cloudflare.Path.Zone.Devices { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Devices {
    public struct Policy: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Devices {
    public var policy: Cloudflare.Path.Zone.Devices.Policy { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Devices.Policy {
    public struct Certificates: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Devices.Policy {
    public var certificates: Cloudflare.Path.Zone.Devices.Policy.Certificates { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Devices.Policy.Certificates {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesDevicesPolicyCertificatesSingle { try await self.contract.zones.devices.policy.certificates.get(zoneId: self.zoneId) }

    public func update(enabled: Bool) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesDevicesPolicyCertificatesSingle {
        try await self.contract.zones.devices.policy.certificates.update(zoneId: self.zoneId, CloudflareContracts37.Zones.Devices.Policy.Certificates.Request.Update(enabled: enabled))
    }
}

extension Cloudflare.Path.Zone {
    public struct DnsAnalytics: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var dnsAnalytics: Cloudflare.Path.Zone.DnsAnalytics { .init(contract: contract, zoneId: zoneId) }
}
