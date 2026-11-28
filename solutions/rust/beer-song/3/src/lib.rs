#![feature(iter_intersperse)]

use std::fmt::Write;

#[derive(Clone)]
enum Lyrics {
    Separator,
    Verse(u32),
}

pub fn verse(n: u32) -> String {
    Lyrics::Verse(n).to_string()
}

pub fn sing(start: u32, end: u32) -> String {
    let mut buf = String::new();
    (end..=start)
        .rev()
        .map(|n| Lyrics::Verse(n))
        .intersperse(Lyrics::Separator)
        .for_each(|x| write!(buf, "{}", x).unwrap());
    buf
}

impl std::fmt::Display for Lyrics {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> Result<(), std::fmt::Error> {
        match self {
            Lyrics::Separator => {
                write!(f, "\n")
            }
            Lyrics::Verse(n) => {
                match n {
                    0 => write!(f, "No more bottles of beer on the wall, no more bottles of beer.\n"),
                    1 => write!(f, "1 bottle of beer on the wall, 1 bottle of beer.\n"),
                    _ => write!(f, "{} bottles of beer on the wall, {} bottles of beer.\n", n, n),
                };
                match n {
                    0 => write!(f, "Go to the store and buy some more, 99 bottles of beer on the wall.\n"),
                    1 => write!(f, "Take it down and pass it around, no more bottles of beer on the wall.\n"),
                    2 => write!(f, "Take one down and pass it around, 1 bottle of beer on the wall.\n"),
                    _ => write!(f, "Take one down and pass it around, {} bottles of beer on the wall.\n", n-1),
                }
            }
        }
    }
}
