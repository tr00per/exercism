use std::string::ToString;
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

        match (u8::try_from(dbg!(normalized_hours)), u8::try_from(dbg!(normalized_minutes))) {
            (Ok(hours), Ok(minutes)) => Self { hours : hours, minutes : minutes },
            _ => panic!("Math failed you, and thus you get no Clock.")
        }
    }

    pub fn add_minutes(&self, minutes: i32) -> Self {
        let total_minutes = i32::from(self.minutes) + minutes;
        Self::new(i32::from(self.hours), total_minutes)
    }
}

impl ToString for Clock {
    fn to_string(&self) -> String {
        let mut buf = String::with_capacity(5);
        if self.hours < 10 {
            buf.push('0');
        }
        buf.push_str(&self.hours.to_string());
        buf.push(':');
        if self.minutes < 10 {
            buf.push('0');
        }
        buf.push_str(&self.minutes.to_string());
        buf
    }
}
