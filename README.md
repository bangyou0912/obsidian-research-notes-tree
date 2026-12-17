<h1 align="center">Research Notes Tree</h1>

<p align="center">Map your research as a decision tree in <a href="https://obsidian.md">Obsidian</a>, one note per node.</p>

<p align="center">
  <a href="https://github.com/bangyou0912/obsidian-research-notes-tree/releases/latest"><img src="https://img.shields.io/github/v/release/bangyou0912/obsidian-research-notes-tree?label=release" alt="Latest release"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/bangyou0912/obsidian-research-notes-tree" alt="MIT license"></a>
  <a href="https://community.obsidian.md/plugins/thesis-tree"><img src="https://img.shields.io/badge/Obsidian-community%20plugin-7c3aed" alt="Obsidian community plugin"></a>
</p>

<p align="center">
  <a href="#installation">Installation</a> ·
  <a href="#getting-started">Getting started</a> ·
  <a href="#usage">Usage</a> ·
  <a href="#ai-field-extraction-optional">AI field extraction</a> ·
  <a href="#language">Language</a> ·
  <a href="#privacy-and-disclosures">Privacy</a>
</p>

![The tree on the left and the detail panel of the selected node on the right](docs/screenshot.png)

## Overview

Research is often drawn as a loop: Motivation → Constraints → Objective → Method → Analysis, and back to the start when something fails. Research Notes Tree takes a different view. Research is a tree: the Motivation is the root, and Constraints, Objectives, Methods, and Experiments grow from it. When an approach fails, you step back one level and try another branch. Decisions you have already settled stay in place, and the abandoned branch stays on the tree as a record of what you tried and why it did not work.

Every node is a plain Markdown note, and the tree structure lives in each note's frontmatter. Your notes remain fully usable without the plugin.

> [!NOTE]
> The interface is available in English and Traditional Chinese. See [Language](#language).

## Features

- **Five node types** that mirror how a research project is argued: Motivation, Constraint, Objective, Method, and Experiment.
- **Four statuses** per node: exploring, main line, validated, and abandoned. Abandoning a node requires a reason, so negative results are never lost.
- **Interactive canvas** with pan, zoom, search, drag-to-reparent, collapsible subtrees, and full keyboard navigation.
- **Next steps**: give any node one concrete next action and see them all in a single list, main line first.
- **Weekly progress report** generated from the tree by fixed rules, without AI, ready for your advisor meeting.
- **Paper outline export** that assembles the paragraphs you drafted in each node into Introduction, Problem Setting, Method, Experiments, and Negative Results.
- **Multiple projects**, one tree per subfolder.
- **English and Traditional Chinese interface**, switchable in settings.
- **Optional AI field extraction** that fills in frontmatter fields from what you wrote, using your own Claude Code, Codex, or any OpenAI-compatible API.

## Installation

Requires Obsidian 1.4 or later on desktop. Mobile is not supported.

### From Obsidian (recommended)

1. Open **Settings → Community plugins** and select **Browse**.
2. Search for **Research Notes Tree**.
3. Select **Install**, then **Enable**.

You can also install it from the [plugin page](https://community.obsidian.md/plugins/thesis-tree) in the Obsidian Community directory.

### With BRAT

[BRAT](https://github.com/TfTHacker/obsidian42-brat) installs the plugin straight from this repository and keeps it up to date. In BRAT, add a beta plugin and enter this repository:

```
bangyou0912/obsidian-research-notes-tree
```

### With the install script

Close Obsidian, run one of the commands below, then open Obsidian again.

macOS and Linux:

```bash
curl -fsSL https://raw.githubusercontent.com/bangyou0912/obsidian-research-notes-tree/main/install.sh | bash
```

Windows (PowerShell):

```powershell
irm https://raw.githubusercontent.com/bangyou0912/obsidian-research-notes-tree/main/install.ps1 | iex
```

The script finds your vault (and asks which one if you have several), downloads the latest release into `.obsidian/plugins/thesis-tree/`, and marks the plugin as enabled. Run it again to update; your settings are kept. You can read [install.sh](install.sh) and [install.ps1](install.ps1) before running them.

### Manually

1. Download `main.js`, `manifest.json`, and `styles.css` from the [latest release](https://github.com/bangyou0912/obsidian-research-notes-tree/releases/latest).
2. Put them in `<your vault>/.obsidian/plugins/thesis-tree/`.
3. Restart Obsidian and enable **Research Notes Tree** under **Settings → Community plugins**.

### Upgrading from 0.4.2 or earlier

Before 0.4.3 the plugin was called Research Tree and its ID was `research-tree`. The ID is now `thesis-tree`.

1. Install the current version using any method above.
2. Move `data.json` from `.obsidian/plugins/research-tree/` to `.obsidian/plugins/thesis-tree/`.
3. Delete the old `research-tree` folder and enable the plugin again.

Your notes are not affected.

> [!WARNING]
> Remove the old `research-tree` folder rather than updating it in place. An unrelated community plugin now uses the ID `research-tree`, so Obsidian may offer that plugin as an "update" for the old folder.

## Getting started

1. Select the Research Notes Tree icon in the left ribbon, or run **Open research tree** from the command palette.
2. To explore first, run **Create sample tree**. It creates ten fictional nodes in `Research Tree/Sample/`. Delete that folder when you are done.
3. To start your own topic, open the project menu at the left of the toolbar, choose **+ New project…**, then select **+ Motivation**.

## Usage

### Projects

Each subfolder of the tree folder (`Research Tree/` by default, configurable in settings) is one project: a thesis topic, a course project, or a paper you want to take apart. Use the menu at the left of the toolbar to switch between them. **All projects** draws every tree together.

### Node types

| Type | Question it answers | Can contain |
|---|---|---|
| Motivation | What problem are you solving, and why is it a real problem? | Constraint |
| Constraint | Under what limits must the problem be solved? | Objective |
| Objective | Which metric do you measure, in which direction, and against which baseline? | Method |
| Method | What is the core idea, and why should it work? | Method (sub-components) or Experiment |
| Experiment | What was the setup, what was the result, and does it support the hypothesis? | — |

### Statuses

| Status | Meaning |
|---|---|
| Exploring | The default. |
| Main line ★ | The path you have chosen to follow. Ancestors that are still exploring become main line too. |
| Validated ✓ | Supported by experimental results. |
| Abandoned ✗ | Requires a one-line reason. The node and its descendants are greyed out but stay on the tree. |

### Working with the tree

The tree grows from left to right. Nodes in progress come first: the main line, then branches with an open next step or a main-line experiment below them, then the rest still exploring, then validated results, and abandoned branches at the bottom. Within a group, the most recently dated nodes sit on top, so the branch being worked on now comes first. A button at the top right of the canvas switches to a top-to-bottom layout.

| Action | Mouse | Keyboard |
|---|---|---|
| Inspect a node's fields, status, and sources | Click the node to open the detail panel | Arrow keys move the selection |
| Open the note | Double-click the node, or use **Open note** in the detail panel | `Enter` |
| Add a child node | Hover the node and select **+** on its edge, or use the context menu | `Tab` |
| Change status or abandon | The four buttons at the top of the detail panel, or the context menu | |
| Set the next step | The **Next step** field in the detail panel, or the context menu | |
| Collapse or expand a subtree | Hover the node and select the collapse button; select **+N** to expand | `Space` |
| Rename | Context menu → **Rename** (links to the note are updated) | `F2` |
| Delete | Context menu → **Delete** (children are moved to the trash too) | `Delete` |
| Search | The search box in the toolbar; `Enter` jumps to the next match | `/` |
| Hide abandoned branches | The eye icon in the toolbar | |
| Change parent | Drag the node onto another node (rejected if the types do not fit) | |
| Adjust position only | Drag the node to an empty area; its subtree moves with it | |
| Attach a source | Drag a PDF or note from the file explorer onto the node | |
| Pan | Drag an empty area, or scroll | |
| Zoom | The buttons at the top right, `Cmd`/`Ctrl` + scroll, or pinch | |
| Clear selection, close pop-ups, clear search | Click an empty area | `Esc` |

The orange dot at the top right of a node shows what is missing: solid means the note is still empty, hollow means it has content but lacks required fields. The detail panel lists which ones. The **?** button on the canvas opens the full legend.

### Daily workflow

**Next steps.** Give any node a single concrete next action. It appears on the last line of the node card. The **Next steps** button in the toolbar lists every next step in the tree, main line first; select one to jump to its node.

**Before a meeting.** **⋯ → Generate weekly progress** creates a dated note in `<project>/Progress/` with the current main line, experiment results from the last seven days, status changes (with the reason for anything abandoned), new nodes, all next steps, and a blank section for questions to raise. The number of days is configurable. The report is built by fixed rules and never calls an AI service.

**Writing the paper.** Every node note has a `## Paper paragraph` section where you can park sentences as they occur to you. **⋯ → Export paper outline** walks the main line and assembles those paragraphs into an outline with Introduction, Problem Setting, Method, Experiments, and Negative Results, saved to `<project>/Export/`. Nodes without a paragraph are listed with their key fields and marked as to be written.

## AI field extraction (optional)

Write the note in your own words, and the plugin asks an AI service to extract the key points into frontmatter fields, such as `metric`, `direction`, and `baseline` for an Objective, or `result` and `verdict` for an Experiment. Fields the note does not cover are left empty, and values you entered yourself are never overwritten.

- **One node:** context menu → **AI field extraction**.
- **Whole tree:** the **AI field extraction** button in the toolbar. Only nodes that have content but lack required fields are processed.

Choose a backend under **Settings → Research Notes Tree → AI service**:

| Backend | Requirements | Billing |
|---|---|---|
| Claude Code (default) | [Claude Code](https://claude.com/claude-code) installed and signed in on this computer | Your Claude subscription; no API key needed |
| Codex | [Codex CLI](https://developers.openai.com/codex/cli) installed and signed in on this computer | Your ChatGPT plan, or the OpenAI API key configured in Codex |
| OpenAI-compatible API | An API URL and model name; most services also need an API key | Billed by that service; local models are free |

If none is configured, only this feature is unavailable. Everything else works without it.

### Claude Code and Codex

The plugin runs the `claude` or `codex` command installed on your computer. If it cannot find the command, enter the full path in settings:

- **macOS and Linux:** run `which claude` or `which codex` in a terminal and paste the result. Claude Code is usually at `~/.local/bin/claude`.
- **Windows, native Claude Code installer:** usually `C:\Users\<you>\.local\bin\claude.exe`.
- **Windows, installed with npm:** usually `C:\Users\<you>\AppData\Roaming\npm\claude.cmd` (`codex.cmd` for Codex).

On Windows the CLI must be installed in Windows itself. Obsidian cannot reach a CLI installed inside WSL.

When Codex is used, the plugin turns off its shell, web search, and other tools, and does not load the MCP servers, plugins, or custom model providers from your Codex `config.toml`. Only your login is kept. This prevents text pasted into a note from instructing Codex to do something else. To use a custom model provider, choose **OpenAI-compatible API** instead.

### OpenAI-compatible API

Any service that implements the OpenAI chat completions format works, for example:

| Service | API URL |
|---|---|
| OpenAI | `https://api.openai.com/v1` |
| Gemini | `https://generativelanguage.googleapis.com/v1beta/openai` |
| OpenRouter | `https://openrouter.ai/api/v1` |
| Ollama (local) | `http://localhost:11434/v1` (no API key) |

> [!WARNING]
> The API key is stored in plain text in `.obsidian/plugins/thesis-tree/data.json`. Keep this in mind if you sync or share your vault.

## Language

Choose the interface language under **Settings → Research Notes Tree → Interface language**:

- **Follow Obsidian** (default for new installs): Traditional Chinese when Obsidian itself is set to Chinese, English otherwise.
- **繁體中文** or **English**: always use that language.

The change applies immediately, including command names and any open tree.

Switching language never renames or rewrites anything in your vault:

- Existing folders and notes keep their names. The names in this README are the English ones; with the Chinese interface the defaults are `研究樹/`, `範例/`, `進度/`, and `匯出/`.
- New notes, the sample tree, progress reports, and paper outlines are written in the language that is active when they are created.
- Both `## Paper paragraph` and `## 論文段落` are recognized when the paper outline is exported, so a tree that mixes the two still exports completely.
- AI field extraction writes each field in the language of the note itself.

If you installed the plugin before 0.5.0, it stays in Traditional Chinese until you change this setting.

## Where your data lives

- **Nodes:** notes with a `type` property inside the tree folder.
- **Structure and status:** the `type`, `parent`, `status`, `reason`, `sources`, `next`, and `status_date` properties of each note.
- **Layout and settings:** manually adjusted positions, collapsed state, the current project, and settings (including the API key) are stored in `.obsidian/plugins/thesis-tree/data.json`.

```yaml
---
type: method
parent: "[[Reduce LLC miss rate]]"
status: abandoned
reason: "Access pattern is irregular, so prefetching rarely guesses right"
status_date: 2026-11-30
sources:
  - "[[some-paper.pdf]]"
---
```

## Privacy and disclosures

The plugin makes no network requests and touches nothing outside your vault unless you run the optional AI field extraction feature. There is no telemetry.

**Network use.** When you run AI field extraction, the content of the selected note, plus the titles and fields of its ancestor nodes, is sent to the backend you chose in settings:

- Claude Code CLI: sent through your local `claude` command to Anthropic.
- Codex CLI: sent through your local `codex` command to OpenAI.
- OpenAI-compatible API: sent to the API URL you entered, for example OpenAI, Gemini, or OpenRouter. With a local Ollama server, nothing leaves your computer.

Consider this before using the feature on unpublished research.

**Running local programs.** For the Claude Code and Codex backends, the plugin starts the `claude` or `codex` executable already installed on your computer. It never installs or updates anything.

**Files outside the vault.** Only for AI field extraction:

- To locate the `claude` or `codex` executable, the plugin checks the path you set in settings, the usual install locations in your home directory (such as `~/.local/bin`), and the folders in `PATH`. It only checks whether the file exists.
- It writes short-lived temporary files (a system prompt, a JSON schema, and the reply) to the system temp folder and deletes them afterwards. The CLI runs with a temp folder as its working directory so that it cannot see your files.

**Payment and accounts.** The plugin is free. AI field extraction needs your own Claude subscription, ChatGPT plan, or API key for the service you choose. A local model needs neither.

## Known limitations

- Desktop only.
- AI field extraction has been tested on macOS with Claude Code and Codex. Windows, Linux, and the individual OpenAI-compatible services follow their documentation but have not each been verified. Please report any error message you see.
- Dragging a source onto a node relies on an undocumented Obsidian API and may stop working after an Obsidian update.
- The weekly progress report uses `status_date` to tell when a status changed. Statuses changed before 0.3.0, or edited directly in frontmatter, have no date and do not appear under status changes.
- There is no undo. Deleted notes go to the system trash and can be restored from there.

## Feedback and contributing

This is an early release, and feedback is very welcome. Please open an [issue](https://github.com/bangyou0912/obsidian-research-notes-tree/issues) for bug reports and suggestions. Two things are especially helpful to hear: whether the five node types fit your research, and which interactions slowed you down.

The plugin has no build step: `main.js` is the source. To try a change, edit the file in your vault's plugin folder and reload Obsidian.

## License

[MIT](LICENSE)
