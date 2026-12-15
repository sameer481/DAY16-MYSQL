# Day 16: MySQL String Functions (Theory & Queries)

MySQL provides a rich set of built-in **String Functions** to manipulate, format, search, and analyze text data (`CHAR`, `VARCHAR`, `TEXT`).

---

## Key Concepts & Rules

1. **1-Based Indexing**: Unlike most programming languages (Python, Java, JS) that use 0-based indexing, MySQL string positions start at **1**.
2. **`NULL` Propagation**: Almost all string functions return `NULL` if any of their arguments is `NULL` (with notable exceptions like `CONCAT_WS()` and `ELT()`).
3. **Byte Length vs. Character Length**:
   - `LENGTH(str)` returns the length in **bytes** (multi-byte UTF-8 characters like emojis or accented letters count as 2–4 bytes).
   - `CHAR_LENGTH(str)` / `CHARACTER_LENGTH(str)` returns the number of **characters**.
4. **Case Sensitivity**: String comparisons in MySQL depend on the column's **collation** (e.g., `utf8mb4_general_ci` is case-insensitive, while `utf8mb4_bin` is case-sensitive).

---

## Categories of MySQL String Functions

### 1. Case Conversion
| Function | Description | Example | Result |
| :--- | :--- | :--- | :--- |
| `UPPER(str)` / `UCASE(str)` | Converts all characters to uppercase | `UPPER('mysql')` | `'MYSQL'` |
| `LOWER(str)` / `LCASE(str)` | Converts all characters to lowercase | `LOWER('MySQL')` | `'mysql'` |

### 2. Concatenation
| Function | Description | Example | Result |
| :--- | :--- | :--- | :--- |
| `CONCAT(s1, s2, ...)` | Joins strings; returns `NULL` if any arg is `NULL` | `CONCAT('Hello', ' ', 'World')` | `'Hello World'` |
| `CONCAT_WS(sep, s1, s2, ...)` | Joins strings with a separator; **skips `NULL` values** | `CONCAT_WS('-', '2026', NULL, '12')` | `'2026-12'` |

### 3. Length & Character Inspection
| Function | Description | Example | Result |
| :--- | :--- | :--- | :--- |
| `CHAR_LENGTH(str)` | Number of characters | `CHAR_LENGTH('Café')` | `4` |
| `LENGTH(str)` | Number of bytes | `LENGTH('Café')` | `5` |
| `ASCII(str)` | ASCII code of the leftmost character | `ASCII('A')` | `65` |

### 4. Substring & Slicing
| Function | Description | Example | Result |
| :--- | :--- | :--- | :--- |
| `SUBSTRING(str, pos, len)` / `SUBSTR()` | Extracts `len` chars starting at `pos` (1-based; negative `pos` counts from end) | `SUBSTRING('Database', 5, 4)` | `'base'` |
| `LEFT(str, len)` | Extracts `len` characters from the left | `LEFT('MySQL', 2)` | `'My'` |
| `RIGHT(str, len)` | Extracts `len` characters from the right | `RIGHT('MySQL', 3)` | `'SQL'` |
| `SUBSTRING_INDEX(str, delim, count)` | Returns substring before `count` occurrences of `delim` | `SUBSTRING_INDEX('a.b.c', '.', 2)` | `'a.b'` |

### 5. Trimming & Padding
| Function | Description | Example | Result |
| :--- | :--- | :--- | :--- |
| `TRIM(str)` | Removes leading and trailing spaces (or specified chars) | `TRIM('  hi  ')` | `'hi'` |
| `LTRIM(str)` / `RTRIM(str)` | Removes leading / trailing spaces | `LTRIM('  hi')` | `'hi'` |
| `LPAD(str, len, pad)` | Left-pads `str` with `pad` to reach `len` | `LPAD('42', 5, '0')` | `'00042'` |
| `RPAD(str, len, pad)` | Right-pads `str` with `pad` to reach `len` | `RPAD('hi', 4, '!')` | `'hi!!'` |

### 6. Searching & Replacing
| Function | Description | Example | Result |
| :--- | :--- | :--- | :--- |
| `LOCATE(sub, str, [pos])` | Position of first occurrence of `sub` in `str` (0 if not found) | `LOCATE('SQL', 'MySQL')` | `3` |
| `INSTR(str, sub)` | Same as `LOCATE(sub, str)` with reversed arguments | `INSTR('MySQL', 'SQL')` | `3` |
| `REPLACE(str, from, to)` | Replaces all occurrences of `from` with `to` (case-sensitive) | `REPLACE('foo bar', 'bar', 'baz')` | `'foo baz'` |
| `REVERSE(str)` | Reverses the characters in `str` | `REVERSE('abc')` | `'cba'` |

---

## Files in This Repository
- [`README.md`](README.md) — Theory, rules, and reference tables for MySQL String Functions.
- [`string_functions.sql`](string_functions.sql) — Runnable SQL script with sample data and practical queries.
