use std::collections::HashSet;

pub fn anagrams_for<'a>(word: &str, possible_anagrams: &'a[&str]) -> HashSet<&'a str> {
    let mut pattern: Vec<char> = word.to_lowercase().chars().collect();
    pattern.sort();
    let low_word = word.to_lowercase();

    let mut normalized_anagrams: Vec<(&str, String, Vec<char>)> = Vec::with_capacity(possible_anagrams.len());
    for an in possible_anagrams.iter() {
        let mut candidate: Vec<char> = an.to_lowercase().chars().collect();
        candidate.sort();
        normalized_anagrams.push((an, an.to_lowercase(), candidate.to_owned()));
    }

    let mut answers: HashSet<&'a str> = HashSet::new();
    for an in normalized_anagrams.iter() {
        if an.2 == pattern && an.1 != low_word {
            answers.insert(an.0);
        }
    }
    answers
}
