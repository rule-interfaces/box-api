public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShieldInformationBarrierReference: Hashable, Sendable, JSON.Coded {
        public var shieldInformationBarrier: Box.ShieldInformationBarrierBase?

        public init(shieldInformationBarrier: Box.ShieldInformationBarrierBase? = nil) {
            self.shieldInformationBarrier = shieldInformationBarrier
        }
    }
}
