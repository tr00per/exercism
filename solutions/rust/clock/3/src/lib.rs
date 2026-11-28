use std::fmt::Display;
use std::fmt::Formatter;
use std::fmt::Error;

#[derive(PartialEq, Debug)]
pub struct Clock {
    hours : u8,
    minutes : u8,
}

impl Clock {
    pub fn new(hours: i32, minutes: i32) -> Self {
        let normalized_hours = (hours + minutes.div_euclid(60)).rem_euclid(24);
        let normalized_minutes = minutes.rem_euclid(60);

        Self { hours : normalized_hours as u8
             , minutes : normalized_minutes as u8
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
