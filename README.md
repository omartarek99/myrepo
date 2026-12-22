# Math review session pages – مدرسة معاذ بن جبل

Two single-file Arabic (RTL) websites inviting parents and students to the
mid-term math review sessions on Microsoft Teams, in a Qatari maroon-and-white
theme with a math-paper look.

| Page | File | Teams meeting |
|---|---|---|
| Grade 5 – الصف الخامس | `index.html` | grade 5 link |
| Grade 6 – الصف السادس | `grade6/index.html` | grade 6 link |

Each page is one self-contained HTML file (inline CSS and JavaScript, Google
Fonts only), so it can be uploaded anywhere as-is.

## What the pages do

- **Join button** opening the session's Microsoft Teams meeting.
- **Countdown** to the session (Doha time). It switches to "the session is live
  now" during the session and to a thank-you message afterwards.
- **Add to calendar** button (an `.ics` file with a 15-minute reminder), shown
  until the session ends.
- **Session details**, **guidance for parents** and the **parents' letter**.
- **"Are you ready?" checklist** for students.
- **Mental-math warm-up game** pitched at the page's grade (`<body data-grade>`):
  grade 6 adds larger numbers and order-of-operations questions. Answers can be
  typed in Arabic (٠-٩) or Western (0-9) digits; after three wrong tries the
  answer is shown.
- **Print layout** keeping the details, guidance and letter.
- Accessible to keyboard and screen-reader users, and respects "reduce motion".
- Asks search engines not to list the page (`noindex`), so the Teams link is
  only reachable by people who are given the page link.

## Editing

Make every change in `index.html`, then rebuild the grade 6 page:

```bash
./build-grade6.sh
```

The script copies `index.html` to `grade6/index.html`, switching the grade
wording, the warm-up level and the Teams link.

To move the session to another date or time, change all of these in
`index.html`:

- the date and time tags in the header and the "تفاصيل الجلسة" cards,
- the `og:description` meta tag,
- `start` and `end` in the script (`Date.UTC(...)`, in UTC: Doha is UTC+3),
- the time in the checklist ("قبل الساعة ٤:٠٠").

## Publishing

Upload the HTML file to any static host: GitHub Pages, Cloudflare Pages
(drag and drop, re-uploads keep the same link), Vercel, Netlify or Tiiny.host.
