# Research Notes Tree

把研究過程畫成一棵樹的 Obsidian plugin。

*An Obsidian plugin that draws your research as a tree (Motivation → Constraint → Objective → Method → Experiment), one note per node. The interface is in Traditional Chinese only.*

![研究樹畫面：左邊是樹，右邊是節點的詳情面板](docs/screenshot.png)

做研究常被畫成一個循環：Motivation → Constraints → Objective → Method → Analyze，走不通就回頭改 Motivation。這個工具採用另一種看法：研究是一棵樹，Motivation 是根，往下長出 Constraint、Objective、Method、Experiment。走不通時只退回上一層換一條路，上面已經確認的決定不用推翻，走不通的分支也留著當紀錄。

每個節點就是一份 Markdown 筆記，樹的結構存在筆記的 frontmatter 裡。就算不用這個 plugin，筆記也都還在。

## 安裝

> 外掛現在叫 Research Notes Tree，ID 是 `thesis-tree`（0.4.2 以前叫 Research Tree，ID 是 `research-tree`）。從舊版升級的話，外掛資料夾會變成 `.obsidian/plugins/thesis-tree/`：把舊資料夾 `research-tree/` 裡的 `data.json` 搬過去，再刪掉舊資料夾並重新啟用外掛。筆記不受影響。

需要桌面版 Obsidian 1.4 以上（不支援手機版）。

### 用 BRAT（會自動更新）

[BRAT](https://github.com/TfTHacker/obsidian42-brat) 裝好後，Research Notes Tree 有新版會自動更新。BRAT 需要 Obsidian 1.11.4 以上。

1. 在 Obsidian 的設定 → 第三方外掛程式，搜尋並安裝、啟用 BRAT。
2. 執行下面的指令，Obsidian 會跳出 BRAT 的視窗，網址已經填好，按「Add plugin」。

   macOS：

   ```bash
   open "obsidian://brat?plugin=bangyou0912/obsidian-research-notes-tree"
   ```

   Linux：

   ```bash
   xdg-open "obsidian://brat?plugin=bangyou0912/obsidian-research-notes-tree"
   ```

   Windows（PowerShell）：

   ```powershell
   start "obsidian://brat?plugin=bangyou0912/obsidian-research-notes-tree"
   ```

3. 到設定 → 第三方外掛程式，啟用 Research Notes Tree。

### 一行指令安裝（不會自動更新）

先關掉 Obsidian，在終端機貼上一行指令，再打開 Obsidian 就裝好了。

**macOS／Linux**

```bash
curl -fsSL https://raw.githubusercontent.com/bangyou0912/obsidian-research-notes-tree/main/install.sh | bash
```

**Windows（PowerShell）**

```powershell
irm https://raw.githubusercontent.com/bangyou0912/obsidian-research-notes-tree/main/install.ps1 | iex
```

- 指令會自己找到你的 vault；有好幾個 vault 時會問你要裝到哪一個。
- 如果這個 vault 從來沒開過社群外掛，打開 Obsidian 後到設定 → 第三方外掛程式，開啟社群外掛。
- 要更新就再執行一次同樣的指令，你的設定會保留。
- 指令做的事：下載最新版的三個檔案到 vault 的 `.obsidian/plugins/thesis-tree/`，並把外掛標成已啟用。內容可以先看 [install.sh](install.sh)、[install.ps1](install.ps1)。

<details>
<summary>不想執行指令：手動安裝</summary>

1. 到 [Releases](https://github.com/bangyou0912/obsidian-research-notes-tree/releases/latest) 下載 `main.js`、`manifest.json`、`styles.css`。
2. 放進 vault 的 `.obsidian/plugins/thesis-tree/`（資料夾自己建）。
3. 重新啟動 Obsidian，到設定 → 第三方外掛程式，啟用 Research Notes Tree。

</details>

## 開始使用

1. 點左側功能列的網路狀圖示，或在指令面板執行「開啟研究樹」。
2. 第一次用可以先執行「建立範例樹」，會在 `研究樹/範例/` 建立 10 個虛構的節點，試完整個資料夾刪掉即可。
3. 要開始自己的題目，在工具列左邊的專案選單選「＋ 新增專案…」，再按「＋ Motivation」。

## 專案

`研究樹/` 底下的每個子資料夾是一個專案：論文題目、一門課的期末專題、一篇想拆解的 paper，各放一個。工具列左邊的選單用來切換，一次只看一棵樹。選「全部專案」會把所有樹畫在一起。

## 節點

| 類型 | 要回答的問題 | 底下可以放 |
|---|---|---|
| Motivation | 要解決什麼問題？為什麼這是真問題？ | Constraint |
| Constraint | 在什麼限制下解這個問題？ | Objective |
| Objective | 要量什麼 metric？越大還是越小越好？要贏過誰？ | Method |
| Method | 核心想法是什麼？為什麼它應該有效？ | Method（拆成子元件）或 Experiment |
| Experiment | 怎麼設定？結果是什麼？支持還是推翻假設？ | — |

每個節點有四種狀態：

- **探索中**：預設狀態。
- **主線** ★：目前選定要走的路。設為主線時，上面還在探索中的祖先會一併設為主線。
- **已驗證** ✓：有實驗結果支持。
- **已放棄** ✗：一定要寫一句原因。放棄的節點連同底下的子孫會變灰，但不會消失。

## 操作

樹由左往右長：主線永遠排在最上面一列，探索中的排在下面，放棄的沉到最底。畫布右上角可以切換成由上往下排。

| 動作 | 滑鼠 | 鍵盤 |
|---|---|---|
| 看節點的欄位、狀態、資源 | 點一下節點，右邊會出現詳情面板 | 方向鍵移動選取 |
| 開啟筆記 | 點兩下節點，或詳情面板的「開啟筆記」 | Enter |
| 新增子節點 | 游標移到節點上，按邊緣的「+」；或右鍵選單 | Tab |
| 改狀態、放棄 | 詳情面板上方的四顆按鈕；或右鍵選單 | |
| 寫下一步 | 詳情面板的「下一步」欄位；或右鍵 →「設定下一步」 | |
| 摺疊／展開子樹 | 游標移到節點上，按右下角的摺疊鈕；摺疊後按「+N」展開 | 空白鍵 |
| 重新命名 | 右鍵 →「重新命名」（連到它的連結會自動更新） | F2 |
| 刪除 | 右鍵 →「刪除」（子節點會一起移到垃圾桶） | Delete |
| 搜尋 | 工具列的搜尋框；Enter 跳到下一個符合的節點 | / |
| 隱藏已放棄的分支 | 工具列的眼睛圖示 | |
| 換 parent | 把節點拖到另一個節點上（類型不合會被拒絕） | |
| 只調整位置 | 把節點拖到空白處，底下的子樹會跟著移動 | |
| 掛資源 | 從檔案總管把 PDF 或筆記拖到節點上 | |
| 平移畫布 | 拖曳空白處，或直接滾動 | |
| 縮放 | 畫布右上角的按鈕，或 Cmd／Ctrl＋滾輪、觸控板捏合 | |
| 取消選取、關閉彈窗、清除搜尋 | 點空白處 | Esc |

節點右上角的橘點：實心代表筆記還是空的，空心代表有內容但還缺必填欄位（詳情面板會列出缺哪些）。畫布右上角的「?」有完整的圖例。

## 每天怎麼用

**下一步。** 每個節點可以寫一句「下一步」：接下來要做的一件具體的事。它會顯示在節點卡片的最下面一行。工具列的「下一步」按鈕會把整棵樹的下一步列成一張清單（主線優先），點一項就跳到那個節點。早上打開研究樹，先看這張清單。

**Meeting 前。** 工具列「⋯」→「產生本週進度」會在 `研究樹/<專案>/進度/` 建立一份當天日期的筆記，內容是：目前的主線、最近 7 天的實驗結果、狀態變更（放棄的會附原因）、新增的節點、所有的下一步，最後留一段「想跟老師討論的問題」讓你自己填。天數可以在設定裡改。這份摘要是照規則整理的，不會呼叫 AI。

**寫論文。** 每份節點筆記底下有「## 論文段落」，想到可以寫進論文的句子就先放在那裡。工具列「⋯」→「匯出論文大綱」會沿著主線，把這些段落組成一份有 Introduction、Problem Setting、Method、Experiments、Negative Results 的大綱，存到 `研究樹/<專案>/匯出/`。還沒寫段落的節點會列出欄位重點並標示待寫。

## AI 擷取欄位（選用）

你只要在筆記裡用自己的話寫，AI 會把重點擷取成 frontmatter 欄位，例如 Objective 的 `metric`、`direction`、`baseline`，或 Experiment 的 `result`、`verdict`。筆記沒寫到的欄位會留空，不會蓋掉你自己填的值。

- 單一節點：右鍵 →「AI 擷取欄位」。
- 整棵樹：工具列的「AI 擷取欄位」，只處理有內容但還缺必填欄位的節點。

到設定 → Research Notes Tree 的「AI 服務」選要用哪一個：

| AI 服務 | 需要什麼 | 費用算在哪 |
|---|---|---|
| Claude Code（預設） | 這台電腦裝好 [Claude Code](https://claude.com/claude-code) 並登入 | 你的 Claude 訂閱額度，不需要 API key |
| Codex | 這台電腦裝好 [Codex CLI](https://developers.openai.com/codex/cli) 並登入 | 你的 ChatGPT 方案額度，或你在 Codex 設定的 OpenAI API key |
| OpenAI 相容 API | API 網址、模型名稱，多數服務還要 API key | 該服務的計費；本機模型不用錢 |

三種都沒設定的話，只有這個功能不能用，其他功能不受影響。

**Claude Code 與 Codex**：plugin 會呼叫本機的 `claude` 或 `codex` 指令。找不到的話，在設定填入完整路徑：

- macOS／Linux：終端機執行 `which claude` 或 `which codex`，把印出來的路徑貼上。Claude Code 通常是 `~/.local/bin/claude`。
- Windows 原生安裝版的 Claude Code：通常是 `C:\Users\你的帳號\.local\bin\claude.exe`。
- Windows 用 npm 安裝：通常是 `C:\Users\你的帳號\AppData\Roaming\npm\claude.cmd`（Codex 是 `codex.cmd`）。

Windows 使用者注意：CLI 必須裝在 Windows 本身。裝在 WSL 裡的，Obsidian 呼叫不到。

用 Codex 時，plugin 會關掉它的 shell、網頁搜尋等工具，也不會載入你在 Codex 設定檔（`config.toml`）裡的 MCP 伺服器、外掛與自訂模型供應商，只保留登入。這是為了避免筆記裡貼進來的文字指使 Codex 去做別的事。要用自訂的模型供應商，請改選「OpenAI 相容 API」。

**OpenAI 相容 API**：任何支援 OpenAI chat completions 格式的服務都可以，例如：

| 服務 | API 網址 |
|---|---|
| OpenAI | `https://api.openai.com/v1` |
| Gemini | `https://generativelanguage.googleapis.com/v1beta/openai` |
| OpenRouter | `https://openrouter.ai/api/v1` |
| 本機 Ollama | `http://localhost:11434/v1`（不用 API key） |

API key 會以明文存在 vault 的 `.obsidian/plugins/thesis-tree/data.json`。vault 有同步或分享給別人時請留意。

**隱私**：執行 AI 擷取時，該節點的筆記內容，以及它上層節點的標題與欄位，會送到你選的 AI 服務（用本機模型就不會離開這台電腦）。不執行 AI 擷取就不會送出任何資料。還沒發表的研究內容請自行判斷要不要用。

## 資料存在哪裡

- 節點：`研究樹/` 資料夾（可在設定更改）裡，frontmatter 有 `type` 的筆記。
- 結構與狀態：筆記 frontmatter 的 `type`、`parent`、`status`、`reason`、`sources`、`next`（下一步）、`status_date`（最後一次改狀態的日期）。
- 手動調整過的節點位置、摺疊狀態、目前的專案與設定（含 API key）：`.obsidian/plugins/thesis-tree/data.json`。

```yaml
---
type: method
parent: "[[降低 LLC miss rate]]"
status: abandoned
reason: "存取樣式不規則，prefetch 幾乎猜不中"
status_date: 2026-11-30
sources:
  - "[[某篇論文.pdf]]"
---
```

## Network use and file access (disclosure)

The plugin makes no network requests and touches nothing outside your vault unless you run the optional "AI field extraction" feature. There is no telemetry.

**Network use.** When you run AI field extraction, the content of the selected note, plus the titles and fields of its ancestor nodes, is sent to the AI backend you chose in settings:

- Claude Code CLI: sent through your local `claude` command to Anthropic.
- Codex CLI: sent through your local `codex` command to OpenAI.
- OpenAI-compatible API: sent to the API URL you entered (for example OpenAI, Gemini, OpenRouter, or a local Ollama server, in which case nothing leaves your computer).

**Running local programs.** For the Claude Code and Codex backends the plugin starts the `claude` or `codex` executable already installed on your computer. It never installs or updates anything.

**Files outside the vault.** Only for AI field extraction:

- To locate the `claude` or `codex` executable, the plugin checks the path you set in settings, the usual install locations in your home directory (such as `~/.local/bin`), and the folders in `PATH`. It only checks whether the file exists.
- It writes short-lived temporary files (a system prompt, a JSON schema, and the reply) to the system temp folder and deletes them afterwards. The CLI runs with a temp folder as its working directory so that it cannot see your files.

**Payment and accounts.** The plugin is free. AI field extraction needs your own Claude subscription, ChatGPT plan, or API key for the service you choose; a local model needs neither.

## 已知限制

- 只支援桌面版，介面只有繁體中文。
- AI 擷取只在 macOS 上用 Claude Code 與 Codex 實際測過。Windows、Linux，以及各家 OpenAI 相容 API 是照文件寫的，沒有逐一跑過。遇到問題請把錯誤訊息回報給我。
- 「把資源拖到節點上」用到 Obsidian 的非公開 API，Obsidian 改版後可能失效。
- 「產生本週進度」靠 `status_date` 判斷狀態是哪一天改的。0.3.0 之前改的狀態，以及直接在 frontmatter 手改的狀態沒有這個日期，不會出現在「狀態變更」裡。
- 沒有復原（undo）。刪除的筆記在系統垃圾桶裡，可以手動救回。

## 回報問題

這是早期版本，歡迎到 [Issues](https://github.com/bangyou0912/obsidian-research-notes-tree/issues) 告訴我哪裡不好用，特別是：五種節點套不套得進你的研究、哪些操作讓你卡住。

## 授權

[MIT](LICENSE)
