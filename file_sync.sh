cd ~/works

for TARGET in client01_scripts client02_scripts client03_script client04_script client05_scripts; do
    echo "=== Processing $TARGET ==="
    for FILE in current_campaign_report.sh current_user_report.sh history_campaign_report.sh history_user_report.sh; do
        if [ -f "excelmedia_scripts/$FILE" ] && [ -f "$TARGET/$FILE" ]; then
            DB_USER=$(grep -E '^DBUSER=' "$TARGET/$FILE" | head -n 1)
            DB_PASS=$(grep -E '^DBPASS=' "$TARGET/$FILE" | head -n 1)
            DB_HOST=$(grep -E '^DBHOST=' "$TARGET/$FILE" | head -n 1)
            DB_NAME=$(grep -E '^DBNAME=' "$TARGET/$FILE" | head -n 1)

            cp "excelmedia_scripts/$FILE" "$TARGET/$FILE"

            sed -i "s|^DBUSER=.*|$DB_USER|" "$TARGET/$FILE"
            sed -i "s|^DBPASS=.*|$DB_PASS|" "$TARGET/$FILE"
            sed -i "s|^DBHOST=.*|$DB_HOST|" "$TARGET/$FILE"
            sed -i "s|^DBNAME=.*|$DB_NAME|" "$TARGET/$FILE"
            chmod +x "$TARGET/$FILE"
        fi
    done
    echo "=== Done $TARGET ==="
done
