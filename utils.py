"""Text statistics utilities."""

import re
from collections import Counter


def count_words(text: str) -> int:
    """Return the number of words in text."""
    return len(text.split())


def count_sentences(text: str) -> int:
    """Return the number of sentences in text."""
    return len(re.findall(r'[^.!?]*[.!?]', text.strip()))


# TODO: implement word_frequency — return a dict mapping each word (lowercased,
# punctuation stripped) to how many times it appears, sorted by count descending.
def word_frequency(text: str) -> dict[str, int]:
    words = re.findall(r"[a-zA-Z']+", text.lower())
    return dict(Counter(words).most_common())
