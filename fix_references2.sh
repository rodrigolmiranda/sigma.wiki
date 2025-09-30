#!/bin/bash

# Fix all cross-references to use new file names
for file in *.md; do
    sed -i.bak \
        -e 's/domain_model_overview/52_Domain_Model_Overview/g' \
        -e 's/event_catalog/57_Event_Catalog/g' \
        -e 's/state_transitions/53_State_Transitions/g' \
        -e 's/kpi_metric_mapping/55_KPI_Metric_Mapping/g' \
        -e 's/metrics_schema/56_Metrics_Schema/g' \
        -e 's/competitor_playbook/13_Competitor_Playbook/g' \
        -e 's/compliance_roadmap/65_Compliance_Roadmap/g' \
        -e 's/testing_strategy/68_Testing_Strategy/g' \
        -e 's/governance_change_control/66_Governance_Change_Control/g' \
        -e 's/incident_response/89_Incident_Response/g' \
        -e 's/rbac_matrix/90_RBAC_Matrix/g' \
        -e 's/naming_conventions/96_Naming_Conventions/g' \
        -e 's/rfc_template/69_RFC_Template/g' \
        "$file"
    echo "Fixed references in $file"
done

# Clean up backup files
rm -f *.md.bak

echo "Reference update complete"