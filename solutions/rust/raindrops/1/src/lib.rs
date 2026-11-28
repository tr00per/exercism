pub fn raindrops(n: u32) -> String {
    let mut repr = String::new();
    if n % 3 == 0 {
        repr.push_str("Pling");
    }
    if n % 5 == 0 {
        repr.push_str("Plang");
    }
    if n % 7 == 0 {
        repr.push_str("Plong");
    }
    if repr.is_empty() {
        n.to_string()
    }
    else {
        repr
    }
}
