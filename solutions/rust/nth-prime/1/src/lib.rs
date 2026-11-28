pub fn nth(n: u32) -> u32 {
    let limit = n as usize + 1;
    let mut primes = vec![2, 3, 5, 7, 11, 13];
    let mut idx = 15;
    while primes.len() < limit {
        idx += 2;
        if primes.iter().all(|p| idx % p != 0) {
            primes.push(idx);
        }
    }
    primes[n as usize]
}
