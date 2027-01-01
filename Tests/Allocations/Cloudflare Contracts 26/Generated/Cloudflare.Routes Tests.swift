#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_26
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts26.Accounts.RegistrarSandbox.DomainCheck.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.RegistrarSandbox.DomainCheck.Create.route)
            }
            Self.record("CloudflareContracts26.Accounts.RegistrarSandbox.DomainSearch.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.RegistrarSandbox.DomainSearch.Get.route)
            }
            Self.record("CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.List.route)
            }
            Self.record("CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Get.route)
            }
            Self.record("CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.UpdateCancel.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.UpdateCancel.Create.route)
            }
            Self.record("CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.UpdateStatus.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.UpdateStatus.Get.route)
            }
            Self.record("CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Get.route)
            }
            Self.record("CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Update.route", expected: 5) {
                Benchmark.consume(CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Update.route)
            }
            Self.record("CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.RegistrationStatus.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.RegistrationStatus.Get.route)
            }
            Self.record("CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.UpdateStatus.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.UpdateStatus.Get.route)
            }
            Self.record("CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.List.route)
            }
            Self.record("CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Create.route)
            }
            Self.record("CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Get.route)
            }
            Self.record("CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Update.route)
            }
            Self.record("CloudflareContracts26.Accounts.Registrar.DomainCheck.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Registrar.DomainCheck.Create.route) }
            Self.record("CloudflareContracts26.Accounts.Registrar.DomainSearch.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Registrar.DomainSearch.Get.route) }
            Self.record("CloudflareContracts26.Accounts.Registrar.DomainTransferCheck.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.Registrar.DomainTransferCheck.Create.route)
            }
            Self.record("CloudflareContracts26.Accounts.Registrar.Extensions.List.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Registrar.Extensions.List.route) }
            Self.record("CloudflareContracts26.Accounts.Registrar.Extensions.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Registrar.Extensions.Get.route) }
            Self.record("CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.UpdateCancel.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.UpdateCancel.Create.route)
            }
            Self.record("CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.UpdateStatus.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.UpdateStatus.Get.route)
            }
            Self.record("CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Get.route)
            }
            Self.record("CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Update.route)
            }
            Self.record("CloudflareContracts26.Accounts.Registrar.Registrations.RegistrationStatus.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.Registrar.Registrations.RegistrationStatus.Get.route)
            }
            Self.record("CloudflareContracts26.Accounts.Registrar.Registrations.TransferInStatus.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.Registrar.Registrations.TransferInStatus.Get.route)
            }
            Self.record("CloudflareContracts26.Accounts.Registrar.Registrations.UpdateStatus.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.Registrar.Registrations.UpdateStatus.Get.route)
            }
            Self.record("CloudflareContracts26.Accounts.Registrar.Registrations.List.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Registrar.Registrations.List.route) }
            Self.record("CloudflareContracts26.Accounts.Registrar.Registrations.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Registrar.Registrations.Create.route) }
            Self.record("CloudflareContracts26.Accounts.Registrar.Registrations.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Registrar.Registrations.Get.route) }
            Self.record("CloudflareContracts26.Accounts.Registrar.Registrations.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Registrar.Registrations.Update.route) }
            Self.record("CloudflareContracts26.Accounts.Registrar.Registrations.TransferIn.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.Registrar.Registrations.TransferIn.route)
            }
            Self.record("CloudflareContracts26.Accounts.Reporting.Industry.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Reporting.Industry.Get.route) }
            Self.record("CloudflareContracts26.Accounts.Reporting.Industry.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Reporting.Industry.Update.route) }
            Self.record("CloudflareContracts26.Accounts.Reporting.Policies.List.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Reporting.Policies.List.route) }
            Self.record("CloudflareContracts26.Accounts.Reporting.Policies.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Reporting.Policies.Get.route) }
            Self.record("CloudflareContracts26.Accounts.Reporting.Reports.List.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Reporting.Reports.List.route) }
            Self.record("CloudflareContracts26.Accounts.Reporting.Reports.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Reporting.Reports.Get.route) }
            Self.record("CloudflareContracts26.Accounts.RequestTracer.Trace.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.RequestTracer.Trace.Create.route) }
            Self.record("CloudflareContracts26.Accounts.ResourceLibrary.Applications.Lookup.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.ResourceLibrary.Applications.Lookup.Create.route)
            }
            Self.record("CloudflareContracts26.Accounts.ResourceLibrary.Applications.References.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts26.Accounts.ResourceLibrary.Applications.References.List.route)
            }
            Self.record("CloudflareContracts26.Accounts.ResourceLibrary.Applications.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.ResourceLibrary.Applications.List.route)
            }
            Self.record("CloudflareContracts26.Accounts.ResourceLibrary.Applications.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.ResourceLibrary.Applications.Create.route)
            }
            Self.record("CloudflareContracts26.Accounts.ResourceLibrary.Applications.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.ResourceLibrary.Applications.Get.route)
            }
            Self.record("CloudflareContracts26.Accounts.ResourceLibrary.Applications.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.ResourceLibrary.Applications.Update.route)
            }
            Self.record("CloudflareContracts26.Accounts.ResourceLibrary.Applications.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.ResourceLibrary.Applications.Delete.route)
            }
            Self.record("CloudflareContracts26.Accounts.ResourceLibrary.Categories.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.ResourceLibrary.Categories.List.route)
            }
            Self.record("CloudflareContracts26.Accounts.ResourceLibrary.Categories.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts26.Accounts.ResourceLibrary.Categories.Get.route) }
            Self.record("CloudflareContracts26.Accounts.Roles.List.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Roles.List.route) }
            Self.record("CloudflareContracts26.Accounts.Roles.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Roles.Get.route) }
            Self.record("CloudflareContracts26.Accounts.Rules.Lists.BulkOperations.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Rules.Lists.BulkOperations.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts26.Accounts.Rules.Lists.Items.List.route", expected: 5) { Benchmark.consume(CloudflareContracts26.Accounts.Rules.Lists.Items.List.route) }
            Self.record("CloudflareContracts26.Accounts.Rules.Lists.Items.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts26.Accounts.Rules.Lists.Items.Create.route) }
            Self.record("CloudflareContracts26.Accounts.Rules.Lists.Items.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts26.Accounts.Rules.Lists.Items.Replace.route) }
            Self.record("CloudflareContracts26.Accounts.Rules.Lists.Items.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts26.Accounts.Rules.Lists.Items.Delete.route) }
            Self.record("CloudflareContracts26.Accounts.Rules.Lists.Items.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts26.Accounts.Rules.Lists.Items.Get.route) }
            Self.record("CloudflareContracts26.Accounts.Rules.Lists.List.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Rules.Lists.List.route) }
            Self.record("CloudflareContracts26.Accounts.Rules.Lists.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Rules.Lists.Create.route) }
            Self.record("CloudflareContracts26.Accounts.Rules.Lists.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Rules.Lists.Get.route) }
            Self.record("CloudflareContracts26.Accounts.Rules.Lists.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Rules.Lists.Replace.route) }
            Self.record("CloudflareContracts26.Accounts.Rules.Lists.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Rules.Lists.Delete.route) }
            Self.record("CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.List.route)
            }
            Self.record("CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Get.route)
            }
            Self.record("CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Get.route) }
            Self.record("CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Replace.route)
            }
            Self.record("CloudflareContracts26.Accounts.Rulesets.Rules.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts26.Accounts.Rulesets.Rules.Create.route) }
            Self.record("CloudflareContracts26.Accounts.Rulesets.Rules.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts26.Accounts.Rulesets.Rules.Update.route) }
            Self.record("CloudflareContracts26.Accounts.Rulesets.Rules.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts26.Accounts.Rulesets.Rules.Delete.route) }
            Self.record("CloudflareContracts26.Accounts.Rulesets.Versions.ByTag.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts26.Accounts.Rulesets.Versions.ByTag.Get.route) }
            Self.record("CloudflareContracts26.Accounts.Rulesets.Versions.List.route", expected: 4) { Benchmark.consume(CloudflareContracts26.Accounts.Rulesets.Versions.List.route) }
            Self.record("CloudflareContracts26.Accounts.Rulesets.Versions.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts26.Accounts.Rulesets.Versions.Get.route) }
            Self.record("CloudflareContracts26.Accounts.Rulesets.Versions.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts26.Accounts.Rulesets.Versions.Delete.route) }
            Self.record("CloudflareContracts26.Accounts.Rulesets.List.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Rulesets.List.route) }
            Self.record("CloudflareContracts26.Accounts.Rulesets.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Rulesets.Create.route) }
            Self.record("CloudflareContracts26.Accounts.Rulesets.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Rulesets.Get.route) }
            Self.record("CloudflareContracts26.Accounts.Rulesets.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Rulesets.Replace.route) }
            Self.record("CloudflareContracts26.Accounts.Rulesets.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts26.Accounts.Rulesets.Delete.route) }
        }
    }
#endif
