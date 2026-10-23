# User Authentication Data Flow Diagram

Ang diagram na ito ay nakabatay sa
[`0001_01_01_000000_create_users_table.php`](../database/migrations/0001_01_01_000000_create_users_table.php).
Ipinapakita nito ang daloy ng data para sa user registration, login/session
management, at password reset.

## Image diagram

![User Authentication Data Flow Diagram](./data-flow-users.svg)

## Context diagram

```mermaid
flowchart LR
    U[User]
    A[Authentication UI / API]
    DB[(Application Database)]
    E[Email Service]

    U -->|Registration details / login credentials| A
    A -->|Authentication result / session cookie| U
    A -->|Create or verify account| DB
    DB -->|User record and verification state| A
    A -->|Request password reset email| E
    E -->|Reset link with token| U
    U -->|New password and reset token| A
    A -->|Validate token and update password| DB
```

## Level 1 data flow

```mermaid
flowchart TB
    U[User]
    R[Registration]
    L[Login]
    PR[Password Reset]
    SM[Session Management]
    USERS[(users)]
    TOKENS[(password_reset_tokens)]
    SESSIONS[(sessions)]
    EMAIL[Email Service]

    U -->|name, email, password| R
    R -->|insert account| USERS
    USERS -->|id, email, email_verified_at| R
    R -->|registration result| U

    U -->|email, password| L
    L -->|lookup email| USERS
    USERS -->|hashed password, account status| L
    L -->|create authenticated session| SM
    SM -->|user_id, IP address, user agent, payload| SESSIONS
    SESSIONS -->|session id / last activity| SM
    SM -->|session cookie and login result| U

    U -->|forgot-password request| PR
    PR -->|store token for email| TOKENS
    PR -->|send reset link| EMAIL
    EMAIL -->|reset link| U
    U -->|email, token, new password| PR
    PR -->|read and validate token| TOKENS
    PR -->|update password and verified state| USERS
    PR -->|delete or invalidate used token| TOKENS
    PR -->|password reset result| U

    U -->|logout / inactivity| SM
    SM -->|delete or expire session| SESSIONS
```

## Data stores

| Data store | Important fields | Purpose |
| --- | --- | --- |
| `users` | `id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, timestamps | Permanent user account and authentication data |
| `password_reset_tokens` | `email`, `token`, `created_at` | Temporary password-reset token indexed by email |
| `sessions` | `id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity` | Authenticated session state and activity tracking |

> Note: Ang migration ay nagde-define ng `sessions.user_id` bilang nullable
> indexed column, ngunit walang explicit foreign-key constraint sa file.
