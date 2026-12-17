# CareConsole mockups

Clickable, self-contained HTML mockups of a Home Telehealth care-coordination workflow.
All patients and data are **synthetic**; nothing connects to a real system.

| Page | What it shows |
|---|---|
| `va-desktop.html` | A simulated VA Windows workstation behind a Windows-style lock screen. A browser window runs the CareConsole pages. Two EHR windows open from the taskbar: **CPRS** (create a progress note, paste text with 80-column wrap, save unsigned or sign) and a **PowerChart** look-alike for Oracle Health sites (Documentation > + Add, rich-text note, Save as In Progress or Sign/Submit). |
| `worklist.html` | CareConsole Work List for nine sample patients, with expandable history (7/14/30 days), assess/acknowledge, filters, header menus, and the **Copy To CPRS** dialog that builds the CPRS report text. |
| `patient-analysis.html` | Patient Analysis page (MONITOR > Patient Analysis Page): risk levels, trend, monthly summary, 6-month charts, events, DMP responses, and a BLUF + SBAR note (**Compile note**) that can be copied as 80-column plain text for CPRS. |
| `aiabe-evaluator.html` | **Ai Abe Note Evaluation** testing tool for raters. Opens from the VA desktop, or on its own at https://bborne12.github.io/careconsole-mockups/aiabe-evaluator.html |
| `aiabe-results.html` | **Ai Abe Results** analysis page for the submitted scores. Opens from the VA desktop, or on its own at https://bborne12.github.io/careconsole-mockups/aiabe-results.html |

**Ai Abe score storage:** the evaluator saves submissions to the `aiabe_submissions` table in the **classclaim** Supabase project, and the results page reads them from there. No GitHub account is needed for raters. Table setup and access rules: [supabase/aiabe_submissions.sql](supabase/aiabe_submissions.sql). To move to another Supabase project, run that SQL there and change `SUPABASE_URL` and `SUPABASE_KEY` at the top of the script in both pages.

**Guideline passage viewer:** in the evaluator, passage headings from the VA/DoD guidelines open [guideline-viewer.html](guideline-viewer.html), which shows the cited page and highlights and circles the passage. It uses copies of the VA/DoD PDFs in `guidelines/` and PDF.js (Apache 2.0) in `vendor/pdfjs/`. The AHA heart failure guideline is copyrighted, so it is not copied here; its passages link to the cited page on the publisher site.

"Today" is simulated as **June 29, 2026**, the date of the latest sample readings (Jan 1 - Jun 29, 2026).

## Running

Open `index.html` (or `va-desktop.html`) in a browser. Each page is a single file with its data, images and font built in.
The VA desktop loads the other two pages in its browser window, so keep the three files in the same folder.
Notes, assessments and settings are kept in the browser's local storage.

## Sample patients

| Program | Improving | No change | Worsening |
|---|---|---|---|
| Hypertension | Kyle Bennett | Robert Hale | David Moreno |
| Heart Failure | Brad Foster | Phil Dawson | Miles Carter |
| MOVE! Weight Management | Sarah Collins | Bob Turner | Michelle Reyes |
