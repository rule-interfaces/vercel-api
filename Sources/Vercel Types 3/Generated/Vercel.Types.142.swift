public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next2: Hashable, Sendable, JSON.Coded {
        public var passport: Vercel.Passport?

        public init(passport: Vercel.Passport? = nil) {
            self.passport = passport
        }
    }
}
