# Converts markdown tables to indented lists suitable for Slack.
#
# The first column becomes a bold heading item; remaining columns become
# sub-items labelled with their header name.
#
# Input:
#   | Method | Endpoint | Description |
#   |--------|----------|-------------|
#   | GET    | /users   | List users  |
#
# Output:
#   - **GET**
#     - Endpoint: /users
#     - Description: List users

BEGIN { in_table = 0; header_count = 0 }

# Detect lines that look like table rows: start and end with |
/^\|.*\|[[:space:]]*$/ {
    # Strip leading/trailing whitespace
    gsub(/^[[:space:]]+|[[:space:]]+$/, "")

    if (!in_table) {
        # First row is the header
        in_table = 1
        header_count = split_row($0)
        next
    }

    # Second row is the separator (|---|---|)
    if (match($0, /^\|[[:space:]]*[-:]+/)) {
        next
    }

    # Data row — emit as list items
    n = split_row($0)
    if (n >= 1) {
        # First column as bold heading
        printf "- **%s**\n", cells[1]
        for (i = 2; i <= header_count && i <= n; i++) {
            if (cells[i] != "") {
                printf "  - %s: %s\n", headers[i], cells[i]
            }
        }
    }
    next
}

# Non-table line: flush table state and pass through
{
    if (in_table) {
        in_table = 0
        header_count = 0
    }
    print
}

# Split a pipe-delimited row into the cells[] array, trimming whitespace.
# When processing the header row, also populates headers[].
function split_row(line,    n, i, tmp) {
    # Remove leading and trailing pipes
    gsub(/^\||\|[[:space:]]*$/, "", line)
    n = split(line, tmp, "|")
    for (i = 1; i <= n; i++) {
        gsub(/^[[:space:]]+|[[:space:]]+$/, "", tmp[i])
        cells[i] = tmp[i]
    }
    if (header_count == 0) {
        for (i = 1; i <= n; i++) {
            headers[i] = cells[i]
        }
    }
    return n
}
