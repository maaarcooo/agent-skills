# Quiz Generator

> **Source:** Split out of `flashcard-generator` (its v3.11 Quizzes section) into a skill of its own. Current skill version: **quiz-v2.2**. A standalone fallback prompt is maintained as [`quiz-generator/prompt-v6.md`](https://github.com/maaarcooo/llm-custom-instructions/blob/main/quiz-generator/prompt-v6.md) for when the skill feature is unavailable. It matches quiz-v2.2.

Generate multiple choice questions from PDF or Markdown content, as a quiz file that NeuroCards imports. Each question tests one idea, is fair to someone who knows the topic, and is answered at a glance. A quiz asks about what is worth remembering for the exam and leaves out the rest.

## The Problem

Written like an exam paper, with four wrong choices of the same length and form as the correct one, each a near-copy with one word or sign changed, a revision question has to be read with care even by someone who knows the answer, and a review session slows to a crawl. Wrong choices that are arguably correct make it unfair. "All of the above" breaks once the app shows the choices in a new order, and a question that only makes sense once the choices are read hides what it is asking.

## The Solution

The question rules NeuroCards generates quizzes with, as a skill. It keeps the accuracy pass and the exam-board authority of `flashcard-generator`, and replaces the card rules with rules for questions and their choices. It is a separate skill because several card rules contradict a multiple choice question: production rather than recognition, reverse cards for key terms, and one `Question | Answer` line per card. A quiz is the fast recognition layer beside the flashcards: someone who has studied the topic sees the correct choice stand out, and picking it fixes it in memory.

## Key Features

- **Clearly different wrong choices**: Taken from neighbouring ideas in the same topic (a related term's definition, a different law, a sibling function's formula), not near-copies of the correct choice, and plainly wrong to someone who has studied the topic
- **At most one tempting slip**: One wrong choice may be the mistake learners really make, when that mistake is the point of the question
- **Short choices**: The key word, phrase or value, aimed at 40 characters and kept to 60 except formulas, with no wording every choice repeats
- **Same shape**: Every choice has about the same length and detail, so the correct one never stands out by its form, and each wrong choice is still a different idea, not the correct one with its words swapped
- **One idea per question**: The question has one clear answer before the choices are read
- **Two to four choices**: Four by default, correct and wrong together. More than one correct choice only when the question's wording asks for several, with no "(Select all that apply)" note
- **No "all of the above"**, "none of the above" or "which of these is NOT"
- **Short explanations**: One or two sentences on why the correct choice is correct, left out for plain recall
- **Accuracy verification**: The named exam board's specification is the authority. A confident fix goes in the quiz and is listed in chat, doubtful content is left out with the reason given, and no choice is ever marked correct when the model believes it wrong
- **True as phrased**: A condition the answer depends on goes in the question
- **Constrained final check**: Exactly four passes: name the condition on a question that is only true in context, replace a wrong choice that is arguably correct, rewrite choices that are slow to read, and rewrite a correct choice that stands out by its form
- **Only what is worth remembering**: A question earns its place when the specification requires the fact or an exam question could reasonably ask for it. Figures quoted only to illustrate, dates and discoverers, extra examples, history and anecdotes are left out unless the specification asks for them
- **Content-driven quiz size**: No question-count targets; how much of the material is worth remembering decides
- **Edits a quiz you have**: Given a NeuroCards quiz file, it changes what you ask for, copies every other question word for word so NeuroCards keeps their review history, and returns the whole file

## When to Use

When the user asks for multiple choice questions, a multiple choice quiz, or a NeuroCards quiz file from source material, or for changes to a NeuroCards quiz file they already have. For flashcards, use `flashcard-generator`.

## How It Works

1. **Read** the source file (PDF or Markdown) thoroughly
2. **Verify** accuracy against the named specification: confident fixes go in the quiz, doubtful content is left out, simplifications are kept, and every fix, omission or flag is reported in chat as release-note bullets (never in the file)
3. **Identify** the content worth remembering: definitions, laws, equations, units, the values candidates must know, conditions, named processes, and common explain/justify points, set apart from the background and illustration around them
4. **Write** questions covering it
5. **Check** the finished quiz for questions that are only true in context, wrong choices that are arguably correct, and slow choices
6. **Format** the quiz as a NeuroCards quiz file in TOML

Instructions the user gives with the material set the scope.

## Question Types

- **Definition**: What is X?
- **Recall**: Single facts, values, units, equations
- **Single-step application**: One calculation step, with one wrong choice from the usual slip and the others plainly off
- **Cause and effect**: What happens to one quantity when another changes, under a stated condition
- **Classification**: Which of these are X, all that apply

## Output Format

A TOML file named after the source: a `name` line, then one `[[questions]]` table per question with `question`, `correct`, `wrong` and an optional `explanation`. Text with a backslash or a double quote goes between `'''` quotes. Import it in NeuroCards on a quiz's page (Import questions) or from the library's import.

```toml
name = "Cell biology"

[[questions]]
question = "Which organelle releases most of a cell's energy by aerobic respiration?"
correct = ["Mitochondrion"]
wrong = ["Ribosome", "Golgi body", "Nucleus"]

[[questions]]
question = "Which of these are found in plant cells but not animal cells?"
correct = ["Cell wall", "Chloroplasts"]
wrong = ["Ribosomes", "Cell membrane"]
explanation = "Animal cells have ribosomes and a membrane too, but no wall or chloroplasts."
```

## Editing a Quiz

Give it a quiz file exported from NeuroCards (the quiz's **⋯** menu, **Export quiz**) and say what to change. It keeps the `name` and `description` lines, copies every question it does not change word for word and in place, keeps a question's text when only its choices change, writes new and edited questions to the same rules, and returns the whole file with its changes listed in chat as `Added:`, `Edited:` and `Removed:` bullets. Bring it back with **Update from file** in the same menu: questions it kept the same keep their review history, and a question whose choices only moved counts as unchanged.

## Sample Prompts

**claude.ai:**

```
Create a multiple choice quiz from the attached study materials using the "quiz-generator" skill.
Output the quiz as a .toml file named after the source file (e.g. Physics_Chapter_5.pdf → Physics_Chapter_5.toml).
```

**Editing a quiz on claude.ai:**

```
Using the "quiz-generator" skill, add questions for anything in the attached notes this quiz misses, and make any slow choices quicker to read.
Return the whole quiz file with the same name.
```

**Claude API:**

```
Create a multiple choice quiz from the attached study materials using the "quiz-generator" skill.
Output only the TOML quiz file, with no preamble, explanations or code fences.
The raw output will be saved directly to a .toml file.
```

## Installation

Place the `SKILL.md` file in your Claude skills directory:

```
skills/
└── quiz-generator/
    └── SKILL.md
```

Then trigger by asking for multiple choice questions from source material.

## Version Notes

- **quiz-v2.4**: Past papers, worksheets and quizzes become questions on the knowledge each question tests, with the mark scheme's correct choice. A question may set a short case of its own but never leans on the paper's people, experiment, data or figure, and takes nothing from marking guidance. What slides, photos and handwritten notes carry that is not content (objectives, starters, homework, names, slide numbers, crossed-out words, a margin note to skip something) is left out of the quiz and the flags. The quiz and its flags are in the material's language, or the one the user asks for. Tested as the NeuroCards prompt on quizzes from files: case checks passed rose from 2 to 7 of 10 on Haiku and from 3 to 10 of 10 on Opus, and the flags no longer list lesson furniture. Matches service-14
- **quiz-v2.3**: Choices of the same shape. Every choice has about the same length and detail, and no choice carries an example, a qualifier or a word from the question that the others lack, so the correct one can't be picked by its form. Each wrong choice stays a different idea, never the correct one with its words swapped, and the plainly wrong ones are still real terms from the topic, never invented. Correct and wrong choices count together towards the four. The final check gains a fourth pass for a correct choice that stands out. Tested as the NeuroCards prompt on 72 quizzes against quiz-v2.2: faults down 18%, giveaways down 28%, near-copies and slow choices down, choices no longer. Matches the NeuroCards quiz rules and service-11
- **quiz-v2.2**: Core questions. About a quarter of a quiz, the questions that check a core idea directly (the basic fact of the foundation, or the common mistake on it), carry `tags = ["Core"]`, which NeuroCards reads as the Core tag and puts first among a learner's new questions. A question that applies an idea to a new case or contrasts finer points is not Core, and neither is higher-tier or extension content. Matches the NeuroCards quiz rules and service-10
- **quiz-v2.1**: A quiz asks about what is worth remembering for the exam, by the coverage rules of flashcard-v3.14: a question earns its place when the specification requires the fact or an exam question could reasonably ask for it, or, with no specification, when it is a core idea of the material. Figures quoted only to illustrate, dates and discoverers, extra examples, history and anecdotes are left out unless the specification asks for them. Content beyond the specification is left out rather than flagged. Matches the NeuroCards quiz rules and service-9
- **quiz-v2.0**: Questions answered at a glance, for fast recognition beside the flashcards. Wrong choices come from neighbouring ideas, not near-copies of the correct one, with at most one tempting slip. Choices are the key word, phrase or value, aimed at 40 characters and kept to 60 except formulas, with shared wording moved into the question and no need to match in length. The final check gains a third pass for slow choices, and editing keeps a question's text when only its choices change, since NeuroCards recognises a question by its text. Matches the NeuroCards quiz rules and service-7
- **quiz-v1.2**: Editing a Quiz: given a quiz file the user already has, change what they ask for, keep the name and description lines, copy unchanged questions word for word and in place so NeuroCards keeps their review history, and return the whole file with the changes listed as `Added:`, `Edited:` and `Removed:` bullets. Matches the rules of Ask through your own AI service in NeuroCards (service-5)
- **quiz-v1.1**: Several correct choices are asked for by the question's own wording, with no "(Select all that apply)" note in the question, since NeuroCards shows one when a question has more than one correct choice
- **quiz-v1.0**: The Quizzes section of `flashcard-generator` v3.11 as a skill of its own, so the card rules no longer apply to questions. Rules match the prompt NeuroCards generates quizzes with (October 2026): one idea per question, believable wrong choices of the same form as the correct one, two to four choices, all that apply only when the question says so, short choices, an explanation only where the answer is not its own, and a final check for unstated context and arguably correct wrong choices. Not yet run as a skill on its own; the rules were tested as the NeuroCards prompt, which returns JSON
