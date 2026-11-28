pub fn factors(n: u64) -> Vec<u64> {
    let mut factors : Vec<u64> = vec![];

    let mut divisor = 2;
    let mut current = n;

    while current > 1 && divisor <= n {
        if current % divisor == 0 {
            factors.push(divisor);
            current /= divisor;
        }
        else {
            divisor += 1;
        }
    }
    
    factors
}
