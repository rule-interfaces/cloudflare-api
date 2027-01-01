#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries.Get.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries.Get.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries.Get.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Servers.EffectiveRedirectUri.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Servers.EffectiveRedirectUri.Get.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.List.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Create.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Get.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Replace.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Delete.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.List.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Create.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Get.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Replace.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Delete.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Sync.route", expected: 4) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Sync.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.Apps.Ca.List.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Apps.Ca.List.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Apps.Ca.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Apps.Ca.Get.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Apps.Ca.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Apps.Ca.Create.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Apps.Ca.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Apps.Ca.Delete.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Apps.Policies.MakeReusable.Replace.route", expected: 5) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.Apps.Policies.MakeReusable.Replace.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.Apps.Policies.List.route", expected: 4) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Apps.Policies.List.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Apps.Policies.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Apps.Policies.Create.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Apps.Policies.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Apps.Policies.Get.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Apps.Policies.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Apps.Policies.Replace.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Apps.Policies.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Apps.Policies.Delete.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Apps.Settings.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Apps.Settings.Replace.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Apps.Settings.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Apps.Settings.Update.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Apps.UserPolicyChecks.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.Apps.UserPolicyChecks.Get.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.Apps.List.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Apps.List.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Apps.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Apps.Create.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Apps.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Apps.Get.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Apps.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Apps.Replace.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Apps.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Apps.Delete.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Apps.RevokeTokens.route", expected: 4) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Apps.RevokeTokens.route) }
            Self.record("CloudflareContracts1.Accounts.Access.AuthenticatorDeviceAaguids.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.AuthenticatorDeviceAaguids.List.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.Bookmarks.List.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Bookmarks.List.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Bookmarks.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Bookmarks.Get.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Bookmarks.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Bookmarks.Update.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Bookmarks.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Bookmarks.Replace.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Bookmarks.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Bookmarks.Delete.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Certificates.Settings.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.Certificates.Settings.List.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.Certificates.Settings.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.Certificates.Settings.Replace.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.Certificates.List.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Certificates.List.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Certificates.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Certificates.Create.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Certificates.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Certificates.Get.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Certificates.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Certificates.Replace.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Certificates.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Certificates.Delete.route) }
            Self.record("CloudflareContracts1.Accounts.Access.CustomPages.Validate.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.CustomPages.Validate.Create.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.CustomPages.List.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.CustomPages.List.route) }
            Self.record("CloudflareContracts1.Accounts.Access.CustomPages.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.CustomPages.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts1.Accounts.Access.CustomPages.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.CustomPages.Get.route) }
            Self.record("CloudflareContracts1.Accounts.Access.CustomPages.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.CustomPages.Replace.route) }
            Self.record("CloudflareContracts1.Accounts.Access.CustomPages.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.CustomPages.Delete.route) }
            Self.record("CloudflareContracts1.Accounts.Access.GatewayCa.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.GatewayCa.Get.route) }
            Self.record("CloudflareContracts1.Accounts.Access.GatewayCa.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.GatewayCa.Create.route) }
            Self.record("CloudflareContracts1.Accounts.Access.GatewayCa.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.GatewayCa.Delete.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Groups.List.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Groups.List.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Groups.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Groups.Create.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Groups.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Groups.Get.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Groups.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Groups.Replace.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Groups.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Groups.Delete.route) }
            Self.record("CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Groups.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Groups.List.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Groups.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Groups.Get.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Groups.Delete.route", expected: 5) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Groups.Delete.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Users.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Users.List.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Users.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Users.Get.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Users.Delete.route", expected: 5) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Users.Delete.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.IdentityProviders.List.route", expected: 4) { Benchmark.consume(CloudflareContracts1.Accounts.Access.IdentityProviders.List.route) }
            Self.record("CloudflareContracts1.Accounts.Access.IdentityProviders.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts1.Accounts.Access.IdentityProviders.Create.route) }
            Self.record("CloudflareContracts1.Accounts.Access.IdentityProviders.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts1.Accounts.Access.IdentityProviders.Get.route) }
            Self.record("CloudflareContracts1.Accounts.Access.IdentityProviders.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.IdentityProviders.Replace.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.IdentityProviders.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts1.Accounts.Access.IdentityProviders.Delete.route) }
            Self.record("CloudflareContracts1.Accounts.Access.IdentityProviders.SamlCertificate.route", expected: 5) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.IdentityProviders.SamlCertificate.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.IdpFederationGrants.List.route", expected: 4) { Benchmark.consume(CloudflareContracts1.Accounts.Access.IdpFederationGrants.List.route) }
            Self.record("CloudflareContracts1.Accounts.Access.IdpFederationGrants.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.IdpFederationGrants.Create.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.IdpFederationGrants.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts1.Accounts.Access.IdpFederationGrants.Get.route) }
            Self.record("CloudflareContracts1.Accounts.Access.IdpFederationGrants.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.IdpFederationGrants.Delete.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.Keys.Rotate.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Keys.Rotate.Create.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Keys.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Keys.Get.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Keys.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Keys.Replace.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Logs.AccessRequests.List.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Logs.AccessRequests.List.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.List.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.List.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Logs.JitRequests.List.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Logs.JitRequests.List.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Logs.JitRequests.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Logs.JitRequests.Get.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.List.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.List.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Organizations.Doh.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Organizations.Doh.Get.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Organizations.Doh.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.Organizations.Doh.Replace.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.Organizations.RevokeUser.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.Organizations.RevokeUser.Create.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.Organizations.TrustSettings.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.Organizations.TrustSettings.Get.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.Organizations.TrustSettings.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.Organizations.TrustSettings.Replace.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.Organizations.TrustSettings.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.Organizations.TrustSettings.Update.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.Organizations.TrustSettings.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts1.Accounts.Access.Organizations.TrustSettings.Delete.route)
            }
            Self.record("CloudflareContracts1.Accounts.Access.Organizations.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Organizations.Get.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Organizations.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Organizations.Create.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Organizations.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Organizations.Replace.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Organizations.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Organizations.Update.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Policies.Usage.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Policies.Usage.Get.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Policies.List.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Policies.List.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Policies.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Policies.Create.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Policies.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Policies.Get.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("CloudflareContracts1.Accounts.Access.Policies.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Policies.Replace.route) }
            Self.record("CloudflareContracts1.Accounts.Access.Policies.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.Policies.Delete.route) }
            Self.record("CloudflareContracts1.Accounts.Access.PolicyTests.Users.List.route", expected: 4) { Benchmark.consume(CloudflareContracts1.Accounts.Access.PolicyTests.Users.List.route) }
            Self.record("CloudflareContracts1.Accounts.Access.PolicyTests.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.PolicyTests.Create.route) }
            Self.record("CloudflareContracts1.Accounts.Access.PolicyTests.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts1.Accounts.Access.PolicyTests.Get.route) }
        }
    }
#endif
