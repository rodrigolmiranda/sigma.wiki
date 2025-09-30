#!/bin/bash
# Documentation Guide Compliance Validation Script

echo "=== Documentation Compliance Check ==="
echo

# Check for duplicate numbering
echo "## Checking for duplicate numbered files..."
duplicates=$(ls -1 [0-9][0-9]_*.md 2>/dev/null | cut -d'_' -f1 | sort | uniq -d | grep -v "^97$")
if [ -z "$duplicates" ]; then
    echo "✅ No duplicate numbering found (97 allowed for multiple portal sitemaps)"
else
    echo "❌ Duplicate numbers found: $duplicates"
fi
echo

# Check for required files
echo "## Checking required core files..."
required_files=(
    "Home.md"
    "00_documentation_guide.md"
    "10_Business_Overview.md"
    "20_Capabilities_and_Personas.md"
    "30_Requirements_FR_and_NFR.md"
    "40_Architecture_Context.md"
    "41_Architecture_Containers.md"
    "42_Architecture_Components.md"
    "43_Architecture_Deployment.md"
    "44_Architecture_Runtime_Sequences.md"
    "50_Domain_Bounded_Contexts.md"
    "51_Ubiquitous_Language_Glossary.md"
    "60_Data_Logical_Model.md"
    "61_Data_Classification.md"
    "62_Integrations_Catalogue.md"
    "63_Data_Retention_and_Erasure.md"
    "70_Security_Threat_Model.md"
    "71_Security_Controls_and_Standards.md"
    "72_Secure_Config_and_Secrets.md"
    "73_Error_Catalogue.md"
    "80_Ops_Environments.md"
    "81_Ops_CI_CD.md"
    "82_Ops_Observability.md"
    "83_Ops_Runbooks.md"
    "84_Ops_SLOs_SLIs.md"
    "85_Backup_DR_BC.md"
    "86_Oncall_Escalation.md"
    "90_Testing_Strategy.md"
    "91_Traceability_Matrix.md"
    "92_Evidence_Ledger.md"
    "93_RBAC_Access_Model.md"
    "94_Dictionary_Index.md"
    "95_ID_Reference_Matrix.md"
    "96_Naming_Conventions.md"
    "98_ADR_Index.md"
    "_Sidebar.md"
)

missing_count=0
for file in "${required_files[@]}"; do
    if [ -f "$file" ]; then
        echo "✅ $file"
    else
        echo "❌ $file (MISSING)"
        ((missing_count++))
    fi
done

if [ $missing_count -eq 0 ]; then
    echo "✅ All required files present"
else
    echo "❌ $missing_count required files missing"
fi
echo

# Check for metadata headers
echo "## Checking metadata headers in key files..."
files_to_check=($(ls -1 [0-9][0-9]_*.md 2>/dev/null | head -10))
metadata_issues=0

for file in "${files_to_check[@]}"; do
    if [ -f "$file" ]; then
        if grep -q "^> \*\*Status:\*\*" "$file" && \
           grep -q "^> \*\*Owner:\*\*" "$file" && \
           grep -q "^> \*\*Last updated:\*\*" "$file" && \
           grep -q "^> \*\*Scope:\*\*" "$file"; then
            echo "✅ $file has complete metadata"
        else
            echo "❌ $file missing metadata"
            ((metadata_issues++))
        fi
    fi
done

if [ $metadata_issues -eq 0 ]; then
    echo "✅ All checked files have metadata"
else
    echo "❌ $metadata_issues files have metadata issues"
fi
echo

# Check for navigation footers
echo "## Checking navigation footers..."
nav_issues=0
for file in $(ls -1 [0-9][0-9]_*.md 2>/dev/null | head -5); do
    if [ -f "$file" ]; then
        if tail -5 "$file" | grep -q "← \*\*Back:\*\*" && \
           tail -5 "$file" | grep -q "↑ \*\*Up:\*\*" && \
           tail -5 "$file" | grep -q "→ \*\*Next:\*\*"; then
            echo "✅ $file has navigation footer"
        else
            echo "❌ $file missing navigation footer"
            ((nav_issues++))
        fi
    fi
done
echo

# Check for 100+ series files
echo "## Checking for 100+ series files..."
high_numbered=$(ls -1 1[0-9][0-9]_*.md 2>/dev/null | wc -l)
if [ "$high_numbered" -eq 0 ]; then
    echo "✅ No 100+ series files found"
else
    echo "⚠️  $high_numbered files in 100+ series (should be reorganized)"
    ls -1 1[0-9][0-9]_*.md 2>/dev/null
fi
echo

# Check for portal page naming
echo "## Checking portal page naming..."
portal_pages=$(ls -1 PG_*.md 2>/dev/null | wc -l)
echo "✅ $portal_pages portal pages using PG_ prefix"
ls -1 PG_*.md 2>/dev/null | head -5
echo

# Summary
echo "=== SUMMARY ==="
if [ $missing_count -eq 0 ] && [ $metadata_issues -eq 0 ] && [ "$high_numbered" -eq 0 ] && [ -z "$duplicates" ]; then
    echo "✅ Documentation structure is compliant with the guide"
else
    echo "❌ Issues found - review above for details"
fi