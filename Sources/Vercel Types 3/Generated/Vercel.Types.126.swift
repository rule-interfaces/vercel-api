public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Crs: Hashable, Sendable, JSON.Coded {
        public var gen: Vercel.Gen
        public var java: Vercel.Gen
        public var lfi: Vercel.Gen
        public var ma: Vercel.Gen
        public var php: Vercel.Gen
        public var rce: Vercel.Gen
        public var rfi: Vercel.Gen
        public var sd: Vercel.Gen
        public var sf: Vercel.Gen
        public var sqli: Vercel.Gen
        public var xss: Vercel.Gen

        public init(
            gen: Vercel.Gen,
            java: Vercel.Gen,
            lfi: Vercel.Gen,
            ma: Vercel.Gen,
            php: Vercel.Gen,
            rce: Vercel.Gen,
            rfi: Vercel.Gen,
            sd: Vercel.Gen,
            sf: Vercel.Gen,
            sqli: Vercel.Gen,
            xss: Vercel.Gen
        ) {
            self.gen = gen
            self.java = java
            self.lfi = lfi
            self.ma = ma
            self.php = php
            self.rce = rce
            self.rfi = rfi
            self.sd = sd
            self.sf = sf
            self.sqli = sqli
            self.xss = xss
        }
    }
}
