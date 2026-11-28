use time::PrimitiveDateTime as DateTime;
use time::Duration;

const giga_second : Duration = Duration::seconds(1_000_000_000);

// Returns a DateTime one billion seconds after start.
pub fn after(start: DateTime) -> DateTime {
    start.checked_add(giga_second).expect("Date overflow occured!")
}
