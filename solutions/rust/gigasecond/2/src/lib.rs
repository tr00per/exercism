use time::PrimitiveDateTime as DateTime;
use time::Duration;

const giga_second : Duration = Duration::seconds(1_000_000_000);

pub fn after(start: DateTime) -> DateTime {
    start.checked_add(giga_second).expect("Date overflow occured!")
}
