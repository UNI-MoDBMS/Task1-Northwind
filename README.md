# Modern Database Management Systems: SQL Laboratory Works

This repository is a **GitHub Template Repository** for the course *Modern Database Management Systems* (second-year bachelor students of Applied Mathematics, Yuriy Fedkovych Chernivtsi National University). It contains three consecutive SQL laboratory works, the Northwind sample database, and an optional set of extra challenges.

Technology stack: Microsoft SQL Server, Transact-SQL, SQL Server Management Studio (SSMS), Git, GitHub, Python, NumPy, and Jupyter Notebook.

## Language policy

**English is the only permitted language throughout this repository and in all student submissions.** This applies to documentation, exercise descriptions, SQL comments, identifiers, notebook content, reports, commit messages, pull request descriptions, and any other student-created artifact, including AI usage disclosures.

Third-party sample files, such as the Northwind script, keep their original text, data values, and upstream copyright notices unchanged.

## Repository structure

```text
Task1-Northwind/
├── README.md                       <- this file: overview and student workflow
├── .gitignore
├── database/
│   ├── README.md
│   └── northwind/
│       ├── instnwnd.sql            <- official Northwind creation script (unmodified)
│       ├── LICENSE.txt             <- upstream MIT license and Microsoft copyright
│       └── README.md               <- provenance, SSMS deployment, warnings
├── lab01-select/
│   ├── README.md                   <- Lab 01 instructions and assessment
│   └── solution.sql                <- your solution template (TODO sections)
├── lab02-joins-aggregation/
│   ├── README.md                   <- Lab 02 instructions and assessment
│   ├── solution.sql                <- your solution template (L02-01 to L02-05)
│   └── energy-monitoring/          <- mini-case for L02-06
│       ├── README.md
│       ├── meters.csv
│       ├── readings.csv
│       ├── setup.sql               <- creates the separate EnergyMonitoring database
│       ├── report.sql              <- your solution template (L02-06)
│       └── verification.ipynb      <- NumPy verification notebook scaffold
├── lab03-subqueries/
│   ├── README.md                   <- Lab 03 instructions and assessment
│   ├── solution.sql                <- your solution template (L03-01 to L03-05)
│   └── comparison.md               <- template for subquery vs JOIN comparison
└── extra-challenges/
    └── README.md                   <- optional exercises by topic and difficulty
```

## Laboratory works

| Lab | Topic | Duration | Maximum grade | Folder |
|---|---|---|---|---|
| Lab 01 | Single-table SELECT queries | 2 academic hours | 3 points | [lab01-select/](lab01-select/) |
| Lab 02 | Multi-table queries and aggregation, including the energy mini-case | 4 academic hours | 3 points | [lab02-joins-aggregation/](lab02-joins-aggregation/) |
| Lab 03 | SQL subqueries | 2 academic hours | 3 points | [lab03-subqueries/](lab03-subqueries/) |

Each laboratory README defines the exercises, the expected output columns, the assessment criteria, and the submission artifacts.

## Student workflow

Follow these steps for each laboratory work.

1. **Create your personal repository.** Open this repository on GitHub and click **Use this template > Create a new repository**. Choose a clear name, for example `Northwind-<your-surname>`.
2. **Make the repository private** and give read access to your instructor, where the university's GitHub policy permits. Keep your solutions private until the course is finished.
3. **Clone your repository** to your computer:

   ```bash
   git clone https://github.com/<your-account>/<your-repository>.git
   cd <your-repository>
   ```

4. **Deploy the Northwind database** in an isolated local SQL Server instance by following [database/northwind/README.md](database/northwind/README.md). Run the script only in a dedicated, empty `Northwind` database, because it drops and recreates objects.
5. **Complete the laboratory work incrementally.** Write your queries in the `solution.sql` file (or the files named in the lab README). Run each query in SSMS, check its result, and keep only your own work in the file.
6. **Commit after each meaningful step** with an English commit message, for example:

   ```text
   Complete Lab 01 - Single-table SQL queries
   Complete Lab 02 - Joins and aggregation
   Complete Lab 03 - Subqueries
   ```

   Use short, specific messages in English. Avoid messages such as "update", "fix", or "asdf". Commit history is part of the assessment evidence.
7. **Push your commits** to your repository on GitHub:

   ```bash
   git add .
   git commit -m "Complete Lab 01 - Single-table SQL queries"
   git push origin main
   ```

8. **Submit the link to the completed revision in Moodle.** Copy the URL of the commit that contains your completed work (GitHub: open the commit, copy the address). Submit the link to the corresponding laboratory task in Moodle.

The primary submission artifacts are SQL scripts, reproducible query results, notebooks, and concise Markdown explanations. Word documents with screenshots of every query are **not** required.

## Assessment

Each laboratory work is worth a maximum of 3 points, split into three equally weighted criteria.

| Criterion | Points |
|---|---:|
| Correctness of implementation | 1 |
| Completeness and verification of results | 1 |
| Explanation of decisions during defense | 1 |
| **Total per laboratory work** | **3** |

For each criterion: **1 point** for complete and correct performance, **0.5 points** for partially demonstrated performance that can be verified, and **0 points** when the required result is absent or cannot be verified.

Each laboratory README repeats these criteria together with the expected submission artifacts.

## AI usage policy

Students may use AI tools to understand SQL syntax, debug queries, generate test cases, and compare alternative implementations.

- All AI-generated results must be independently verified in the database environment.
- Students must document every AI tool use in their laboratory work: the **tool name**, the **purpose**, the **affected part** of the work, and the **verification method**. Use the disclosure template in each laboratory README.
- All AI usage disclosures must be written in English.
- Students remain responsible for their solutions and must be able to explain them during the defense.

## Database and third-party material

- The Northwind sample database is the official Microsoft script `instnwnd.sql`, distributed under the MIT license. Source repository, commit revision, checksums, and license are recorded in [database/northwind/README.md](database/northwind/README.md). The upstream copyright notice is preserved in the script header and in [database/northwind/LICENSE.txt](database/northwind/LICENSE.txt).
- The energy monitoring dataset (`lab02-joins-aggregation/energy-monitoring/meters.csv`, `readings.csv`) is an educational dataset created for this course. It contains no real personal data.
- The repository contains no credentials, secrets, binary database backups, or completed student solutions.

## Status for instructors

- Template configuration: this repository is intended to be used with GitHub **Use this template**. Keep the repository marked as a template in its settings.
- Runtime verification of the T-SQL scripts against a live SQL Server instance is **pending**. Static checks (structure, links, notebook validity, data consistency, and the schema checks in the exercises) were performed when this repository was prepared. See [database/northwind/README.md](database/northwind/README.md#validation-status).
