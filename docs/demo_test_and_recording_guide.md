# DeepSeek V4 TEA Demo: Test And Recording Guide

This guide is for recording a short product-style demo of the DeepSeek V4 animation workflow. It keeps the focus on what the viewer sees: one command goes in, an explanatory animation comes out.

## What This Demo Shows

The demo uses TheoremExplainAgent to generate a Manim animation explaining DeepSeek V4 Pro. The research context is already prepared in the script, so the model can focus on planning scenes, writing animation code, fixing render errors, and producing the final video.

The main point to show is:

```text
DeepSeek V4 Pro + TEA -> scene planning -> animation code -> self-repair -> final video preview
```

## Before Recording

Make sure the environment is ready:

```bash
bash scripts/setup_uv_env.sh
```

Create `.env` from `.env.template` and fill in your DeepSeek API key:

```bash
cp .env.template .env
```

Then edit `.env` and set:

```bash
DEEPSEEK_API_KEY="your_key_here"
```

Do not show the `.env` file in the recording.

## Run The Demo

From the repository root, run:

```bash
bash scripts/run_deepseek_v4_principles_demo.sh
```

The script will:

- check the local environment
- test DeepSeek V4 Pro API access
- generate a 3-scene outline
- generate and repair Manim code scene by scene
- render scene videos
- combine the final video
- create `preview.html`

The run can take a while. It is normal to see retries while Manim errors are being fixed by the model.

## Check Progress

Check whether it is still running:

```bash
pgrep -af 'run_deepseek|generate_video|manim|deepseek_v4'
```

Check which scenes have rendered:

```bash
find output/deepseek_v4_principles_demo/deepseek_v4_technical_principles \
  -maxdepth 3 -type f -name 'succ_rendered.txt' -print
```

Check whether the final video exists:

```bash
find output/deepseek_v4_principles_demo/deepseek_v4_technical_principles \
  -type f -name '*combined.mp4' -print
```

Check the latest error if a scene is still retrying:

```bash
find output/deepseek_v4_principles_demo/deepseek_v4_technical_principles \
  -type f -name '*error.log' -print | sort | tail -n 1
```

Then inspect it:

```bash
tail -n 120 path/to/latest_error.log
```

## Success Criteria

A successful run should produce:

```text
output/deepseek_v4_principles_demo/preview.html
output/deepseek_v4_principles_demo/deepseek_v4_technical_principles/deepseek_v4_technical_principles_combined.mp4
output/deepseek_v4_principles_demo/deepseek_v4_technical_principles/deepseek_v4_technical_principles_combined.srt
```

And these scene markers:

```text
scene1/succ_rendered.txt
scene2/succ_rendered.txt
scene3/succ_rendered.txt
```

Open the preview page:

```bash
open output/deepseek_v4_principles_demo/preview.html
```

## Recording Storyboard

### 1. Opening: The Goal

Show the repository and say that the goal is to generate an explanatory animation about DeepSeek V4 Pro from one command.

Keep this part short. The viewer only needs to know:

- this is TEA
- the model is DeepSeek V4 Pro
- the final output is an animation preview

### 2. Show The Prepared Script

Briefly open:

```text
scripts/run_deepseek_v4_principles_demo.sh
```

Point out that the script already contains the topic and researched context. Do not spend time explaining every source or every environment variable.

### 3. Run The Command

Run:

```bash
bash scripts/run_deepseek_v4_principles_demo.sh
```

Show the early checks:

- local environment check
- DeepSeek API check
- model names
- scene outline generation

This is the moment where viewers understand the workflow is automatic.

### 4. Show The Agent Working

Let the terminal show a few meaningful lines:

- generating scene outline
- generating implementation plans
- rendering scenes
- retrying after a Manim error

Explain simply: the model writes animation code, Manim tests it, and TEA asks the model to fix errors until the scene renders.

Avoid going deep into stack traces.

### 5. Show Progress Files

Run:

```bash
find output/deepseek_v4_principles_demo/deepseek_v4_technical_principles \
  -maxdepth 3 -type f -name 'succ_rendered.txt' -print
```

Use this to show that scenes complete one by one.

### 6. Open The Preview

When the run finishes, open:

```bash
open output/deepseek_v4_principles_demo/preview.html
```

Show the generated animation playing in the browser.

This should be the main payoff of the video.

### 7. Closing

End with the final idea:

The demo is not just asking a model to explain something in text. It asks the model to plan an explanation, turn it into animation code, debug rendering failures, and produce a watchable video.

Keep the close short and visual: terminal on one side, generated animation on the other.

