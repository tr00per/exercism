use std::collections::HashSet;

pub fn anagrams_for<'a>(word: &str, possible_anagrams: &'a[&str]) -> HashSet<&'a str> {
    let low_word = word.to_lowercase();
    let mut pattern: Vec<char> = low_word.chars().collect();
    pattern.sort();

    let mut answers: HashSet<&'a str> = HashSet::new();
    for an in possible_anagrams.iter() {
        let low_an = an.to_lowercase();
        if low_an == low_word {
            continue;
        }
        
        let mut candidate: Vec<char> = low_an.chars().collect();
        candidate.sort();
        
        if candidate == pattern {
            answers.insert(an);
        }
    }

    answers
}
