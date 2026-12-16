# Setup checklist — tick as you go

Don't do it all in one sitting if it's late. Parts 1-3 tonight is a win.

- [ ] **Part 1 — Python:** `python --version` (Mac: `python3 --version`) shows 3.14.x
- [ ] **Part 2 — VS Code:** Microsoft Python + Jupyter extensions installed
- [ ] **Part 3 — Git:** `git --version` works; name/email configured
- [ ] **Part 4 — GitHub:** `cyber-analytics-portfolio` repo created (public, README, Python .gitignore), 2FA on, cloned with GitHub Desktop
- [ ] **Part 5 — Environment:** `.venv` created and activated, packages installed, `notebooks/01_setup_test.ipynb` prints "Setup successful"
- [ ] **Part 6 — PostgreSQL:** pgAdmin opens, `cyber_analytics` database created, test query runs
- [ ] **Part 7 — Power BI:** opens (Windows) or noted as Mac alternative
- [ ] **Part 8 — First push:** commit visible on github.com, `.venv` NOT in the changes

## If you get stuck

| Symptom | Fix |
|---|---|
| Typing `python` opens the Microsoft Store | Use `py` instead; later turn off the python.exe app alias in Windows Settings |
| PowerShell won't run `.venv\Scripts\Activate.ps1` | Use Command Prompt: `.venv\Scripts\activate.bat` |
| Notebook asks for a kernel / imports fail | Pick the `.venv` interpreter (Ctrl/Cmd+Shift+P → Python: Select Interpreter), then restart the kernel |
| `pip` not recognised | Use `python -m pip ...` instead of plain `pip` |
| pgAdmin rejects your password | It's the password you set for the `postgres` user during install — different from the pgAdmin master password |
| Git asks who you are on first commit | Re-run the `git config --global user.name / user.email` commands from Part 3 |

## Your first week after setup (LinkedIn Learning via UTSA)

- [ ] Day 1: Create a LinkedIn Learning collection called "Cyber Analytics Roadmap" and save the Phase 1 courses
- [ ] Day 2-3: *Learning Python* (Joe Marini) if new to Python — code along, don't just watch
- [ ] Day 4-5: Start *Python Data Analysis* (Michele Vallisneri)
- [ ] Day 6: Run `notebooks/02_first_auth_log_analysis.ipynb` on the sample data
- [ ] Day 7: Push everything to GitHub and post one thing you learned on LinkedIn

Rule for every course: 50% watching, 50% coding.
