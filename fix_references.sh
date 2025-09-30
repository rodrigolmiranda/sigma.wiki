#!/bin/bash

# Map of old file names to new numeric names
declare -A FILE_MAP=(
    ["domain_model_overview"]="52_Domain_Model_Overview"
    ["event_catalog"]="57_Event_Catalog"
    ["state_transitions"]="53_State_Transitions"
    ["kpi_metric_mapping"]="55_KPI_Metric_Mapping"
    ["metrics_schema"]="56_Metrics_Schema"
    ["competitor_playbook"]="13_Competitor_Playbook"
    ["compliance_roadmap"]="65_Compliance_Roadmap"
    ["testing_strategy"]="68_Testing_Strategy"
    ["governance_change_control"]="66_Governance_Change_Control"
    ["incident_response"]="89_Incident_Response"
    ["rbac_matrix"]="90_RBAC_Matrix"
    ["naming_conventions"]="96_Naming_Conventions"
    ["rfc_template"]="69_RFC_Template"
)

# Fix references in all markdown files
for file in *.md; do
    temp_file="${file}.tmp"
    cp "$file" "$temp_file"

    for old_name in "${!FILE_MAP[@]}"; do
        new_name="${FILE_MAP[$old_name]}"
        # Replace various reference patterns
        sed -i.bak "s|](${old_name}.md)|](${new_name})|g" "$temp_file"
        sed -i.bak "s|](${old_name})|](${new_name})|g" "$temp_file"
        sed -i.bak "s|${old_name}\.md|${new_name}|g" "$temp_file"
    done

    # Only move if changes were made
    if ! diff -q "$file" "$temp_file" > /dev/null; then
        mv "$temp_file" "$file"
        echo "Updated references in $file"
    else
        rm "$temp_file"
    fi

    # Clean up backup files
    rm -f "${temp_file}.bak" "${file}.bak"
done

echo "Cross-reference update complete"