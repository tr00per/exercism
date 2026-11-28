pub fn is_armstrong_number(num: u32) -> bool {
    let str = num.to_string();
    let power = u32::try_from(str.len()).unwrap();
    let sum = str.chars().map(|x| x.to_digit(10).unwrap().pow(power)).sum();
    num == sum
}
