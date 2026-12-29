public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Crs2: Hashable, Sendable, JSON.Coded {
        public var sd: Vercel.Sd?
        public var ma: Vercel.Sd?
        public var lfi: Vercel.Sd?
        public var rfi: Vercel.Sd?
        public var rce: Vercel.Sd?
        public var php: Vercel.Sd?
        public var gen: Vercel.Sd?
        public var xss: Vercel.Sd?
        public var sqli: Vercel.Sd?
        public var sf: Vercel.Sd?
        public var java: Vercel.Sd?

        public init(
            sd: Vercel.Sd? = nil,
            ma: Vercel.Sd? = nil,
            lfi: Vercel.Sd? = nil,
            rfi: Vercel.Sd? = nil,
            rce: Vercel.Sd? = nil,
            php: Vercel.Sd? = nil,
            gen: Vercel.Sd? = nil,
            xss: Vercel.Sd? = nil,
            sqli: Vercel.Sd? = nil,
            sf: Vercel.Sd? = nil,
            java: Vercel.Sd? = nil
        ) {
            self.sd = sd
            self.ma = ma
            self.lfi = lfi
            self.rfi = rfi
            self.rce = rce
            self.php = php
            self.gen = gen
            self.xss = xss
            self.sqli = sqli
            self.sf = sf
            self.java = java
        }
    }
}
