module wars_dex::wars_pool {
    use supra_framework::fungible_asset::{FungibleAsset, FungibleStore, Metadata};
    use supra_framework::object::Object;

    struct Pool has key {
        asset_a: Object<Metadata>,
        asset_b: Object<Metadata>,
        store_a: Object<FungibleStore>,
        store_b: Object<FungibleStore>,
        reserve_a: u64,
        reserve_b: u64,
        fee_bps: u64,
        k_last: u128,
        epoch_last: u64,
        swaps_paused: bool,
        protocol_fee_exempt: bool,
        volume_a: u128,
        volume_b: u128,
        index: u64,
        created_at: u64,
    }

    #[view]
    public fun quote_out(
        pool: address,
        asset_in: address,
        amount_in: u64
    ): u64 {
        abort 0
    }

    public entry fun swap_exact_in_v2(
        user: &signer,
        asset_in: address,
        asset_out: address,
        pool: address,
        amount_in: u64,
        min_out: u64,
        deadline: u64
    ) {
        abort 0
    }

    public fun create_pool(
        creator: &signer,
        asset_x: FungibleAsset,
        asset_y: FungibleAsset,
        fee_bps: u64
    ): (Object<Pool>, FungibleAsset) {
        abort 0
    }

    #[view]
    /// (asset_a, asset_b, reserve_a, reserve_b)
    public fun reserves(pool: address): (address, address, u64, u64) {
        abort 0
    }

    #[view]
    public fun config(): (address, address, address, u64, u64, bool, u64, u64) {
        abort 0
    }
}
