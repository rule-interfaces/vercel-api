#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vercel_Contracts_12

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("VercelContracts12.V11.Projects.Create.route", expected: 2) { Benchmark.consume(VercelContracts12.V11.Projects.Create.route) }
            Self.record("VercelContracts12.Projects.TransferRequest.Replace.route", expected: 3) { Benchmark.consume(VercelContracts12.Projects.TransferRequest.Replace.route) }
            Self.record("VercelContracts12.Projects.TransferRequestIdOrName.route", expected: 3) { Benchmark.consume(VercelContracts12.Projects.TransferRequestIdOrName.route) }
            Self.record("VercelContracts12.V4.Sandboxes.Create.route", expected: 2) { Benchmark.consume(VercelContracts12.V4.Sandboxes.Create.route) }
            Self.record("VercelContracts12.V4.Aliases.List.route", expected: 2) { Benchmark.consume(VercelContracts12.V4.Aliases.List.route) }
            Self.record("VercelContracts12.V4.Aliases.Get.route", expected: 2) { Benchmark.consume(VercelContracts12.V4.Aliases.Get.route) }
            Self.record("VercelContracts12.SpeedInsights.Toggle.Create.route", expected: 2) { Benchmark.consume(VercelContracts12.SpeedInsights.Toggle.Create.route) }
            Self.record("VercelContracts12.Storage.Stores.Blob.Create.route", expected: 2) { Benchmark.consume(VercelContracts12.Storage.Stores.Blob.Create.route) }
            Self.record("VercelContracts12.Storage.Stores.Blob.Delete.route", expected: 2) { Benchmark.consume(VercelContracts12.Storage.Stores.Blob.Delete.route) }
            Self.record("VercelContracts12.Storage.Stores.Get.route", expected: 2) { Benchmark.consume(VercelContracts12.Storage.Stores.Get.route) }
            Self.record("VercelContracts12.Web.Insights.Toggle.Create.route", expected: 2) { Benchmark.consume(VercelContracts12.Web.Insights.Toggle.Create.route) }
            Self.record("VercelContracts12.Aliases.ProtectionBypass.Update.route", expected: 3) { Benchmark.consume(VercelContracts12.Aliases.ProtectionBypass.Update.route) }
        }
    }
#endif
