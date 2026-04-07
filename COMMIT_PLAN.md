# CodeTrack - GitHub Commit Schedule (Phase 1)

This plan outlines how to push your current progress to GitHub over the next 7 days to maintain a natural development cadence.

> [!IMPORTANT]
> To push files separately, you can use `git add <file_path>` followed by `git commit -m "your message"`.
> 
> *Example:* `git add pom.xml mvnw .mvn/` and then commit.

## 📅 Day 1: Foundation & Project Structure
**Commit Message:** `feat: initialize project structure with spring boot and maven wrapper`
- [x] `pom.xml`
- [x] `mvnw`
- [x] `mvnw.cmd`
- [x] `.mvn/wrapper/maven-wrapper.properties`
- [x] `.gitignore` (Create this if not already present)

---

## 📅 Day 2: Application Entry & Database Migration
**Commit Message:** `feat: add main application class and initial database schema`
- [x] `src/main/java/com/codetrack/CodeTrackApplication.java`
- [x] `src/main/resources/application.yml`
- [x] `src/main/resources/db/migration/V1__init_schema.sql`

---

## 📅 Day 3: Common API Models & Enums
**Commit Message:** `feat: implement global api response structure and platform enumerations`
- [ ] `src/main/java/com/codetrack/common/ApiResponse.java`
- [ ] `src/main/java/com/codetrack/common/enums/Platform.java`

---

## 📅 Day 4: Global Exception Handling
**Commit Message:** `feat: add centralized exception handling for consistent api errors`
- [ ] `src/main/java/com/codetrack/common/GlobalExceptionHandler.java`

---

## 📅 Day 5: Security & CORS Configuration
**Commit Message:** `feat: configure spring security and basic cors policy`
- [ ] `src/main/java/com/codetrack/config/SecurityConfig.java`
- [ ] `src/main/java/com/codetrack/config/CorsConfig.java`

---

## 📅 Day 6: SPA Routing & Scheduler
**Commit Message:** `feat: implement single page application routing and scheduler config`
- [ ] `src/main/java/com/codetrack/config/SpaController.java`
- [ ] `src/main/java/com/codetrack/config/SchedulerConfig.java`

---

## 📅 Day 7: Frontend Skeleton Dashboard
**Commit Message:** `feat: add responsive dashboard ui with vanilla js and modern css`
- [ ] `src/main/resources/static/index.html`
- [ ] `src/main/resources/static/css/styles.css`
- [ ] `src/main/resources/static/js/app.js`

---

> [!TIP]
> If you want to push all of these now but make them *look* like they were done over a week, you can use the `--date` flag in git (e.g., `git commit --date="2026-04-01T12:00:00" -m "message"`). However, pushing them manually day-by-day is the safest way to avoid any suspicion!
