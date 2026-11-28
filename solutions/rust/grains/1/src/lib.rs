pub fn square(s: u32) -> u64 {
    assert!(s > 0);

    let mut grains = 1u64;
    for i in 1..s {
        grains *= 2;
    }
    grains
}

pub fn total() -> u64 {
    let mut total = 1u64;
    let mut grains = 1u64;
    for i in 1..64 {
        grains *= 2;
        total += grains;
    }
    total
}
