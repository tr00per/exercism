use std::iter;

pub fn private_key(p: u64) -> u64 {
    p-1
}

pub fn public_key(p: u64, g: u64, a: u64) -> u64 {
    // iter::repeat(g).take(a as usize).fold(1, |acc, x| acc * x % p)
    
    // let prod: u64 = iter::repeat(g).take(a as usize).product();
    // prod % p

    mod_pow(g, a, p)
}

pub fn secret(p: u64, b_pub: u64, a: u64) -> u64 {
    // iter::repeat(b_pub).take(a as usize).fold(1, |acc, x| acc * x % p)
    
    // let prod: u64 = iter::repeat(b_pub).take(a as usize).product();
    // prod % p

    mod_pow(b_pub, a, p)
}

// source: https://rob.co.bb/posts/2019-02-10-modular-exponentiation-in-rust/
fn mod_pow(mut base: u64, mut exp: u64, modulus: u64) -> u64 {
    if modulus == 1 { return 0 }
    let mut result = 1;
    base = base % modulus;
    while exp > 0 {
        if exp & 1 == 1 {
            result = result * base % modulus;
        }
        exp = exp >> 1;
        base = base * base % modulus
    }
    result
}
