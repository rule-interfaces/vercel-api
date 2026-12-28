#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vercel_Contracts_5

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("VercelContracts5.V1.Registrar.Domains.Search.Create.route", expected: 2) { Benchmark.consume(VercelContracts5.V1.Registrar.Domains.Search.Create.route) }
            Self.record("VercelContracts5.V1.Registrar.Domains.Availability.Get.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Registrar.Domains.Availability.Get.route) }
            Self.record("VercelContracts5.V1.Registrar.Domains.Availability.Create.route", expected: 2) { Benchmark.consume(VercelContracts5.V1.Registrar.Domains.Availability.Create.route) }
            Self.record("VercelContracts5.V1.Registrar.Domains.Price.Get.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Registrar.Domains.Price.Get.route) }
            Self.record("VercelContracts5.V1.Registrar.Domains.Price.Create.route", expected: 2) { Benchmark.consume(VercelContracts5.V1.Registrar.Domains.Price.Create.route) }
            Self.record("VercelContracts5.V1.Registrar.Domains.ContactInfo.Schema.Get.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Registrar.Domains.ContactInfo.Schema.Get.route) }
            Self.record("VercelContracts5.V1.Registrar.Domains.AuthCode.Get.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Registrar.Domains.AuthCode.Get.route) }
            Self.record("VercelContracts5.V1.Registrar.Domains.Buy.Create.route", expected: 2) { Benchmark.consume(VercelContracts5.V1.Registrar.Domains.Buy.Create.route) }
            Self.record("VercelContracts5.V1.Registrar.Domains.Transfer.Get.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Registrar.Domains.Transfer.Get.route) }
            Self.record("VercelContracts5.V1.Registrar.Domains.Transfer.Create.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Registrar.Domains.Transfer.Create.route) }
            Self.record("VercelContracts5.V1.Registrar.Domains.AutoRenew.Update.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Registrar.Domains.AutoRenew.Update.route) }
            Self.record("VercelContracts5.V1.Registrar.Domains.Nameservers.Update.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Registrar.Domains.Nameservers.Update.route) }
            Self.record("VercelContracts5.V1.Registrar.Domains.ContactVerification.Get.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Registrar.Domains.ContactVerification.Get.route) }
            Self.record("VercelContracts5.V1.Registrar.Domains.BuyDomain.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Registrar.Domains.BuyDomain.route) }
            Self.record("VercelContracts5.V1.Registrar.Domains.Renew.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Registrar.Domains.Renew.route) }
            Self.record("VercelContracts5.V1.Registrar.Tlds.Supported.List.route", expected: 2) { Benchmark.consume(VercelContracts5.V1.Registrar.Tlds.Supported.List.route) }
            Self.record("VercelContracts5.V1.Registrar.Tlds.Price.Get.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Registrar.Tlds.Price.Get.route) }
            Self.record("VercelContracts5.V1.Registrar.Tlds.Get.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Registrar.Tlds.Get.route) }
            Self.record("VercelContracts5.V1.Registrar.Orders.Get.route", expected: 2) { Benchmark.consume(VercelContracts5.V1.Registrar.Orders.Get.route) }
            Self.record("VercelContracts5.V1.LogDrains.Get.route", expected: 2) { Benchmark.consume(VercelContracts5.V1.LogDrains.Get.route) }
            Self.record("VercelContracts5.V1.LogDrains.Delete.route", expected: 2) { Benchmark.consume(VercelContracts5.V1.LogDrains.Delete.route) }
            Self.record("VercelContracts5.V1.LogDrains.List.route", expected: 2) { Benchmark.consume(VercelContracts5.V1.LogDrains.List.route) }
            Self.record("VercelContracts5.V1.LogDrains.Create.route", expected: 2) { Benchmark.consume(VercelContracts5.V1.LogDrains.Create.route) }
            Self.record("VercelContracts5.V1.Drains.Test.Create.route", expected: 2) { Benchmark.consume(VercelContracts5.V1.Drains.Test.Create.route) }
            Self.record("VercelContracts5.V1.Drains.List.route", expected: 2) { Benchmark.consume(VercelContracts5.V1.Drains.List.route) }
            Self.record("VercelContracts5.V1.Drains.Create.route", expected: 2) { Benchmark.consume(VercelContracts5.V1.Drains.Create.route) }
            Self.record("VercelContracts5.V1.Drains.Get.route", expected: 2) { Benchmark.consume(VercelContracts5.V1.Drains.Get.route) }
            Self.record("VercelContracts5.V1.Drains.Update.route", expected: 2) { Benchmark.consume(VercelContracts5.V1.Drains.Update.route) }
            Self.record("VercelContracts5.V1.Drains.Delete.route", expected: 2) { Benchmark.consume(VercelContracts5.V1.Drains.Delete.route) }
            Self.record("VercelContracts5.V1.Drives.Snapshots.Fork.route", expected: 4) { Benchmark.consume(VercelContracts5.V1.Drives.Snapshots.Fork.route) }
            Self.record("VercelContracts5.V1.Drives.Snapshots.List.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Drives.Snapshots.List.route) }
            Self.record("VercelContracts5.V1.Drives.Snapshots.Create.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Drives.Snapshots.Create.route) }
            Self.record("VercelContracts5.V1.Drives.Snapshots.Get.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Drives.Snapshots.Get.route) }
            Self.record("VercelContracts5.V1.Drives.Snapshots.Delete.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Drives.Snapshots.Delete.route) }
            Self.record("VercelContracts5.V1.Drives.Fs.Capabilities.Get.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Drives.Fs.Capabilities.Get.route) }
            Self.record("VercelContracts5.V1.Drives.Fs.Stat.Get.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Drives.Fs.Stat.Get.route) }
            Self.record("VercelContracts5.V1.Drives.Fs.List.Get.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Drives.Fs.List.Get.route) }
            Self.record("VercelContracts5.V1.Drives.Fs.Read.Get.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Drives.Fs.Read.Get.route) }
            Self.record("VercelContracts5.V1.Drives.Fs.Flush.Create.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Drives.Fs.Flush.Create.route) }
            Self.record("VercelContracts5.V1.Drives.Fs.Write.Create.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Drives.Fs.Write.Create.route) }
            Self.record("VercelContracts5.V1.Drives.Fs.Import.Create.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Drives.Fs.Import.Create.route) }
            Self.record("VercelContracts5.V1.Drives.Fs.Rm.Create.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Drives.Fs.Rm.Create.route) }
            Self.record("VercelContracts5.V1.Drives.Fs.Rename.Create.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Drives.Fs.Rename.Create.route) }
            Self.record("VercelContracts5.V1.Drives.Fs.Batch.Create.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Drives.Fs.Batch.Create.route) }
            Self.record("VercelContracts5.V1.Drives.Fs.Export.Get.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Drives.Fs.Export.Get.route) }
            Self.record("VercelContracts5.V1.Drives.List.route", expected: 2) { Benchmark.consume(VercelContracts5.V1.Drives.List.route) }
            Self.record("VercelContracts5.V1.Drives.Get.route", expected: 2) { Benchmark.consume(VercelContracts5.V1.Drives.Get.route) }
            Self.record("VercelContracts5.V1.Drives.Update.route", expected: 2) { Benchmark.consume(VercelContracts5.V1.Drives.Update.route) }
            Self.record("VercelContracts5.V1.Drives.Delete.route", expected: 2) { Benchmark.consume(VercelContracts5.V1.Drives.Delete.route) }
            Self.record("VercelContracts5.V1.Drives.Fork.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.Drives.Fork.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("VercelContracts5.V1.EdgeCache.InvalidateByTags.Create.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.EdgeCache.InvalidateByTags.Create.route) }
            Self.record("VercelContracts5.V1.EdgeCache.DangerouslyDeleteByTags.Create.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.EdgeCache.DangerouslyDeleteByTags.Create.route) }
            Self.record("VercelContracts5.V1.EdgeCache.InvalidateBySrcImages.Create.route", expected: 3) { Benchmark.consume(VercelContracts5.V1.EdgeCache.InvalidateBySrcImages.Create.route) }
            Self.record("VercelContracts5.V1.EdgeCache.DangerouslyDeleteBySrcImages.Create.route", expected: 3) {
                Benchmark.consume(VercelContracts5.V1.EdgeCache.DangerouslyDeleteBySrcImages.Create.route)
            }
        }
    }
#endif
