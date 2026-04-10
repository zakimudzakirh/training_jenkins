    #!/bin/bash
    OUTPUT=custom-issues.json
    echo "[" > $OUTPUT
    FIRST=true

    scan_rule () {
      local pattern=$1
      local ruleId=$2
      local message=$3
      local severity=$4

      for file in $(find . -name "*.java"); do
        LINE_NUM=0
        while IFS= read -r line; do
          LINE_NUM=$((LINE_NUM+1))
          if [[ "$line" == *"$pattern"* ]]; then
            if [ "$FIRST" = false ]; then echo "," >> $OUTPUT; fi
            FIRST=false

            cat <<EOF >> $OUTPUT
{
  "engineId": "custom-scanner",
  "ruleId": "$ruleId",
  "severity": "$severity",
  "type": "VULNERABILITY",
  "primaryLocation": {
    "message": "$message",
    "filePath": "$file",
    "textRange": {
      "startLine": $LINE_NUM,
      "endLine": $LINE_NUM
    }
  }
}
EOF
          fi
        done < "$file"
      done
    }

    scan_rule "HARDCODE_PASSWORD" "hardcoded-password" "Hardcoded password detected" "CRITICAL"
    scan_rule "SECRET_KEY" "secret-key" "Secret key found" "CRITICAL"
    scan_rule "TODO" "todo" "TODO found" "MINOR"

    echo "]" >> $OUTPUT
    echo "Scan done"
