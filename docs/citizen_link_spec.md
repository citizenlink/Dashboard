# Citizen Link - Architecture Spec

## 1) App Architecture (Flutter + Supabase)

```text
lib/
  app/
    app.dart
  core/
    auth/
      role.dart
    constants/
      app_constants.dart
    routing/
      app_router.dart
    theme/
      app_theme.dart
      design_tokens.dart
  features/
    auth/
      presentation/
    dashboard/
      presentation/
    issues/
      data/
      domain/
        issue_status.dart
      presentation/
  main.dart
supabase/
  schema.sql
docs/
  citizen_link_spec.md
```

### Module responsibilities
- **core**: shared app-wide concerns (theme, routing, role enum, constants).
- **features/auth**: sign-in/session bootstrap.
- **features/dashboard**: role-based dashboard shell.
- **features/issues**:
  - `domain`: issue states and business lifecycle contract.
  - `data`: Supabase repositories and DTO mapping.
  - `presentation`: issue list, detail, and submit views.

This structure keeps workflows unified and role rules centralized.

## 2) Database Schema (Supabase/PostgreSQL)

Defined in `supabase/schema.sql`.

### Tables
1. **profiles**
   - One row per authenticated user.
   - Stores role and ward assignment.
2. **wards**
   - Master ward list.
3. **issues**
   - Core complaint/issue entity.
   - Soft-state lifecycle; records are never deleted.
4. **issue_assignments**
   - Assignment history from leader to office staff/local leader.
5. **issue_status_history**
   - Immutable timeline of status transitions and actor.
6. **issue_comments**
   - Internal notes and citizen updates without deletion workflow.

### Core relationships
- `profiles.ward_id -> wards.id`
- `issues.citizen_id -> profiles.id`
- `issues.ward_id -> wards.id`
- `issues.assigned_by -> profiles.id`
- `issues.assigned_to -> profiles.id`
- `issue_assignments.issue_id -> issues.id`
- `issue_status_history.issue_id -> issues.id`

## 3) Role Permissions (Strict)

| Role | Can View | Can Create | Can Assign | Can Mark Resolved | Can Close |
|---|---|---|---|---|---|
| Leader | All issues | No | Yes (Office Staff or Local Leader) | Yes | No |
| Office Staff | All issues | No | No | Yes | No |
| Local Leader | Only own ward issues | No | No | Yes | No |
| Citizen | Only own issues | Yes | No | No | Yes (after confirmation) |

Rules enforced:
- No complaint deletion.
- No public complaint visibility.
- Leader dashboard remains private.
- Office Staff cannot close issues.
- Local Leader constrained to own ward.

## 4) Issue Lifecycle States and Transitions

### States
1. `submitted`
2. `assigned`
3. `in_progress`
4. `resolved`
5. `closed`

### Transitions
- `submitted -> assigned` (Leader only)
- `assigned -> in_progress` (Assignee: Office Staff or Local Leader)
- `in_progress -> resolved` (Office Staff, Local Leader, or Leader)
- `resolved -> closed` (Citizen confirmation only)
- `resolved -> in_progress` (Office Staff, Local Leader, or Leader if re-opened before citizen close)

Constraint:
- `closed` is terminal.
- Only citizen who created the issue can close it.

## 5) Starter Flutter Structure (Not Full UI)

Implemented as skeleton with:
- App shell (`MaterialApp`) and route placeholders.
- Central theme system:
  - Neutral core theme.
  - Party accent override (cosmetic only).
  - Tokenized spacing/radius/font references.
- Role enum and role-aware dashboard entry points.
- Issue status enum and transition map.

All flows use one shared workflow model with role-based access checks.
