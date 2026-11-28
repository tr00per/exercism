use std::fmt::Display;
use std::fmt::Formatter;
use std::fmt::Error;
use std::convert::TryFrom;

#[derive(PartialEq, Debug)]
pub struct Clock {
    hours : u8,
    minutes : u8,
}

impl Clock {
    pub fn new(hours: i32, minutes: i32) -> Self {
        let real_minutes = minutes % 60;
        let real_hours = (hours + (minutes - real_minutes) / 60) % 24;

        let normalized_minutes = real_minutes + if real_minutes < 0 {60} else {0};
        let normalized_hours = (real_hours + if real_hours < 0 {24} else {0} + if real_minutes < 0 {23} else {0}) % 24;

        match (u8::try_from(normalized_hours), u8::try_from(normalized_minutes)) {
            (Ok(hours), Ok(minutes)) => Self { hours : hours, minutes : minutes },
            _ => panic!("Math failed you, and thus you get no Clock.")
        }
    }

    pub fn add_minutes(&self, minutes: i32) -> Self {
        let total_minutes = self.minutes as i32 + minutes;
        Self::new(self.hours as i32, total_minutes)
    }
}

impl Display for Clock {
    fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> {
        write!(f, "{:02}:{:02}", self.hours, self.minutes)
    }
}
