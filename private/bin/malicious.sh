#!/usr/bin/env bash

# Function to handle SIGINT when 'force' is not used
handle_sigint() {
    echo ""
    echo "Չար գործերն ավարտված են!"
    exit 0  # Exit the script gracefully
}

# Function to handle SIGINT when 'force' is used
ignore_sigint() {
    echo ""
    echo "ՀԱՀԱ՜ Ինձ չես կանգնեցնի!"
    # Do not exit, just print a message
}

if [ "$1" = "force" ]; then
    trap ignore_sigint SIGINT
else
    trap handle_sigint SIGINT
fi

while true; do
    echo "Սարսափելի բաներ եմ անում..."
    sleep 1
done
