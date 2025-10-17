# 🧮 Sakila Lab: Flattening Subqueries into Joins

This lab helps you practice converting **subqueries** into equivalent **JOIN** queries using the Sakila sample database.

You’ll use provided `.sql` files and Bash scripts to:
1. Run the original **subquery** versions (`sq1.sql` … `sq5.sql`)
2. Run your **flattened JOIN** versions (`jn1.sql` … `jn5.sql`)
3. Compare results **side-by-side** to verify equivalence

---

## 🗂️ Folder Structure
```
subqueries-to-joins/
├── sq1.sql … sq5.sql             # Instructor subquery versions
├── flattened/
│   ├── jn1.sql … jn5.sql         # Your flattened JOIN solutions
├── results/                      # Output directory for .txt results
├── run_subqueries.sh             # Runs sq*.sql and saves results
├── run_joins.sh                  # Runs jn*.sql and saves results
├── compare_results.sh            # Compares sq*.result.txt vs jn*.result.txt
└── install_diffutils.sh          # Installs diff/cmp inside Docker if missing
```
---

## 🧰 Prerequisites

You must have either:

### Option A — Local MySQL
- A running MySQL server with the **Sakila** database installed.
- The `mysql` client accessible from your terminal.

### Option B — Docker (recommended for students)
If you're using the docker image built by the Dockerfile distributed earlier, 
copy the entire lab directory into the container:
```bash
# From the directory *above* this folder:
docker cp subqueries-to-joins mysql-cs125:/root/

Now you can exec into the container:

docker exec -it mysql-cs125 bash
cd /root/subqueries-to-joins
```

⸻

## ⚙️ Step 1 — Install diffutils (inside container)

The base MySQL image does not include comparison tools like diff or cmp.

Run the helper script:
```bash
chmod +x install_diffutils.sh
./install_diffutils.sh
```

⸻

## 🧪 Step 2 — Run the Subquery Versions

This will execute all sq1.sql … sq5.sql queries against the Sakila database and write plain-text results to ./results.
```bash
chmod +x run_subqueries.sh
./run_subqueries.sh
```
Outputs will appear as:
```
results/
├── sq1.result.txt
├── sq2.result.txt
├── sq3.result.txt
├── sq4.result.txt
└── sq5.result.txt
```

⸻

## 🧮 Step 3 — Write Your Flattened JOIN Solutions (Locally)

Open each `jn1.sql` … `jn5.sql` file inside the `flattened/` folder and rewrite the subquery into an equivalent `JOIN`-based query.  
You can edit these files **locally on your computer** using your favorite editor (VS Code, Sublime, etc.).

If you’re working **outside the Docker container**, you’ll need to copy your updated solutions **into** the container before running them:

```bash
# From the directory *above* subqueries-to-joins on your host machine:
docker cp subqueries-to-joins/flattened mysql-cs125:/root/subqueries-to-joins/
```
Confirm inside the container that your new .sql files are visible:
```bash
docker exec -it mysql-cs125 bash
ls /root/subqueries-to-joins/flattened
```

Once your files are copied in and verified, continue to Step 4 — Run Your Flattened JOIN Solutions.

--

## 💡 Step 4 — Run Your Flattened JOIN Solutions

Once your your JOIN-based rewrites are inside the flattened/ directory (e.g., jn1.sql … jn5.sql), run:
```bash
chmod +x run_joins.sh
./run_joins.sh
```
This creates:

```
results/
├── jn1.result.txt
├── jn2.result.txt
├── jn3.result.txt
├── jn4.result.txt
└── jn5.result.txt
```

⸻

## 🔍 Step 4 — Compare Results

To confirm that each flattened query matches its subquery counterpart:

```bash
chmod +x compare_results.sh
./compare_results.sh
```

You’ll see a side-by-side diff of results:

```
----- Task 1: sq1 vs jn1 -----
< identical output side-by-side >

[RESULT] Task 1: ✅ MATCH
[RESULT] Task 2: ❌ DIFFER
...
========== SUMMARY ==========
Exact matches: 4 / 5 completed comparisons
Progress: 80%
```

⸻

## 🧹 Step 5 — Exiting and Copying Results Back

At the end if you need anything from the container back into your local (host) machine, 
you can copy your work or results back to your host machine:
```
docker cp mysql-cs125:/root/subqueries-to-joins ./subqueries-to-joins-output
```

⸻

✅ Expected Learning Outcomes

By the end of this lab, you should be able to:
 - Recognize which subqueries can be flattened into JOINs.
 - Write JOIN-based queries that are functionally equivalent to subqueries.
 - Validate correctness using automated text comparison.

⸻

Happy querying! 🎉
Remember: correctness comes first — optimization comes later.

