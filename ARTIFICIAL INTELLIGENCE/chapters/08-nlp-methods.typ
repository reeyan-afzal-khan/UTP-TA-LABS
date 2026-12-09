#import "/.shared/typst/utp.typ": *
#unit("chapters", "08-nlp-methods")

= NLP Methods: Text Classification Done Honestly <ch:nlp-methods>

#chapterguide[#chapref(<ch:nlp-foundations>), basic probability, precision, recall, and F1.][Train a sentiment model and evaluate it without data leakage.]

Lab~7 compares a word-count model on negative, neutral, and positive airline tweets.

== From text to numbers

#conceptfig([A tweet becomes a vector of word counts.], [The same message runs through normalisation, tokenisation, and counting.], label: <fig:preprocess>)[
  #include "/ARTIFICIAL INTELLIGENCE/figures/tweet-to-word-counts.typ"
]

Lab~7’s `clean` function maps handles and URLs to `user` and `url`. `CountVectorizer` tokenises, removes English stop words such as “again,” “not,” “no,” and “never,” and caps the vocabulary at 20,000 terms. A term must occur in at least two training tweets.

The resulting #term[bag of words] retains counts and drops word order. “Not good, very bad” and “not bad, very good” have the same counts.

=== N-grams

#term[Bigrams] add pairs of adjacent tokens as extra features, which brings back a little of the lost word order. Pairs such as `hold hours`, `great flight` and `best airline` turn up among the most class-specific features in Lab~7. Features grow from 4,671 to 11,850, and the matrix becomes sparser, so let validation performance decide whether they help.

== Multinomial Naive Bayes

Naive Bayes chooses the class $c$ that makes the document $d$ most probable:

$ hat(c)=op("arg max", limits: #true)_c med P(c) product _(w in d)P(w divides c)^(n_w), $

where $n_w$ counts term $w$ in the document, $P(c)$ is the class’s share of the training set, and $P(w divides c)$ is how often term $w$ appears among that class’s words. The “naive” part is the assumption that terms are independent once the class is known. That is plainly false for language, and the model works usefully anyway.

#conceptfig([The strongest word evidence can outweigh the starting odds.], [Each row predicts the class with the largest score. “Flight” contributes nearly equally to all three classes.], label: <fig:naive-bayes>)[
  #canvas({
    let head = (..utpcell, min-width: 1.3, min-height: 0.55, font: font("script", weight: "bold", fill: navy))
    let val(arg) = (min-width: 1.3, min-height: 0.5, draw: mix(arg, 55%), fill: mix(arg, 10%), font: font("script", fill: navy), inner-sep: 0pt)
    let cl = (..utplabel, anchor: "east", font: font("script", weight: "bold"))
    let score = (..utplabel, anchor: "west", font: font("script", fill: navy))
    let tw = 1.4
    node((-0.95, 1.75), [#strong[tweet 1]], font: font("small"), ..utplabel, anchor: "east", text: navy)
    for (hh, i) in (("share", 0), ("flight", 1), ("delayed", 2), ("hold", 3)) {
      node((tw * i, 1.75), [#hh], font: font("small"), ..head)
    }
    for (vv, i) in ((0.635, 0), (0.0235, 1), (0.0039, 2), (0.0048, 3)) {
      node((tw * i, 1.15), [#vv], font: font("small"), ..val(red))
    }
    for (vv, i) in ((0.209, 0), (0.0175, 1), (0.0007, 2), (0.0007, 3)) {
      node((tw * i, 0.6), [#vv], font: font("small"), ..val(muted))
    }
    for (vv, i) in ((0.156, 0), (0.0129, 1), (0.0006, 2), (0.0002, 3)) {
      node((tw * i, 0.05), [#vv], font: font("small"), ..val(green))
    }
    node((-0.75, 1.15), [negative], font: font("small"), ..cl, text: red)
    node((-0.75, 0.6), [neutral], font: font("small"), ..cl, text: muted)
    node((-0.75, 0.05), [positive], font: font("small"), ..cl, text: green)
    node((5, 1.15), [$=2.8 times 10^(-7)$#h(1em)#strong[predicted: negative]], font: font("small"), ..score)
    node((5, 0.6), [$=1.6 times 10^(-9)$], font: font("small"), ..score)
    node((5, 0.05), [$=2.7 times 10^(-10)$], font: font("small"), ..score)
    draw.scope({
      draw.translate((0, -2.75))
      node((-0.95, 1.75), [#strong[tweet 2]], font: font("small"), ..utplabel, anchor: "east", text: navy)
      for (hh, i) in (("share", 0), ("great", 1), ("flight", 2), ("thanks", 3)) {
        node((tw * i, 1.75), [#hh], font: font("small"), ..head)
      }
      for (vv, i) in ((0.635, 0), (0.0007, 1), (0.0235, 2), (0.0026, 3)) {
        node((tw * i, 1.15), [#vv], font: font("small"), ..val(red))
      }
      for (vv, i) in ((0.209, 0), (0.0005, 1), (0.0175, 2), (0.0041, 3)) {
        node((tw * i, 0.6), [#vv], font: font("small"), ..val(muted))
      }
      for (vv, i) in ((0.156, 0), (0.0084, 1), (0.0129, 2), (0.0203, 3)) {
        node((tw * i, 0.05), [#vv], font: font("small"), ..val(green))
      }
      node((-0.75, 1.15), [negative], font: font("small"), ..cl, text: red)
      node((-0.75, 0.6), [neutral], font: font("small"), ..cl, text: muted)
      node((-0.75, 0.05), [positive], font: font("small"), ..cl, text: green)
      node((5, 1.15), [$=2.6 times 10^(-8)$], font: font("small"), ..score)
      node((5, 0.6), [$=7.0 times 10^(-9)$], font: font("small"), ..score)
      node((5, 0.05), [$=3.4 times 10^(-7)$#h(1em)#strong[predicted: positive]], font: font("small"), ..score)
    })
  })
]

Positive tweets are only 16 % of the data. For the second tweet, “great” and “thanks” outweigh that smaller prior.

=== Smoothing

What if a word never occurred in any training tweet of some class? Its probability is zero, and one zero wipes out the whole product, however strongly the other words point that way. One unfamiliar witness silences everyone. #term[Laplace smoothing] prevents this by adding a small pseudo-count $alpha$ to every term, as if each word had been seen a tiny number of times in every class:

$ P(w divides c)=frac("count"(w,c)+ alpha, sum _(w')"count"(w',c)+ alpha thin |V|). $

Small $alpha$ trusts the observed counts, and large $alpha$ moves the probabilities towards uniform. Multiplying many small numbers also underflows a computer’s floating point, so real implementations add logarithms instead. Lab~7 selects $alpha =0.3$ from ${ 0.3,0.5,1,2 }$ on validation data, and n-grams turn out to matter more than smoothing here.

== Metrics for imbalanced classes

Tweets are 63 % negative, 21 % neutral and 16 % positive. A model that always says “negative” scores 63 % accuracy while being completely useless, so accuracy cannot be the headline. Report per-class metrics as well:

#utptable[
  #tabularx(
    columns: (16%, 36%, 1fr),
    styles: (navy-bold,),
    header: ([Metric], [Definition], [Answers]),
    [Precision], [Of the tweets predicted as class $c$, the fraction that are $c$], [When the model says positive, how often is it right?],
    [Recall], [Of the tweets that are $c$, the fraction predicted as $c$], [How many of the positive tweets did it find?],
    [F1], [Harmonic mean of precision and recall], [One number per class that punishes neglecting either],
  )
]

#figref(<fig:nb-confusion>) shows where these come from on the real test set. #term[Macro F1] is the plain average of the three class F1 scores, so each class counts equally however rare it is. The majority baseline has recall~1 for negative and~0 otherwise, giving macro F1 $0.26$; Naive Bayes reaches $0.70$.

#utpfig([Lab~7’s test results on 2,143 tweets. For #emph[neutral]: recall reads along its row, $239\/447=0.53$, and precision reads down its column, $239\/400=0.60$. Their harmonic mean is F1 $=0.56$. The largest off-diagonal cell, 158, is neutral tweets called negative.], label: <fig:nb-confusion>)[
  #canvas({
    let hit = (draw: green, fill: mix(green, 28%), min-width: 1.75, min-height: 0.74, font: font("small", weight: "bold", fill: navy))
    let miss = (draw: mix(muted, 30%), fill: white, min-width: 1.75, min-height: 0.74, font: font("small", fill: muted))
    let bad = (draw: orange, fill: pale-orange, min-width: 1.75, min-height: 0.74, font: font("small", weight: "bold", fill: navy))
    let cw = 1.8
    let ch = 0.78
    for (i, name) in ("negative", "neutral", "positive").enumerate() {
      node((cw * i, 0.42), [predicted \
  #name], font: font("script", fill: navy), anchor: "south", align: center)
    }
    for (i, name) in ("negative", "neutral", "positive").enumerate() {
      node((-1, -ch * i), [true #name], font: font("script", fill: navy), anchor: "east")
    }
    node((0, 0), [1185], font: font("small"), ..hit)
    node((cw, 0), [115], font: font("small"), ..miss)
    node((2 * cw, 0), [61], font: font("small"), ..miss)
    node((0, -ch), [158], font: font("small"), ..bad)
    node((cw, -ch), [239], font: font("small"), ..hit)
    node((2 * cw, -ch), [50], font: font("small"), ..miss)
    node((0, -2 * ch), [63], font: font("small"), ..miss)
    node((cw, -2 * ch), [46], font: font("small"), ..miss)
    node((2 * cw, -2 * ch), [226], font: font("small"), ..hit)
    node((2 * cw + 1.3, -ch), [#strong[Per-class F1] \ #v(1.9925pt)
   negative $0.86$ \
   neutral $0.56$ \
   positive $0.67$ \ #v(2.9888pt)
   macro F1 $=(0.86+0.56+0.67)\/3=0.70$], anchor: "west", align: left, text-width: 5.2, font: font("script", fill: navy))
  })
]

#warning[
  Compute the majority baseline first. Accuracy rises from 63 % to 77 %, which sounds modest, while macro F1 rises from $0.26$ to $0.70$. Together they show what the model adds.
]

== A leakage-safe protocol

#term[Leakage] occurs when test information influences training or model selection. It is the examination equivalent of seeing the final paper in advance: the score goes up and tells you nothing about what you can do on a new paper. Lab~7 controls leakage at each stage (#figref(<fig:protocol>)).

#utpfig([Deduplicate before splitting, fit vocabulary and model on training data, select settings on validation data, and evaluate once on test data.], label: <fig:protocol>)[
  #canvas({
    let s = (..utpbox, min-width: 2.6, min-height: 1, font: font("script", fill: navy), align: center)
    node((0, 0), [#strong[1\. Deduplicate] \
  exact and normalised \
  copies removed], name: "dedup", font: font("small"), ..s)
    node(right-of("dedup", 0.45), [#strong[2\. Split 70/15/15] \
  stratified, seed 42 \
  saved to split.csv], name: "split", font: font("small"), ..s)
    node(right-of("split", 0.45), [#strong[3\. Fit on train] \
  vocabulary and \
  Naive Bayes], name: "fit", font: font("small"), ..s, fill: pale-orange, draw: orange)
    node(right-of("fit", 0.45), [#strong[4\. Tune on validation] \
  n-grams and $alpha$ \
  by macro F1], name: "tune", font: font("small"), ..s, fill: pale-orange, draw: orange)
    node(right-of("tune", 0.45), [#strong[5\. Test once] \
  metrics, confusion \
  matrix, errors], name: "test", font: font("small"), ..s, fill: pale-teal, draw: green)
    for (a, b) in (("dedup", "split"), ("split", "fit"), ("fit", "tune"), ("tune", "test")) {
      connect(a, b, ..utparrow)
    }
    node((7.05, -0.75), [sees training and validation rows only], font: font("small"), ..utplabel, anchor: "north", text: orange)
    node((11.9, -0.75), [sees test rows: once], font: font("small"), ..utplabel, anchor: "north", text: green)
  })
]

/ Duplicates before the split.: There are 213 exact duplicates and 355 duplicates after URL and mention replacement. Keep one copy of each normalised text before splitting, or a retweet in the training set could hand the model the answer to its twin in the test set.
/ Stratified, seeded, saved.: Preserve class proportions in a seeded 70/15/15 split and save the assignment for audit.
/ Vocabulary from training text only.: Fit `CountVectorizer` on training tweets, then transform validation and test tweets. Words seen only in the test set stay unknown, exactly as they would for a deployed model.
/ Selection on validation, one look at test.: Compare eight settings on validation data, refit the winner, then evaluate once on test data.

#note[
  Deduplicate, split, fit, tune, test. Respecting these boundaries keeps the final score separate from model development.
]

== Reading the evidence

The lab produces four kinds of evidence, each answering a question the headline score cannot.

/ The confusion matrix.: Neutral tweets are often predicted as negative, because questions about delays share vocabulary with complaints.
/ Per-class scores.: Negative F1 $0.86$, positive $0.67$, neutral $0.56$. Neutral is the hardest class, with few distinctive words of its own. Its most class-specific features are one-off news topics such as `wall street` and `journal`, which say little about any future tweet.
/ Per-group scores.: Airline macro F1 ranges from $0.66$ to $0.78$, with 63--594 test tweets per airline. Different sample sizes, class mixes and topics make this a diagnostic, not an airline ranking.
/ An error sample.: Tag the four most confident mistakes per true class, twelve tweets in all. The reproducible sample reveals missed negation, low-sentiment questions, short texts and a repeatedly retweeted joke with inconsistent labels. The last is a data-quality issue, not just a model error.

#warning[
  Every sampled error has posterior above $0.999$. Being confident and wrong is the most damaging kind of mistake, and Naive Bayes does it often because its independence assumption multiplies correlated evidence as if it were new each time. Use these scores for ranking, not as reliable probabilities of being right.
]

== What the protocol does not fix

Bag-of-words Naive Bayes struggles with negation, sarcasm and word order, and one choice in this pipeline makes that worse. The English stop list removes `not`, `no` and `never`, so “not good” and “good” look identical. Keeping stop words raises validation macro F1 from $0.697$ to $0.720$ with the same model. That is a real finding, and it came from questioning a default rather than from a more complicated model. The deliverable asks what representation to try next: weighted counts, embeddings or contextual models. Whatever you try, keep the deduplicated split, validation-based selection and single final test evaluation unchanged.

#summary[
  - A bag of words counts terms and discards order; bigrams recover a little of it.
  - Naive Bayes multiplies a class’s share by one probability per word, and smoothing stops one unseen word from zeroing a class.
  - On imbalanced classes, compare macro F1 against a majority baseline and read the confusion matrix.
  - Deduplicate, split, fit on train, tune on validation and test once. Anything else leaks.
  - Confidence is not correctness, and defaults such as the stop list deserve testing too.
]
