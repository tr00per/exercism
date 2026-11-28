use std::collections::BTreeMap;

pub fn transform(h: &BTreeMap<i32, Vec<char>>) -> BTreeMap<char, i32> {
    let mut letter_points = BTreeMap::new();
    for (points, letters) in h {
        for letter in letters {
            letter_points.insert(letter.to_ascii_lowercase(), *points);
        }
    }
    letter_points
}
