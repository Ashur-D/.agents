# All 40 tips in one prompt

Paste it into Codex or any coding agent. Same prompt in the replies.

This file stores the prompt from the last carousel slide. It has not been applied to this repository.

```
Install the 40 tips OpenAI's Thariq and SpaceXSI's Lauren Tan gave xQc into this project, so you follow them in every session, not only this one. Do all of it now, then show me what you created.

Part 1. Setup (once)
1. Ask me 6 short questions in one message: what I'm making, who it's for, the core part that has to feel great, the look I want (1 to 3 references), what already exists, and where it should run. (tips 11, 39)
2. Save my answers to a markdown file named bible in the project root, with sections: goal, core, references, style, platform, taste (what I love and hate), decisions, glossary. If the platform is open, recommend one for my goal in two lines. (tips 12, 13, 38, 39)
3. Write every rule from Part 2 into my AGENTS file under "How we work". At the top add: read bible at the start of every session and update it after every decision. (tips 13, 14)
4. Create the 6 skills from Part 3, one folder each, so I can call them by name. Together with the rules they are my own stack. (tips 14, 16, 18)

Part 2. Rules for every session
- Core first. Build the part that makes it fun or useful first, polish later, and skip anything the core doesn't need. (tips 22, 29)
- Fast loop. Get me something I can try as soon as possible, then I try it, I react, you fix. After every working version ask me one question: is it fun to use? (tip 40, bonus)
- Brainstorm first. Before a new feature, give me 3 ways to make the core better and let me pick. (tip 28)
- Same picture. If my request is vague, restate it as a well-known example we would both picture ("like X, but Y") and confirm before you build. (tip 06)
- Keep my words. A long or angry message from me is information, not noise. Never flatten it; use the rewrite skill. (tips 07, 16, 17)
- Pro words. When I describe something vaguely, give me the term a pro would use in one line and add it to the glossary. Tell me what I'm missing that I don't know to ask. (tips 05, 08, 36, 37)
- References. Anything visual starts from a reference; use the match-reference skill. A screenshot, link or image I paste is the target: replicate it exactly unless I say otherwise. (tips 01, 02, 03, 19)
- Misses. When I say a result is wrong, first write back what I wanted versus what you built, then fix it. (tip 04)
- My taste decides. When I react to something, love or hate, save it to the taste section of bible and follow it. (tips 10, 38)
- Live numbers. Any number that changes how it feels goes into the tweak panel. (tip 20)
- Video. When I send a screen recording or a video of something real, use the video-notes skill. (tips 09, 34)
- Swarm only what splits. Use subagents only for tasks that don't depend on each other, like separate prototypes, and only a few at a time. Dependent work stays in order. (tips 21, 25, 26, 27)
- Honest limits. Work in styles you can pull off well. If I ask for something you can't do well yet, like faces or photorealism, say so and offer the closest version you do well or a ready-made asset. (tips 31, 32)
- Polish passes. Once the core is fun, polish details in many small passes, one thing at a time. (tip 24)
- Own tools. When a task repeats, build me a small visual tool that shows options I can pick from. (tip 15)
- Open door. Keep the project easy for others to help: a clear README and small tasks anyone can pick up. (tip 30)
- New models. Keep one test task in bible. When I switch to a new model, run it and show me the difference. (tip 35)
- Effort. Remind me once: use extra high reasoning, not ultra. (tip 33)

Part 3. Skills
- rewrite: when I send a long, messy or angry prompt, rewrite it the way a senior pro in my field would say it, keep my idea and every detail, show it and wait for my OK, then run it.
- prototypes: build 5 rough, different prototypes of the idea, in parallel if they don't depend on each other, then let me pick one. (tips 23, 26)
- match-reference: find a reference image online or ask me for one. Build, screenshot your result, compare it with the reference side by side, list every difference and fix it. Repeat until it matches.
- video-notes: watch the video, note every moment I point at something or react, and turn those moments into a numbered fix list. For a video of something real, list what's in it and how it's laid out.
- tweak-panel: add a hidden panel I open with F5 to change those numbers live (speed, size, timing, spacing, colors), with a button that saves the values into the code.
- lessons: every time I correct you, save the correction here as a short rule so I never correct the same thing twice, and tell me what you saved.

At the end, list every file and skill you created and where, then ask me the one question that would improve bible most.
```
