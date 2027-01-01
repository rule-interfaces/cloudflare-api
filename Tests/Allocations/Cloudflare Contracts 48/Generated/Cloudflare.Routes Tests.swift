#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_48
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts48.Accounts.List.route", expected: 2) { Benchmark.consume(CloudflareContracts48.Accounts.List.route) }
            Self.record("CloudflareContracts48.Accounts.Create.route", expected: 2) { Benchmark.consume(CloudflareContracts48.Accounts.Create.route) }
            Self.record("CloudflareContracts48.Accounts.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts48.Accounts.Get.route) }
            Self.record("CloudflareContracts48.Accounts.Replace.route", expected: 2) { Benchmark.consume(CloudflareContracts48.Accounts.Replace.route) }
            Self.record("CloudflareContracts48.Accounts.Delete.route", expected: 2) { Benchmark.consume(CloudflareContracts48.Accounts.Delete.route) }
            Self.record("CloudflareContracts48.Accounts.ClientSecret.route", expected: 3) { Benchmark.consume(CloudflareContracts48.Accounts.ClientSecret.route) }
            Self.record("CloudflareContracts48.Accounts.Move.route", expected: 3) { Benchmark.consume(CloudflareContracts48.Accounts.Move.route) }
            Self.record("CloudflareContracts48.Accounts.PayInvoice.route", expected: 3) { Benchmark.consume(CloudflareContracts48.Accounts.PayInvoice.route) }
        }
    }
#endif
