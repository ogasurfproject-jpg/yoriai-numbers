# The numbers of 240 answers

Four open AI models answered sixty questions each, inside locked machines that signed every answer. From those 240 votes comes one number: the four hold 2.067 independent votes
([yoriai, `records/chain-1/`](https://github.com/ogasurfproject-jpg/yoriai/tree/main/records/chain-1)). Every one of the answers is cut into pieces that a phone can calculate again.

A piece starts from numbers that the model wrote on its way to the answer. Those numbers are here, in the files of [four releases](https://github.com/ogasurfproject-jpg/yoriai-numbers/releases), one for each model:
about a gigabyte for each answer. Nobody has to fetch them whole. A piece needs 1 to 4 MB of them. A phone can do one in its browser: open <https://pieces.yoriai-ai.com/all> and press the button. With Node.js 20 or later:

```
git clone --depth 1 https://github.com/ogasurfproject-jpg/yoriai && cd yoriai
node pieces/remote.mjs 10 --any               ten pieces, drawn on your computer from all pieces of all 240 answers
node pieces/remote.mjs 5 --of granite/F07     five pieces of one answer
```

The `yoriai` package on npm does the same from version 0.16.24 on: `npx yoriai pieces 10 --any`.

## You do not have to trust these files

Every block of numbers has a fingerprint, and the list of fingerprints was published first, in
[`records/pieces-2/council.json`](https://github.com/ogasurfproject-jpg/yoriai/tree/main/records/pieces-2) of the yoriai repository. Four kinds of machine wrote that list from the makers' files alone. The programs above
compare what they fetch from here with it, and stop when a bit is different. Whoever wants none of this writes the numbers of an answer again from the model's file, with `pieces/trace.mjs` there.

## The files

For each answer, such as `granite-4.2-3b-q4_k_m.F07`:

| File | What |
|---|---|
| `.plan.json` | the steps of the calculation, and where each table of numbers begins |
| `.leaves.bin` | 32 bytes for each piece: the SHA-256 of its result |
| `.numbers.0` (and `.1` where the answer is longer) | the numbers between the steps |
| `.words.json` | the question and the text of the tokens, for people |

[`.github/workflows/numbers.yml`](.github/workflows/numbers.yml) made them, on GitHub's machines and with GitHub's own key for this repository only. Each machine compared everything with the list before it put a file here.

The numbers were calculated with Ministral 3 3B (Mistral AI), Granite 4.2 3B (IBM), Qwen3 4B (Alibaba) and Gemma 4 E2B (Google), each under its maker's licence, from the questions of
[following 60](https://github.com/ogasurfproject-jpg/yoriai/tree/main/datasets/following-60-en) (CC BY 4.0). The programs here are under the Apache License 2.0. Yakumo Co., Ltd.
